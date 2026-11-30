.class public final Lcom/android/server/ConnectivityServiceInitializer;
.super Lcom/android/server/SystemService;
.source "ConnectivityServiceInitializer.java"


# static fields
.field private static final CONNECTIVITY_SERVICE_INITIALIZER_B_CLASS:Ljava/lang/String; = "com.android.server.ConnectivityServiceInitializerB"

.field private static final ETHERNET_SUPPORT_NCM:Ljava/lang/String; = "ethernet_support_ncm"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCertificateTransparencyService:Lcom/android/server/net/ct/CertificateTransparencyService;

.field private final mConnectivity:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field private final mConnectivityNative:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;

.field private final mConnectivityServiceInitializerB:Lcom/android/server/SystemService;

.field private final mEthernetServiceImpl:Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;

.field private final mIpSecService:Landroid/net/connectivity/com/android/server/IpSecService;

.field private final mNearbyService:Lcom/android/server/nearby/NearbyService;

.field private final mNsdService:Landroid/net/connectivity/com/android/server/NsdService;

.field private final mThreadNetworkService:Lcom/android/server/thread/ThreadNetworkService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 40
    const-class v0, Lcom/android/server/ConnectivityServiceInitializer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ConnectivityServiceInitializer;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 56
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v0, "service-connectivity"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 59
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createEthernetService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mEthernetServiceImpl:Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;

    .line 60
    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivity:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 61
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createIpSecService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/IpSecService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mIpSecService:Landroid/net/connectivity/com/android/server/IpSecService;

    .line 62
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createConnectivityNativeService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivityNative:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;

    .line 63
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createNsdService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/NsdService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mNsdService:Landroid/net/connectivity/com/android/server/NsdService;

    .line 64
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createNearbyService(Landroid/content/Context;)Lcom/android/server/nearby/NearbyService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mNearbyService:Lcom/android/server/nearby/NearbyService;

    .line 65
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createThreadNetworkService(Landroid/content/Context;)Lcom/android/server/thread/ThreadNetworkService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mThreadNetworkService:Lcom/android/server/thread/ThreadNetworkService;

    .line 66
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createCertificateTransparencyService(Landroid/content/Context;)Lcom/android/server/net/ct/CertificateTransparencyService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mCertificateTransparencyService:Lcom/android/server/net/ct/CertificateTransparencyService;

    .line 67
    invoke-direct {p0, p1}, Lcom/android/server/ConnectivityServiceInitializer;->createConnectivityServiceInitializerB(Landroid/content/Context;)Lcom/android/server/SystemService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivityServiceInitializerB:Lcom/android/server/SystemService;

    return-void
.end method

.method private createCertificateTransparencyService(Landroid/content/Context;)Lcom/android/server/net/ct/CertificateTransparencyService;
    .registers 2

    .line 221
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p0

    if-eqz p0, :cond_12

    invoke-static {p1}, Lcom/android/server/net/ct/CertificateTransparencyService;->enabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_12

    .line 222
    new-instance p0, Lcom/android/server/net/ct/CertificateTransparencyService;

    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyService;-><init>(Landroid/content/Context;)V

    return-object p0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method private createConnectivityNativeService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;
    .registers 4

    .line 152
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return-object v0

    .line 154
    :cond_8
    :try_start_8
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;-><init>(Landroid/content/Context;)V
    :try_end_d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_8 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 156
    sget-object p1, Lcom/android/server/ConnectivityServiceInitializer;->TAG:Ljava/lang/String;

    const-string v1, "Unable to get ConnectivityNative service"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private createConnectivityServiceInitializerB(Landroid/content/Context;)Lcom/android/server/SystemService;
    .registers 6

    .line 232
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return-object v0

    .line 237
    :cond_8
    :try_start_8
    const-string p0, "com.android.server.ConnectivityServiceInitializerB"

    .line 238
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const/4 v1, 0x1

    .line 239
    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 240
    invoke-virtual {p0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    .line 242
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/SystemService;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_24} :catch_25

    return-object p0

    :catch_25
    move-exception p0

    .line 244
    sget-object p1, Lcom/android/server/ConnectivityServiceInitializer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fail to load ConnectivityServiceInitializerB "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private createEthernetService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;
    .registers 2

    .line 186
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_1f

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->deviceSupportsEthernet(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_d

    goto :goto_1f

    .line 189
    :cond_d
    const-string p0, "ethernet_support_ncm"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 190
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetService;->create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;

    move-result-object p0

    return-object p0

    .line 192
    :cond_1a
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetService;->create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;

    move-result-object p0

    return-object p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x0

    return-object p0
.end method

.method private createIpSecService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/IpSecService;
    .registers 2

    .line 143
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 145
    :cond_8
    new-instance p0, Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method private createNearbyService(Landroid/content/Context;)Lcom/android/server/nearby/NearbyService;
    .registers 3

    .line 170
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return-object v0

    .line 172
    :cond_8
    :try_start_8
    new-instance p0, Lcom/android/server/nearby/NearbyService;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/NearbyService;-><init>(Landroid/content/Context;)V
    :try_end_d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_8 .. :try_end_d} :catch_e

    return-object p0

    .line 176
    :catch_e
    sget-object p0, Lcom/android/server/ConnectivityServiceInitializer;->TAG:Ljava/lang/String;

    const-string p1, "Skipping unsupported service nearby"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private createNsdService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/NsdService;
    .registers 2

    .line 163
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 165
    :cond_8
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService;->create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/NsdService;

    move-result-object p0

    return-object p0
