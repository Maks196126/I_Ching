#pragma once
#include <QVariantList>

struct Catalog {
    QVariantList hexagrams;
    QVariantList practices;
};

namespace CatalogLoader {
QString load(const QString &path, Catalog &catalog);
}
