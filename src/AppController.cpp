#include "AppController.h"
#include <QDateTime>
#include <QDir>
#include <QFile>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QRandomGenerator>
#include <QSaveFile>
#include <QStandardPaths>

AppController::AppController(QObject *parent) : QObject(parent), m_store(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation) + "/user_data.json")
{
    loadUiStrings();
    const QString error = m_store.load(m_data);
    if (!error.isEmpty()) emit storageError(strings().value(error).toString());
    loadCatalog(m_data.language, m_catalog);
}

QVariantMap AppController::strings() const
{
    return m_uiStrings.value(m_data.language).toMap();
}

void AppController::loadUiStrings()
{
    QFile file(":/data/ui.json");
    if (file.open(QIODevice::ReadOnly))
        m_uiStrings = QJsonDocument::fromJson(file.readAll()).object().toVariantMap();
}

bool AppController::loadCatalog(const QString &language, Catalog &catalog)
{
    const QString error = CatalogLoader::load(language == "en" ? ":/data/catalog_en.json" : ":/data/catalog.json", catalog);
    if (error.isEmpty()) return true;
    emit storageError(strings().value(error).toString());
    return false;
}

bool AppController::persist(const UserData &next)
{
    if (m_store.save(next)) {
        m_data = next;
        return true;
    }
    emit storageError(strings().value("saveError").toString());
    return false;
}

QVariantMap AppController::drawHexagram()
{
    if (m_catalog.hexagrams.isEmpty()) return {};
    m_dailyHexagram = m_catalog.hexagrams.at(QRandomGenerator::global()->bounded(m_catalog.hexagrams.size())).toMap();
    emit dailyHexagramChanged();
    return m_dailyHexagram;
}

bool AppController::isFavorite(const QString &id) const { return m_data.favorites.contains(id); }

void AppController::toggleFavorite(const QString &id)
{
    UserData next = m_data;
    if (next.favorites.contains(id))
        next.favorites.removeAll(id);
    else
        next.favorites.append(id);
    if (!persist(next)) return;
    emit favoritesChanged();
}

bool AppController::addJournalEntry(const QString &title, const QString &text, const QString &hexagramId)
{
    if (text.trimmed().isEmpty()) return false;
    QVariantMap entry{{"id", QString::number(QDateTime::currentMSecsSinceEpoch())},
                      {"createdAt", QDateTime::currentDateTime().toString(Qt::ISODate)},
                      {"title", title.trimmed().isEmpty() ? strings().value("defaultEntryTitle").toString() : title.trimmed()},
                      {"text", text.trimmed()}, {"hexagramId", hexagramId}};
    UserData next = m_data;
    next.journal.prepend(entry);
    if (!persist(next)) return false;
    emit journalChanged();
    return true;
}

void AppController::removeJournalEntry(int index)
{
    if (index < 0 || index >= m_data.journal.size()) return;
    UserData next = m_data;
    next.journal.removeAt(index);
    if (!persist(next)) return;
    emit journalChanged();
}

void AppController::setLanguage(const QString &language)
{
    if ((language != "uk" && language != "en") || language == m_data.language)
        return;
    Catalog catalog;
    if (!loadCatalog(language, catalog)) return;
    UserData next = m_data;
    next.language = language;
    if (!persist(next)) return;
    m_catalog = catalog;
    m_dailyHexagram.clear();
    emit catalogChanged();
    emit languageChanged();
    emit dailyHexagramChanged();
}