.end method

.method private createThreadNetworkService(Landroid/content/Context;)Lcom/android/server/thread/ThreadNetworkService;
    .registers 4

    .line 204
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 205
    const-string v0, "android.hardware.thread_network"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return-object v1

    .line 208
    :cond_e
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_15

    return-object v1

    .line 211
    :cond_15
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "android.software.leanback"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_24

    return-object v1

    .line 214
    :cond_24
    new-instance p0, Lcom/android/server/thread/ThreadNetworkService;

    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkService;-><init>(Landroid/content/Context;)V

    return-object p0
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    .line 118
    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mNearbyService:Lcom/android/server/nearby/NearbyService;

    if-eqz v0, :cond_7

    .line 119
    invoke-virtual {v0, p1}, Lcom/android/server/nearby/NearbyService;->onBootPhase(I)V

    :cond_7
    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_12

    .line 122
    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mEthernetServiceImpl:Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;

    if-eqz v0, :cond_12

    .line 123
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;->start()V

    .line 126
    :cond_12
    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mThreadNetworkService:Lcom/android/server/thread/ThreadNetworkService;

    if-eqz v0, :cond_19

    .line 127
    invoke-virtual {v0, p1}, Lcom/android/server/thread/ThreadNetworkService;->onBootPhase(I)V

    .line 130
    :cond_19
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mCertificateTransparencyService:Lcom/android/server/net/ct/CertificateTransparencyService;

    if-eqz v0, :cond_26

    .line 131
    invoke-virtual {v0, p1}, Lcom/android/server/net/ct/CertificateTransparencyService;->onBootPhase(I)V

    .line 134
    :cond_26
    iget-object p0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivityServiceInitializerB:Lcom/android/server/SystemService;

    if-eqz p0, :cond_2d

    .line 135
    invoke-virtual {p0, p1}, Lcom/android/server/SystemService;->onBootPhase(I)V

    :cond_2d
    return-void
.end method

.method public onStart()V
    .registers 5

    .line 72
    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mEthernetServiceImpl:Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 73
    sget-object v0, Lcom/android/server/ConnectivityServiceInitializer;->TAG:Ljava/lang/String;

    const-string v2, "Registering ethernet"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    const-string v0, "ethernet"

    iget-object v2, p0, Lcom/android/server/ConnectivityServiceInitializer;->mEthernetServiceImpl:Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;

    invoke-virtual {p0, v0, v2, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 78
    :cond_13
    sget-object v0, Lcom/android/server/ConnectivityServiceInitializer;->TAG:Ljava/lang/String;

    const-string v2, "Registering connectivity"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    const-string v2, "connectivity"

    iget-object v3, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivity:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {p0, v2, v3, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 82
    iget-object v2, p0, Lcom/android/server/ConnectivityServiceInitializer;->mIpSecService:Landroid/net/connectivity/com/android/server/IpSecService;

    if-eqz v2, :cond_31

    .line 83
    const-string v2, "Registering ipsec"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    const-string v2, "ipsec"

    iget-object v3, p0, Lcom/android/server/ConnectivityServiceInitializer;->mIpSecService:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-virtual {p0, v2, v3, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 87
    :cond_31
    iget-object v2, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivityNative:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;

    if-eqz v2, :cond_41

    .line 88
    const-string v2, "Registering connectivity_native"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    const-string v2, "connectivity_native"

    iget-object v3, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivityNative:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;

    invoke-virtual {p0, v2, v3, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 93
    :cond_41
    iget-object v2, p0, Lcom/android/server/ConnectivityServiceInitializer;->mNsdService:Landroid/net/connectivity/com/android/server/NsdService;

    if-eqz v2, :cond_51

    .line 94
    const-string v2, "Registering servicediscovery"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    const-string v2, "servicediscovery"

    iget-object v3, p0, Lcom/android/server/ConnectivityServiceInitializer;->mNsdService:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-virtual {p0, v2, v3, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 98
    :cond_51
    iget-object v2, p0, Lcom/android/server/ConnectivityServiceInitializer;->mNearbyService:Lcom/android/server/nearby/NearbyService;

    if-eqz v2, :cond_61

    .line 99
    const-string v2, "Registering nearby"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    const-string v2, "nearby"

    iget-object v3, p0, Lcom/android/server/ConnectivityServiceInitializer;->mNearbyService:Lcom/android/server/nearby/NearbyService;

    invoke-virtual {p0, v2, v3, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 104
    :cond_61
    iget-object v2, p0, Lcom/android/server/ConnectivityServiceInitializer;->mThreadNetworkService:Lcom/android/server/thread/ThreadNetworkService;

    if-eqz v2, :cond_71

    .line 105
    const-string v2, "Registering thread_network"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    const-string v2, "thread_network"

    iget-object v3, p0, Lcom/android/server/ConnectivityServiceInitializer;->mThreadNetworkService:Lcom/android/server/thread/ThreadNetworkService;

    invoke-virtual {p0, v2, v3, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 110
    :cond_71
    iget-object v1, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivityServiceInitializerB:Lcom/android/server/SystemService;

    if-eqz v1, :cond_7f

    .line 111
    const-string v1, "ConnectivityServiceInitializerB#onStart"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    iget-object p0, p0, Lcom/android/server/ConnectivityServiceInitializer;->mConnectivityServiceInitializerB:Lcom/android/server/SystemService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->onStart()V

    :cond_7f
    return-void
.end method
