.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;
.super Ljava/lang/Object;
.source "NetworkStatsFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createBpfNetMaps(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/BpfNetMaps;
    .registers 3

    .line 135
    new-instance p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)V

    return-object p0
.end method

.method public getDeviceConfigPropertyInt(Ljava/lang/String;I)I
    .registers 3

    .line 154
    const-string p0, "tethering"

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getNetworkStatsDetail()Landroid/net/NetworkStats;
    .registers 4

    .line 112
    new-instance p0, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Landroid/net/NetworkStats;-><init>(JI)V

    .line 113
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->nativeReadNetworkStatsDetail(Landroid/net/NetworkStats;)I

    move-result v0

    if-nez v0, :cond_11

    return-object p0

    .line 115
    :cond_11
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Failed to parse network stats"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getNetworkStatsDev()Landroid/net/NetworkStats;
    .registers 4

    .line 125
    new-instance p0, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const/4 v2, 0x6

    invoke-direct {p0, v0, v1, v2}, Landroid/net/NetworkStats;-><init>(JI)V

    .line 126
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->nativeReadNetworkStatsDev(Landroid/net/NetworkStats;)I

    move-result v0

    if-nez v0, :cond_11

    return-object p0

    .line 128
    :cond_11
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Failed to parse bpf iface stats"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 144
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
