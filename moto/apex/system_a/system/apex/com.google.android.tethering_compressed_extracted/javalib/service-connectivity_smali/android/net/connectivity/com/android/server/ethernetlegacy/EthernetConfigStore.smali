.class public Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;
.super Ljava/lang/Object;
.source "EthernetConfigStore.java"


# static fields
.field private static final APEX_IP_CONFIG_FILE_PATH:Ljava/lang/String;

.field private static final LEGACY_IP_CONFIG_FILE_PATH:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "EthernetConfigStore"


# instance fields
.field private final mIpConfigurations:Landroid/util/ArrayMap;

.field private mStore:Landroid/net/connectivity/com/android/server/net/IpConfigStore;

.field private final mSync:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/misc/ethernet/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->LEGACY_IP_CONFIG_FILE_PATH:Ljava/lang/String;

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "com.android.tethering"

    invoke-static {v2}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v2

    .line 45
    invoke-virtual {v2}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->APEX_IP_CONFIG_FILE_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Landroid/net/connectivity/com/android/server/net/IpConfigStore;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mStore:Landroid/net/connectivity/com/android/server/net/IpConfigStore;

    .line 49
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mSync:Ljava/lang/Object;

    .line 52
    new-instance v0, Landroid/util/ArrayMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mIpConfigurations:Landroid/util/ArrayMap;

    return-void
.end method

.method private static doesConfigFileExist(Ljava/lang/String;)Z
    .registers 2

    .line 56
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method private loadConfigFileLocked(Ljava/lang/String;)V
    .registers 2

    .line 110
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->readIpConfigurations(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object p1

    if-nez p1, :cond_e

    .line 112
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->TAG:Ljava/lang/String;

    const-string p1, "IpConfigStore#readIpConfigurations() returned null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 115
    :cond_e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mIpConfigurations:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->putAll(Landroid/util/ArrayMap;)V

    return-void
.end method

.method private writeLegacyIpConfigToApexPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 61
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_e

    .line 63
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 68
    :cond_e
    new-instance p0, Landroid/util/AtomicFile;

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 69
    new-instance p1, Landroid/util/AtomicFile;

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    const/4 p2, 0x0

    .line 71
    :try_start_41
    invoke-virtual {p1}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object p1

    .line 72
    array-length p3, p1

    if-lez p3, :cond_55

    .line 73
    invoke-virtual {p0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object p2

    .line 74
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 75
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V

    .line 76
    invoke-virtual {p0, p2}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_55} :catch_56

    :cond_55
    return-void

    .line 79
    :catch_56
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->TAG:Ljava/lang/String;

    const-string p3, "Fail to sync the legacy IP config to the apex file path."

    invoke-static {p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-virtual {p0, p2}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    return-void
.end method


# virtual methods
.method public getIpConfigurations()Landroid/util/ArrayMap;
    .registers 3

    .line 145
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_3
    new-instance v1, Landroid/util/ArrayMap;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mIpConfigurations:Landroid/util/ArrayMap;

    invoke-direct {v1, p0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception p0

    .line 147
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public read()V
    .registers 4

    .line 85
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->APEX_IP_CONFIG_FILE_PATH:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->LEGACY_IP_CONFIG_FILE_PATH:Ljava/lang/String;

    const-string v2, "ipconfig.txt"

    invoke-virtual {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->read(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method read(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 90
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 92
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->doesConfigFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 93
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->loadConfigFileLocked(Ljava/lang/String;)V

    .line 94
    monitor-exit v0

    return-void

    :catchall_2c
    move-exception p0

    goto :goto_5c

    .line 101
    :cond_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->doesConfigFileExist(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_45

    monitor-exit v0

    return-void

    .line 102
    :cond_45
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->loadConfigFileLocked(Ljava/lang/String;)V

    .line 103
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->writeLegacyIpConfigToApexPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    monitor-exit v0

    return-void

    :goto_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_3 .. :try_end_5d} :catchall_2c

    throw p0
.end method

.method public write(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 6

    .line 119
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->APEX_IP_CONFIG_FILE_PATH:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 120
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_10

    .line 121
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 123
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "ipconfig.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->write(Ljava/lang/String;Landroid/net/IpConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method write(Ljava/lang/String;Landroid/net/IpConfiguration;Ljava/lang/String;)V
    .registers 7

    .line 130
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mSync:Ljava/lang/Object;

    monitor-enter v0

    .line 134
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mIpConfigurations:Landroid/util/ArrayMap;

    const/4 v2, 0x1

    if-nez p2, :cond_13

    .line 132
    :try_start_8
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_f

    goto :goto_1e

    :cond_f
    const/4 v2, 0x0

    goto :goto_1e

    :catchall_11
    move-exception p0

    goto :goto_29

    .line 134
    :cond_13
    invoke-virtual {v1, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/IpConfiguration;

    .line 135
    invoke-virtual {p2, p1}, Landroid/net/IpConfiguration;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr v2, p1

    :goto_1e
    if-eqz v2, :cond_27

    .line 139
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mStore:Landroid/net/connectivity/com/android/server/net/IpConfigStore;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->mIpConfigurations:Landroid/util/ArrayMap;

    invoke-virtual {p1, p3, p0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->writeIpConfigurations(Ljava/lang/String;Landroid/util/ArrayMap;)V

    .line 141
    :cond_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_11

    throw p0
.end method
