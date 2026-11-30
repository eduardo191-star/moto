.class public Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;
.super Lcom/android/server/updates/ConfigUpdateInstallReceiver;
.source "TelephonyConfigUpdateInstallReceiver.java"

# interfaces
.implements Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor;


# static fields
.field protected static final blacklist NEW_CONFIG_CONTENT_PATH:Ljava/lang/String; = "new_telephony_config.pb"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation
.end field

.field protected static final blacklist UPDATE_DIR:Ljava/lang/String; = "/data/misc/telephonyconfig"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation
.end field

.field protected static final blacklist UPDATE_METADATA_PATH:Ljava/lang/String; = "metadata/"

.field protected static final blacklist VALID_CONFIG_CONTENT_PATH:Ljava/lang/String; = "valid_telephony_config.pb"

.field public static final blacklist VERSION:Ljava/lang/String; = "version"

.field public static blacklist sReceiverAdaptorInstance:Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;


# instance fields
.field private blacklist mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/util/concurrent/Executor;",
            "Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mConfigParser:Lcom/android/internal/telephony/configupdate/ConfigParser;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigParserLock"
        }
    .end annotation
.end field

.field private final blacklist mConfigParserLock:Ljava/lang/Object;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 65
    new-instance v0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    invoke-direct {v0}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->sReceiverAdaptorInstance:Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 5

    .line 77
    const-string v0, "metadata/"

    const-string v1, "version"

    const-string v2, "/data/misc/telephonyconfig"

    const-string v3, "new_telephony_config.pb"

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/android/server/updates/ConfigUpdateInstallReceiver;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParserLock:Ljava/lang/Object;

    .line 78
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->getOrCreateInstance()Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    return-void
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 73
    sget-object v0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->sReceiverAdaptorInstance:Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    return-object v0
.end method


