#pragma once
#include <QStringList>
#include <QVariantList>

struct UserData {
    QVariantList journal;
    QStringList favorites;
    QString language = "uk";
};

class UserDataStore {
public:
    explicit UserDataStore(const QString &path) : m_path(path) {}
    QString load(UserData &data) const;
    bool save(const UserData &data) const;
private:
    QString m_path;
};
