#pragma once
#include <QObject>
#include <QStringList>
#include <QVariantList>

class AppController final : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QVariantList hexagrams READ hexagrams NOTIFY catalogChanged)
    Q_PROPERTY(QVariantList practices READ practices NOTIFY catalogChanged)
    Q_PROPERTY(QVariantList journal READ journal NOTIFY journalChanged)
    Q_PROPERTY(QStringList favorites READ favorites NOTIFY favoritesChanged)
    Q_PROPERTY(QVariantMap dailyHexagram READ dailyHexagram NOTIFY dailyHexagramChanged)
    Q_PROPERTY(QString language READ language NOTIFY languageChanged)
    Q_PROPERTY(QVariantMap strings READ strings NOTIFY languageChanged)
public:
    explicit AppController(QObject *parent = nullptr);
    QVariantList hexagrams() const { return m_hexagrams; }
    QVariantList practices() const { return m_practices; }
    QVariantList journal() const { return m_journal; }
    QStringList favorites() const { return m_favorites; }
    QVariantMap dailyHexagram() const { return m_dailyHexagram; }
    QString language() const { return m_language; }
    QVariantMap strings() const;

    Q_INVOKABLE QVariantMap drawHexagram();
    Q_INVOKABLE bool isFavorite(const QString &id) const;
    Q_INVOKABLE void toggleFavorite(const QString &id);
    Q_INVOKABLE void addJournalEntry(const QString &title, const QString &text,
                                     const QString &hexagramId = {});
    Q_INVOKABLE void removeJournalEntry(int index);
    Q_INVOKABLE void setLanguage(const QString &language);
signals:
    void catalogChanged();
    void journalChanged();
    void favoritesChanged();
    void dailyHexagramChanged();
    void storageError(const QString &message);
    void languageChanged();
private:
    void loadCatalog();
    void loadUiStrings();
    void loadUserData();
    void saveUserData();
    QString userDataPath() const;
    QVariantList m_hexagrams;
    QVariantList m_practices;
    QVariantList m_journal;
    QStringList m_favorites;
    QVariantMap m_dailyHexagram;
    QVariantMap m_uiStrings;
    QString m_language = "uk";
};
