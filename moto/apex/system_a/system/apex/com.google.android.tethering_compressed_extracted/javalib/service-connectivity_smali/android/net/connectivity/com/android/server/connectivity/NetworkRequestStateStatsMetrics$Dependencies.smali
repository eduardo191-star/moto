.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;
.super Ljava/lang/Object;
.source "NetworkRequestStateStatsMetrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMillisSinceEvent(J)J
    .registers 5

    .line 148
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    return-wide v0
.end method

.method public makeHandlerThread(Ljava/lang/String;)Landroid/os/HandlerThread;
    .registers 2

    .line 132
    new-instance p0, Landroid/os/HandlerThread;

    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public sendMessageDelayed(Landroid/os/Handler;IJ)V
    .registers 5

    .line 139
    invoke-static {p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p1, p0, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public writeStats(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;)V
    .registers 9

    .line 159
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->getPackageUid()I

    move-result v1

    .line 160
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->getTransportTypes()I

    move-result v2

    .line 161
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->getNetCapabilityNotMetered()Z

    move-result v3

    .line 162
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->getNetCapabilityInternet()Z

    move-result v4

    .line 163
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->getNetworkRequestStateStatsType()I

    move-result v5

    .line 164
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->getNetworkRequestDurationMillis()I

    move-result v6

    const/16 v0, 0x30b

    .line 157
    invoke-static/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write(IIIZZII)V

    return-void
.end method
