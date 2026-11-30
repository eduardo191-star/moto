.class public Lcom/android/server/nearby/NearbyConfiguration;
.super Ljava/lang/Object;
.source "NearbyConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;
    }
.end annotation


# static fields
.field private static final IS_USER_BUILD:Z


# instance fields
.field private final mDeviceConfigListener:Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;

.field private final mDeviceConfigLock:Ljava/lang/Object;

.field private mEnableBleInInit:Z

.field private mEnablePresenceBroadcastLegacy:Z

.field private mNanoAppMinVersion:I

.field private mRefactorDiscoveryManager:Z

.field private mSupportTestApp:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmDeviceConfigLock(Lcom/android/server/nearby/NearbyConfiguration;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmEnableBleInInit(Lcom/android/server/nearby/NearbyConfiguration;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/nearby/NearbyConfiguration;->mEnableBleInInit:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEnablePresenceBroadcastLegacy(Lcom/android/server/nearby/NearbyConfiguration;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/nearby/NearbyConfiguration;->mEnablePresenceBroadcastLegacy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNanoAppMinVersion(Lcom/android/server/nearby/NearbyConfiguration;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/nearby/NearbyConfiguration;->mNanoAppMinVersion:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRefactorDiscoveryManager(Lcom/android/server/nearby/NearbyConfiguration;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/nearby/NearbyConfiguration;->mRefactorDiscoveryManager:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSupportTestApp(Lcom/android/server/nearby/NearbyConfiguration;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/nearby/NearbyConfiguration;->mSupportTestApp:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetIS_USER_BUILD()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/server/nearby/NearbyConfiguration;->IS_USER_BUILD:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smgetDeviceConfigBoolean(Ljava/lang/String;Z)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/nearby/NearbyConfiguration;->getDeviceConfigBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetDeviceConfigInt(Ljava/lang/String;I)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/nearby/NearbyConfiguration;->getDeviceConfigInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 62
    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/nearby/NearbyConfiguration;->IS_USER_BUILD:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;-><init>(Lcom/android/server/nearby/NearbyConfiguration;Lcom/android/server/nearby/NearbyConfiguration-IA;)V

    iput-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigListener:Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;

    .line 65
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigLock:Ljava/lang/Object;

    .line 79
    invoke-virtual {v0}, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->start()V

    return-void
.end method

.method private static getDeviceConfigBoolean(Ljava/lang/String;Z)Z
    .registers 2

    .line 94
    invoke-static {p0}, Lcom/android/server/nearby/NearbyConfiguration;->getDeviceConfigProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 95
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_b
    return p1
.end method

.method private static getDeviceConfigInt(Ljava/lang/String;I)I
    .registers 2

    .line 99
    invoke-static {p0}, Lcom/android/server/nearby/NearbyConfiguration;->getDeviceConfigProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 100
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_b
    return p1
.end method

.method private static getDeviceConfigProperty(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 104
    invoke-static {}, Lcom/android/server/nearby/NearbyConfiguration;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNamespace()Ljava/lang/String;
    .registers 1

    .line 87
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 88
    const-string v0, "nearby"

    return-object v0

    .line 90
    :cond_9
    const-string v0, "tethering"

    return-object v0
.end method


# virtual methods
.method public enableBleInInit()Z
    .registers 2

    .line 145
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mEnableBleInInit:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 147
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getNanoAppMinVersion()I
    .registers 2

    .line 117
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_3
    iget p0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mNanoAppMinVersion:I

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 119
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public isPresenceBroadcastLegacyEnabled()Z
    .registers 2

    .line 111
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 112
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mEnablePresenceBroadcastLegacy:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 113
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public isTestAppSupported()Z
    .registers 2

    .line 126
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 127
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mSupportTestApp:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 128
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public refactorDiscoveryManager()Z
    .registers 2

    .line 136
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mDeviceConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/nearby/NearbyConfiguration;->mRefactorDiscoveryManager:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 138
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method
