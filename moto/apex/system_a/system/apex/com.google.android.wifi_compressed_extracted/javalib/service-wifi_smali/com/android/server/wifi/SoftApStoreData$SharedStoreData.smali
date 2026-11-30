.class public Lcom/android/server/wifi/SoftApStoreData$SharedStoreData;
.super Lcom/android/server/wifi/SoftApStoreData;
.source "SoftApStoreData.java"


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;Lcom/android/server/wifi/SoftApStoreData$DataSource;)V
    .registers 4

    .line 163
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SoftApStoreData;-><init>(Landroid/content/Context;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;Lcom/android/server/wifi/SoftApStoreData$DataSource;)V

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 7

    if-nez p1, :cond_3

    goto :goto_11

    .line 189
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/SoftApStoreData;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    const/4 v1, 0x3

    if-lt p3, v1, :cond_a

    const/4 p3, 0x1

    goto :goto_b

    :cond_a
    const/4 p3, 0x0

    :goto_b
    invoke-static {p1, p2, v0, p3, p4}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;ILcom/android/server/wifi/util/SettingsMigrationDataHolder;ZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    if-nez p1, :cond_12

    :goto_11
    return-void

    .line 200
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/SoftApStoreData;->mDataSource:Lcom/android/server/wifi/SoftApStoreData$DataSource;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/SoftApStoreData$DataSource;->fromDeserialized(Landroid/net/wifi/SoftApConfiguration;)V

    return-void
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 223
    invoke-super {p0}, Lcom/android/server/wifi/SoftApStoreData;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 1

    .line 212
    invoke-super {p0}, Lcom/android/server/wifi/SoftApStoreData;->resetData()V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 175
    invoke-super {p0, p1, p2}, Lcom/android/server/wifi/SoftApStoreData;->serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-void
.end method
