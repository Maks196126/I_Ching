#include "CatalogLoader.h"
#include <QDateTime>
#include <QDir>
#include <QFile>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QRandomGenerator>
#include <QSaveFile>
#include <QStandardPaths>

QString CatalogLoader::load(const QString &path, Catalog &catalog)
{
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly)) {
        return "catalogError";
    }
    QJsonParseError error;
    const QJsonDocument doc = QJsonDocument::fromJson(file.readAll(), &error);
    if (error.error != QJsonParseError::NoError || !doc.isObject()) {
        return "catalogJsonError";
    }
    if (!doc.object().value("hexagrams").isArray() || !doc.object().value("practices").isArray())
        return "catalogJsonError";
    catalog.hexagrams = doc.object().value("hexagrams").toArray().toVariantList();
    for (QVariant &item : catalog.hexagrams) {
        QVariantMap map = item.toMap();
        if (!map.contains("name"))
            map.insert("name", map.value("nameUk"));
        item = map;
    }
    catalog.practices = doc.object().value("practices").toArray().toVariantList();
    return {};
}

