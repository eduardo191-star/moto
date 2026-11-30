.class public Lcom/android/server/wifi/util/SettingsMigrationDataHolder;
.super Ljava/lang/Object;
.source "SettingsMigrationDataHolder.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

.field private mRetrieved:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mRetrieved:Z

    .line 33
    iput-object p1, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mContext:Landroid/content/Context;

    return-void
.end method

.method private retrieveDataIfNecessary()V
    .registers 2

    .line 37
    iget-boolean v0, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mRetrieved:Z

    if-eqz v0, :cond_5

    return-void

    .line 38
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/wifi/WifiMigration;->loadFromSettings(Landroid/content/Context;)Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mRetrieved:Z

    return-void
.end method


# virtual methods
.method public retrieveData()Landroid/net/wifi/WifiMigration$SettingsMigrationData;
    .registers 1

    .line 47
    invoke-direct {p0}, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->retrieveDataIfNecessary()V

    .line 48
    iget-object p0, p0, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->mData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    return-object p0
.end method
