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

AppController::AppController(QObject *parent) : QObject(parent)
{
    loadUiStrings();
    loadUserData();
    loadCatalog();
}

QVariantMap AppController::strings() const
{
    return m_uiStrings.value(m_language).toMap();
}

void AppController::loadUiStrings()
{
    QFile file(":/data/ui.json");
    if (file.open(QIODevice::ReadOnly))
        m_uiStrings = QJsonDocument::fromJson(file.readAll()).object().toVariantMap();
}

void AppController::loadCatalog()
{
    QFile file(m_language == "en" ? ":/data/catalog_en.json" : ":/data/catalog.json");
    if (!file.open(QIODevice::ReadOnly)) {
        emit storageError(strings().value("catalogError").toString());
        return;
    }
    QJsonParseError error;
    const QJsonDocument doc = QJsonDocument::fromJson(file.readAll(), &error);
    if (error.error != QJsonParseError::NoError || !doc.isObject()) {
        emit storageError(strings().value("catalogJsonError").toString() + ": " + error.errorString());
        return;
    }
    m_hexagrams = doc.object().value("hexagrams").toArray().toVariantList();
    for (QVariant &item : m_hexagrams) {
        QVariantMap map = item.toMap();
        if (!map.contains("name"))
            map.insert("name", map.value("nameUk"));
        item = map;
    }
    m_practices = doc.object().value("practices").toArray().toVariantList();
    emit catalogChanged();
}

QString AppController::userDataPath() const
{
    const QString dir = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir().mkpath(dir);
    return dir + QDir::separator() + "user_data.json";
}

void AppController::loadUserData()
{
    QFile file(userDataPath());
    if (!file.exists()) return;
    if (!file.open(QIODevice::ReadOnly)) {
        emit storageError(strings().value("readError").toString());
        return;
    }
    QJsonParseError error;
    const QJsonDocument doc = QJsonDocument::fromJson(file.readAll(), &error);
    if (error.error != QJsonParseError::NoError || !doc.isObject()) {
        emit storageError(strings().value("userJsonError").toString() + ": " + error.errorString());
        return;
    }
    m_journal = doc.object().value("journal").toArray().toVariantList();
    const QString savedLanguage = doc.object().value("language").toString("uk");
    if (savedLanguage == "uk" || savedLanguage == "en")
        m_language = savedLanguage;
    for (const QVariant &value : doc.object().value("favorites").toArray().toVariantList())
        m_favorites.append(value.toString());
}

void AppController::saveUserData()
{
    QJsonObject root;
    root.insert("schemaVersion", 1);
    root.insert("journal", QJsonArray::fromVariantList(m_journal));
    root.insert("favorites", QJsonArray::fromStringList(m_favorites));
    root.insert("language", m_language);
    QSaveFile file(userDataPath());
    if (!file.open(QIODevice::WriteOnly) ||
        file.write(QJsonDocument(root).toJson(QJsonDocument::Indented)) < 0 || !file.commit())
        emit storageError(strings().value("saveError").toString());
}

QVariantMap AppController::drawHexagram()
{
    if (m_hexagrams.isEmpty()) return {};
    m_dailyHexagram = m_hexagrams.at(QRandomGenerator::global()->bounded(m_hexagrams.size())).toMap();
    emit dailyHexagramChanged();
    return m_dailyHexagram;
}

bool AppController::isFavorite(const QString &id) const { return m_favorites.contains(id); }

void AppController::toggleFavorite(const QString &id)
{
    if (m_favorites.contains(id))
        m_favorites.removeAll(id);
    else
        m_favorites.append(id);
    saveUserData();
    emit favoritesChanged();
}

void AppController::addJournalEntry(const QString &title, const QString &text, const QString &hexagramId)
{
    if (text.trimmed().isEmpty()) return;
    QVariantMap entry{{"id", QString::number(QDateTime::currentMSecsSinceEpoch())},
                      {"createdAt", QDateTime::currentDateTime().toString(Qt::ISODate)},
                      {"title", title.trimmed().isEmpty() ? strings().value("defaultEntryTitle").toString() : title.trimmed()},
                      {"text", text.trimmed()}, {"hexagramId", hexagramId}};
    m_journal.prepend(entry);
    saveUserData();
    emit journalChanged();
}

void AppController::removeJournalEntry(int index)
{
    if (index < 0 || index >= m_journal.size()) return;
    m_journal.removeAt(index);
    saveUserData();
    emit journalChanged();
}

void AppController::setLanguage(const QString &language)
{
    if ((language != "uk" && language != "en") || language == m_language)
        return;
    m_language = language;
    m_hexagrams.clear();
    m_practices.clear();
    m_dailyHexagram.clear();
    loadCatalog();
    saveUserData();
    emit languageChanged();
    emit dailyHexagramChanged();
}