# virtual methods
.method public blacklist copySourceFileToTargetFile(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 273
    const-string p0, "/data/misc/telephonyconfig"

    const-string v0, "TelephonyConfigUpdateInstallReceiver"

    const/4 v1, 0x0

    :try_start_5
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "copy "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " >> "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_71

    .line 278
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_45

    .line 279
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    goto :goto_45

    :catch_43
    move-exception p0

    goto :goto_77

    .line 281
    :cond_45
    :goto_45
    invoke-static {v2, p1}, Landroid/os/FileUtils;->copy(Ljava/io/File;Ljava/io/File;)J

    .line 282
    invoke-static {v2, p1}, Landroid/os/FileUtils;->copyPermissions(Ljava/io/File;Ljava/io/File;)V

    .line 283
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "success to copy the file "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 283
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_6f} :catch_43

    const/4 p0, 0x1

    return p0

    .line 291
    :cond_71
    const-string p0, "source file is not exist, no file to copy"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 288
    :goto_77
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "copy error : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public blacklist getCallbackMap()Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/util/concurrent/Executor;",
            "Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;",
            ">;"
        }
    .end annotation

    .line 232
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p0

    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method public blacklist getConfigParser(Ljava/lang/String;)Lcom/android/internal/telephony/configupdate/ConfigParser;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 191
    const-string v0, "TelephonyConfigUpdateInstallReceiver"

    const-string v1, "getConfigParser"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object v0

    iget-object v0, v0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParserLock:Ljava/lang/Object;

    monitor-enter v0

    .line 193
    :try_start_e
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object v1

    iget-object v1, v1, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParser:Lcom/android/internal/telephony/configupdate/ConfigParser;

    if-nez v1, :cond_46

    .line 194
    const-string v1, "TelephonyConfigUpdateInstallReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CreateNewConfigParser with domain "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/android/server/updates/ConfigUpdateInstallReceiver;->updateDir:Ljava/io/File;

    const-string v4, "valid_telephony_config.pb"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getContentFromContentPath(Ljava/io/File;)[B

    move-result-object v2

    .line 195
    invoke-virtual {p0, p1, v2}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getNewConfigParser(Ljava/lang/String;[B)Lcom/android/internal/telephony/configupdate/ConfigParser;

    move-result-object p0

    iput-object p0, v1, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParser:Lcom/android/internal/telephony/configupdate/ConfigParser;

    goto :goto_46

    :catchall_44
    move-exception p0

    goto :goto_4e

    .line 199
    :cond_46
    :goto_46
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p0

    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParser:Lcom/android/internal/telephony/configupdate/ConfigParser;

    monitor-exit v0

    return-object p0

    .line 200
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_e .. :try_end_4f} :catchall_44

    throw p0
.end method

.method public blacklist getContentFromContentPath(Ljava/io/File;)[B
    .registers 3
    .param p1    # Ljava/io/File;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 88
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Llibcore/io/IoUtils;->readFileAsByteArray(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    .line 90
    :catch_9
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed to read current content : "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TelephonyConfigUpdateInstallReceiver"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public blacklist getNewConfigParser(Ljava/lang/String;[B)Lcom/android/internal/telephony/configupdate/ConfigParser;
    .registers 7
    .param p2    # [B
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    const/4 v0, 0x0

    .line 247
    const-string v1, "TelephonyConfigUpdateInstallReceiver"

    if-nez p2, :cond_11

    .line 248
    const-string p1, "content data is null"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->reportOemAndCarrierConfigError(I)V

    return-object v0

    .line 253
    :cond_11
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const v3, -0x5e1f36c5

    if-eq v2, v3, :cond_1b

    goto :goto_29

    :cond_1b
    const-string v2, "satellite"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    .line 255
    new-instance p0, Lcom/android/internal/telephony/satellite/SatelliteConfigParser;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteConfigParser;-><init>([B)V

    return-object p0

    .line 257
    :cond_29
    :goto_29
    const-string p1, "DOMAIN should be specified"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->reportOemAndCarrierConfigError(I)V

    return-object v0
.end method

.method public blacklist getUpdateContent()Ljava/io/File;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 227
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p0

    iget-object p0, p0, Lcom/android/server/updates/ConfigUpdateInstallReceiver;->updateContent:Ljava/io/File;

    return-object p0
.end method

.method public blacklist getUpdateDir()Ljava/io/File;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 222
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p0

    iget-object p0, p0, Lcom/android/server/updates/ConfigUpdateInstallReceiver;->updateDir:Ljava/io/File;

    return-object p0
.end method

.method public blacklist isValidSatelliteCarrierConfigData(Lcom/android/internal/telephony/configupdate/ConfigParser;)Z
    .registers 10
    .param p1    # Lcom/android/internal/telephony/configupdate/ConfigParser;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 101
    invoke-virtual {p1}, Lcom/android/internal/telephony/configupdate/ConfigParser;->getConfig()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteConfig;

    const/4 v0, 0x0

    .line 102
    const-string v1, "TelephonyConfigUpdateInstallReceiver"

    if-nez p1, :cond_17

    .line 103
    const-string p1, "satelliteConfig is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->reportOemAndCarrierConfigError(I)V

    return v0

    .line 110
    :cond_17
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/SatelliteConfig;->getAllSatelliteCarrierIds()Ljava/util/Set;

    move-result-object v2

    .line 111
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 113
    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/satellite/SatelliteConfig;->getSupportedSatelliteServices(I)Ljava/util/Map;

    move-result-object v3

    .line 114
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    .line 115
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 116
    invoke-static {v5}, Lcom/android/internal/telephony/util/TelephonyUtils;->isValidPlmn(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_68

    .line 117
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "found invalid plmn : "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    const/4 p1, 0x7

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->reportCarrierConfigError(I)V

    return v0

    .line 122
    :cond_68
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    .line 123
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_72
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 124
    invoke-static {v6}, Lcom/android/internal/telephony/util/TelephonyUtils;->isValidService(I)Z

    move-result v7

    if-nez v7, :cond_72

    .line 125
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "found invalid service : "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->reportCarrierConfigError(I)V

    return v0

    .line 133
    :cond_a4
    const-string p0, "the config data is valid"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method

.method public blacklist postInstall(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PROTECTED:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 141
    const-string p1, "TelephonyConfigUpdateInstallReceiver"

    const-string p2, "Telephony config is updated in file partition"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    const-string p1, "satellite"

    iget-object p2, p0, Lcom/android/server/updates/ConfigUpdateInstallReceiver;->updateContent:Ljava/io/File;

    .line 144
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getContentFromContentPath(Ljava/io/File;)[B

    move-result-object p2

    .line 143
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getNewConfigParser(Ljava/lang/String;[B)Lcom/android/internal/telephony/configupdate/ConfigParser;

    move-result-object p1

    if-nez p1, :cond_1d

    .line 147
    const-string p0, "TelephonyConfigUpdateInstallReceiver"

    const-string p1, "newConfigParser is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 151
    :cond_1d
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->isValidSatelliteCarrierConfigData(Lcom/android/internal/telephony/configupdate/ConfigParser;)Z

    move-result p2

    if-nez p2, :cond_2b

    .line 152
    const-string p0, "TelephonyConfigUpdateInstallReceiver"

    const-string p1, "received config data has invalid satellite carrier config data"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 156
    :cond_2b
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p2

    iget-object p2, p2, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParserLock:Ljava/lang/Object;

    monitor-enter p2

    .line 157
    :try_start_32
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object v0

    iget-object v0, v0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParser:Lcom/android/internal/telephony/configupdate/ConfigParser;

    if-eqz v0, :cond_7a

    .line 158
    iget v0, p1, Lcom/android/internal/telephony/configupdate/ConfigParser;->mVersion:I

    .line 159
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object v1

    iget-object v1, v1, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParser:Lcom/android/internal/telephony/configupdate/ConfigParser;

    iget v1, v1, Lcom/android/internal/telephony/configupdate/ConfigParser;->mVersion:I

    .line 160
    const-string v2, "TelephonyConfigUpdateInstallReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "previous version is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " | updated version is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    iget-object v2, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    invoke-virtual {v2, v0}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->setConfigVersion(I)Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    if-gt v0, v1, :cond_7a

    .line 164
    const-string p1, "TelephonyConfigUpdateInstallReceiver"

    const-string v0, "updatedVersion is smaller than previousVersion"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->reportOemAndCarrierConfigError(I)V

    .line 167
    monitor-exit p2

    return-void

    :catchall_78
    move-exception p0

    goto :goto_d4

    .line 170
    :cond_7a
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object v0

    iput-object p1, v0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigParser:Lcom/android/internal/telephony/configupdate/ConfigParser;

    .line 171
    monitor-exit p2
    :try_end_81
    .catchall {:try_start_32 .. :try_end_81} :catchall_78

    .line 173
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p2

    iget-object p2, p2, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_bb

    .line 174
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p2

    iget-object p2, p2, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 175
    :goto_9f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bb

    .line 176
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    .line 177
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object v1

    iget-object v1, v1, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;->onChanged(Lcom/android/internal/telephony/configupdate/ConfigParser;)V

    goto :goto_9f

    .line 181
    :cond_bb
    const-string p1, "new_telephony_config.pb"

    const-string p2, "valid_telephony_config.pb"

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->copySourceFileToTargetFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_d3

    .line 182
    const-string p1, "TelephonyConfigUpdateInstallReceiver"

    const-string p2, "fail to copy to the valid satellite carrier config data"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mConfigUpdaterMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;

    const/16 p1, 0xb

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ConfigUpdaterMetricsStats;->reportOemAndCarrierConfigError(I)V

    :cond_d3
    return-void

    .line 171
    :goto_d4
    :try_start_d4
    monitor-exit p2
    :try_end_d5
    .catchall {:try_start_d4 .. :try_end_d5} :catchall_78

    throw p0
.end method

.method public blacklist registerCallback(Ljava/util/concurrent/Executor;Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;)V
    .registers 3
    .param p1    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 205
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public blacklist setCallbackMap(Ljava/util/concurrent/ConcurrentHashMap;)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/util/concurrent/Executor;",
            "Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;",
            ">;)V"
        }
    .end annotation

    .line 237
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p0

    iput-object p1, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public blacklist unregisterCallback(Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 210
    iget-object v0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 211
    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 212
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/Executor;

    .line 213
    iget-object v2, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_a

    .line 214
    iget-object p0, p0, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->mCallbackHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_23
    return-void
.end method
