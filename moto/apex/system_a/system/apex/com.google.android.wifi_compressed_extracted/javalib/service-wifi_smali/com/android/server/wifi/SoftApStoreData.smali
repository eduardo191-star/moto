.class public abstract Lcom/android/server/wifi/SoftApStoreData;
.super Ljava/lang/Object;
.source "SoftApStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mContext:Landroid/content/Context;

.field protected final mDataSource:Lcom/android/server/wifi/SoftApStoreData$DataSource;

.field protected final mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;Lcom/android/server/wifi/SoftApStoreData$DataSource;)V
    .registers 4

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Lcom/android/server/wifi/SoftApStoreData;->mContext:Landroid/content/Context;

    .line 108
    iput-object p2, p0, Lcom/android/server/wifi/SoftApStoreData;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    .line 109
    iput-object p3, p0, Lcom/android/server/wifi/SoftApStoreData;->mDataSource:Lcom/android/server/wifi/SoftApStoreData$DataSource;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 1

    .line 135
    const-string p0, "SoftAp"

    return-object p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 130
    iget-object p0, p0, Lcom/android/server/wifi/SoftApStoreData;->mDataSource:Lcom/android/server/wifi/SoftApStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/SoftApStoreData$DataSource;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/server/wifi/SoftApStoreData;->mDataSource:Lcom/android/server/wifi/SoftApStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/SoftApStoreData$DataSource;->reset()V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 116
    iget-object p0, p0, Lcom/android/server/wifi/SoftApStoreData;->mDataSource:Lcom/android/server/wifi/SoftApStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/SoftApStoreData$DataSource;->toSerialize()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 118
    invoke-static {p1, p0, p2}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->writeSoftApConfigurationToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/SoftApConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    :cond_b
    return-void
.end method
