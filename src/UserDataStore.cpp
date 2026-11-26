#include "UserDataStore.h"
#include <QFileInfo>
#include <QDateTime>
#include <QDir>
#include <QFile>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QRandomGenerator>
#include <QSaveFile>
#include <QStandardPaths>

QString UserDataStore::load(UserData &data) const
{
    QFile file(m_path);
    if (!file.exists()) return {};
    if (!file.open(QIODevice::ReadOnly)) {
        return "readError";
    }
    QJsonParseError error;
    const QJsonDocument doc = QJsonDocument::fromJson(file.readAll(), &error);
    if (error.error != QJsonParseError::NoError || !doc.isObject()) {
        return "userJsonError";
    }
    data.journal = doc.object().value("journal").toArray().toVariantList();
    const QString savedLanguage = doc.object().value("language").toString("uk");
    if (savedLanguage == "uk" || savedLanguage == "en")
        data.language = savedLanguage;
    for (const QVariant &value : doc.object().value("favorites").toArray().toVariantList())
        data.favorites.append(value.toString());
    return {};
}

bool UserDataStore::save(const UserData &data) const
{
    QJsonObject root;
    root.insert("schemaVersion", 1);
    root.insert("journal", QJsonArray::fromVariantList(data.journal));
    root.insert("favorites", QJsonArray::fromStringList(data.favorites));
    root.insert("language", data.language);
    if (!QDir().mkpath(QFileInfo(m_path).absolutePath())) return false;
    QSaveFile file(m_path);
    const QByteArray bytes = QJsonDocument(root).toJson(QJsonDocument::Indented);
    return file.open(QIODevice::WriteOnly) && file.write(bytes) == bytes.size() && file.commit();
}
