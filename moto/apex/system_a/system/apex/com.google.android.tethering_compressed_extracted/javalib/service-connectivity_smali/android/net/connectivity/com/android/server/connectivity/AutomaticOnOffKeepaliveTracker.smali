.class public Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;
.super Ljava/lang/Object;
.source "AutomaticOnOffKeepaliveTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;
    }
.end annotation


# static fields
.field private static final ADDRESS_FAMILIES:[I

.field public static final CMD_MONITOR_AUTOMATIC_KEEPALIVE:I = 0x7d1

.field public static final CMD_REQUEST_START_KEEPALIVE:I = 0x7d2

.field private static final DBG:Z


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

.field private final mConnectivityServiceHandler:Landroid/os/Handler;

.field private final mContext:Landroid/content/Context;

.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

.field private final mEventLog:Landroid/net/connectivity/android/util/LocalLog;

.field private final mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

.field private final mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

.field private final mMetricsWriteTimeBase:J

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mSockDiagMsg:Landroid/util/SparseArray;

.field private mTestLowTcpPollingTimerUntilMs:J


# direct methods
.method public static synthetic $r8$lambda$8YlklhLZhqryn8dNYpjkibvitZM(Landroid/os/IBinder;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Z
    .registers 2

    .line 447
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object p1

    invoke-interface {p1}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Ozhpg91W7oUmqMmwbry4sT8mo3A(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;ILandroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Z
    .registers 3

    .line 461
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object p0

    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->match(Landroid/net/Network;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$PIlwwcgIAwFcViiiQJj48T3HmQs(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->writeMetricsAndRescheduleAlarm()V

    return-void
.end method

.method public static synthetic $r8$lambda$nn3fzHM6Lh5gkF1g__mKp-BKd8A(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Z
    .registers 2

    .line 479
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p1

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$wiPQPGHaX5DiDdRfVM3wUbb1YuI(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->lambda$dump$3()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventLog(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Landroid/net/connectivity/android/util/LocalLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->cleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 89
    const-string v0, "AutomaticOnOffKeepaliveTracker"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->DBG:Z

    .line 90
    sget v0, Landroid/system/OsConstants;->AF_INET6:I

    sget v1, Landroid/system/OsConstants;->AF_INET:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->ADDRESS_FAMILIES:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 4

    .line 319
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;)V
    .registers 12

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mSockDiagMsg:Landroid/util/SparseArray;

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    const-wide/16 v0, 0x0

    .line 176
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mTestLowTcpPollingTimerUntilMs:J

    .line 179
    new-instance v0, Landroid/net/connectivity/android/util/LocalLog;

    const/16 v1, 0x28

    invoke-direct {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    .line 325
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mContext:Landroid/content/Context;

    .line 326
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    .line 327
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    .line 328
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->getNetd()Landroid/net/connectivity/android/net/INetd;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 329
    invoke-virtual {p3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->newKeepaliveTracker(Landroid/content/Context;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    .line 332
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->getAlarmManager(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAlarmManager:Landroid/app/AlarmManager;

    .line 334
    invoke-virtual {p3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->newKeepaliveStatsTracker(Landroid/content/Context;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    .line 336
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v2

    const-wide/32 v4, 0x5265c00

    .line 337
    rem-long/2addr v2, v4

    iput-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mMetricsWriteTimeBase:J

    .line 338
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_66

    add-long v3, v2, v4

    .line 340
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)V

    const/4 v2, 0x2

    const-string v5, "AutomaticOnOffKeepaliveTracker"

    move-object v7, p2

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    :cond_66
    return-void
.end method

.method private cleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V
    .registers 5

    .line 584
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 585
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getSlot()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onStopKeepalive(Landroid/net/Network;I)V

    .line 586
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->close()V

    .line 587
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAlarmListener(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/app/AlarmManager$OnAlarmListener;

    move-result-object v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAlarmListener(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/app/AlarmManager$OnAlarmListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 592
    :cond_28
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_31

    return-void

    .line 594
    :cond_31
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-interface {p0}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method

.method private getTcpPollingIntervalMs(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)J
    .registers 6

    .line 848
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mTestLowTcpPollingTimerUntilMs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long p0, v0, v2

    if-lez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    .line 851
    :goto_d
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getKeepaliveIntervalSec()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    add-int/lit16 v0, v0, -0x7d0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_38

    .line 853
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unreasonably low keepalive delay: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getKeepaliveIntervalSec()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "AutomaticOnOffKeepaliveTracker"

    invoke-static {v2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_38
    if-eqz p0, :cond_3d

    const-wide/16 p0, 0x3e8

    return-wide p0

    .line 855
    :cond_3d
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method

.method private handleMonitorTcpConnections(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V
    .registers 5

    .line 390
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x2

    .line 391
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result v1

    if-eq v0, v1, :cond_2f

    .line 394
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->isAnyTcpSocketConnected(I)Z

    move-result p2

    if-nez p2, :cond_28

    .line 397
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result p2

    if-nez p2, :cond_2b

    const/4 p2, 0x1

    .line 398
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fputmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V

    .line 399
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p2

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handlePauseKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)V

    goto :goto_2b

    .line 402
    :cond_28
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleMaybeResumeKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    .line 405
    :cond_2b
    :goto_2b
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->startTcpPollingAlarm(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    return-void

    .line 392
    :cond_2f
    const-string p0, "Should not monitor non-auto keepalive"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private handlePauseKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)V
    .registers 5

    .line 560
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Suspend keepalive "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 561
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getSlot()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onPauseKeepalive(Landroid/net/Network;I)V

    .line 563
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getSlot()I

    move-result p1

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void
.end method

.method private handleResumeKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I
    .registers 6

    .line 542
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    .line 543
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStartKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/util/Pair;

    move-result-object p1

    .line 544
    iget-object v0, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    .line 545
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 546
    const-string v1, " on "

    if-eqz p1, :cond_3c

    .line 547
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to resume keepalive "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " with error "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return p1

    .line 552
    :cond_3c
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getSlot()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onResumeKeepalive(Landroid/net/Network;I)V

    .line 553
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Resumed successfully keepalive "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private isAnyTcpSocketConnectedForFamily(Ljava/io/FileDescriptor;III)Z
    .registers 14

    .line 775
    const-string v0, "AutomaticOnOffKeepaliveTracker"

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 777
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mSockDiagMsg:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_18

    .line 778
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mSockDiagMsg:Landroid/util/SparseArray;

    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->buildInetDiagReqForAliveTcpSockets(I)[B

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 780
    :cond_18
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mSockDiagMsg:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    invoke-virtual {v1, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->sendRequest(Ljava/io/FileDescriptor;[B)V

    const/4 p2, 0x0

    move v1, p2

    :goto_27
    const/16 v2, 0x64

    if-ge v1, v2, :cond_9d

    .line 788
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->recvSockDiagResponse(Ljava/io/FileDescriptor;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 791
    :cond_31
    :try_start_31
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->enoughBytesRemainForValidNlMsg(Ljava/nio/ByteBuffer;)Z

    move-result v3

    if-eqz v3, :cond_9a

    .line 794
    sget v3, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parse(Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object v3

    .line 796
    instance-of v4, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    if-nez v4, :cond_4e

    .line 797
    sget-boolean v3, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->DBG:Z

    if-eqz v3, :cond_4d

    const-string v3, "Not a SOCK_DIAG_BY_FAMILY msg"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d

    :catch_4b
    move-exception v3

    goto :goto_7d

    :cond_4d
    :goto_4d
    return p2

    .line 801
    :cond_4e
    check-cast v3, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    .line 802
    invoke-direct {p0, v3, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->isTargetTcpSocket(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;II)Z

    move-result v4

    if-eqz v4, :cond_31

    .line 803
    sget-boolean v4, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->DBG:Z

    if-eqz v4, :cond_7b

    .line 804
    const-string v4, "Found open TCP connection by uid %d to %s cookie %d"

    iget-object v5, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget v5, v5, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_uid:I

    .line 806
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v3, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object v3, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    iget-object v6, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    iget-wide v7, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->cookie:J

    .line 808
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v5, v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 804
    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7b
    .catch Ljava/nio/BufferUnderflowException; {:try_start_31 .. :try_end_7b} :catch_4b

    :cond_7b
    const/4 p0, 0x1

    return p0

    .line 818
    :goto_7d
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    .line 819
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-static {v2, p2, v4}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->dumpHexString([BII)Ljava/lang/String;

    move-result-object v2

    .line 820
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unexpected socket info parsing: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_9a
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    :cond_9d
    return p2
.end method

.method private isTargetTcpSocket(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;II)Z
    .registers 4

    .line 830
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->readSocketDataAndReturnMark(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)I

    move-result p0

    and-int/2addr p0, p3

    if-ne p0, p2, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$dump$3()Ljava/lang/Boolean;
    .registers 2

    .line 703
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    const-string v0, "automatic_on_off_keepalive_disable_flag"

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->isTetheringFeatureNotChickenedOut(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private readSocketDataAndReturnMark(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)I
    .registers 4

    .line 837
    iget-object p0, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->nlAttrs:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    .line 838
    iget-short v0, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    const/16 v1, 0xf

    if-ne v0, v1, :cond_6

    .line 840
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method private startTcpPollingAlarm(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V
    .registers 13

    .line 362
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAlarmListener(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/app/AlarmManager$OnAlarmListener;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 364
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    .line 365
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->getTcpPollingIntervalMs(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)J

    move-result-wide v2

    add-long v6, v0, v2

    .line 367
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAlarmListener(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/app/AlarmManager$OnAlarmListener;

    move-result-object v9

    iget-object v10, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    const/4 v5, 0x3

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method private writeMetricsAndRescheduleAlarm()V
    .registers 14

    .line 347
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 350
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->writeAndResetMetrics()V

    .line 352
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    .line 353
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mMetricsWriteTimeBase:J

    const-wide/32 v4, 0x5265c00

    rem-long v6, v0, v4

    sub-long/2addr v0, v6

    add-long/2addr v2, v0

    add-long v8, v2, v4

    .line 357
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAlarmManager:Landroid/app/AlarmManager;

    new-instance v11, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda0;

    invoke-direct {v11, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)V

    iget-object v12, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    const/4 v7, 0x2

    const-string v10, "AutomaticOnOffKeepaliveTracker"

    invoke-virtual/range {v6 .. v12}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 6

    .line 697
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 698
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    .line 702
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 705
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AutomaticOnOff enabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 706
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 707
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_34
    if-ge v2, v1, :cond_46

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    .line 708
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_34

    .line 710
    :cond_46
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 712
    const-string v0, "Events (most recent first):"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 713
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 714
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/android/util/LocalLog;->reverseDump(Ljava/io/PrintWriter;)V

    .line 715
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 717
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 718
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    return-void
.end method

.method public getKeepaliveForBinder(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;
    .registers 3

    .line 444
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 446
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda3;-><init>(Landroid/os/IBinder;)V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->findFirst(Ljava/util/Collection;Ljava/util/function/Predicate;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    return-object p0
.end method

.method public handleCheckKeepalivesStillValid(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 9

    .line 729
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    :cond_9
    :goto_9
    if-ge v4, v1, :cond_3d

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    .line 730
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_20

    goto :goto_9

    .line 731
    :cond_20
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->isValid()I

    move-result v6

    if-eqz v6, :cond_9

    if-nez v2, :cond_31

    .line 734
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 736
    :cond_31
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_3d
    if-nez v2, :cond_40

    goto :goto_5e

    .line 740
    :cond_40
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_44
    if-ge v3, p1, :cond_5e

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v3, v3, 0x1

    check-cast v0, Landroid/util/Pair;

    .line 741
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V

    goto :goto_44

    :cond_5e
    :goto_5e
    return-void
.end method

.method public handleEventSocketKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V
    .registers 5

    .line 456
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleEventSocketKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)Z

    move-result p3

    if-eqz p3, :cond_9

    return-void

    .line 459
    :cond_9
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    .line 460
    invoke-static {p3, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->findFirst(Ljava/util/Collection;Ljava/util/function/Predicate;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    if-nez p1, :cond_20

    .line 466
    const-string p0, "AutomaticOnOffKeepaliveTracker"

    const-string p1, "Attempt cleanup on unknown network, slot"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 469
    :cond_20
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->cleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    return-void
.end method

.method public handleMaybeResumeKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V
    .registers 5

    .line 413
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Resume keepalive "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 415
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_53

    :cond_2c
    const/4 v0, 0x2

    .line 416
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result v1

    if-eq v0, v1, :cond_68

    .line 419
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result v0

    if-nez v0, :cond_3a

    goto :goto_53

    .line 424
    :cond_3a
    :try_start_3a
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v0

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmFd(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->withFd(Ljava/io/FileDescriptor;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v0
    :try_end_46
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_3a .. :try_end_46} :catch_54
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3a .. :try_end_46} :catch_54
    .catch Ljava/lang/SecurityException; {:try_start_3a .. :try_end_46} :catch_54

    const/4 v1, 0x0

    .line 430
    invoke-static {p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fputmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V

    .line 431
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleResumeKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v0

    if-eqz v0, :cond_53

    .line 434
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->cleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    :cond_53
    :goto_53
    return-void

    :catch_54
    move-exception v0

    .line 426
    const-string v1, "AutomaticOnOffKeepaliveTracker"

    const-string v2, "Fail to construct keepalive"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 427
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object p1

    const/16 v0, -0x19

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-void

    .line 417
    :cond_68
    const-string p0, "Should not resume non-auto keepalive"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public handleMonitorAutomaticKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V
    .registers 5

    .line 377
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x2

    .line 378
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result v1

    if-eq v0, v1, :cond_14

    .line 382
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleMonitorTcpConnections(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V

    return-void

    .line 379
    :cond_14
    const-string p0, "Should not monitor non-auto keepalive"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public handleSetTestLowTcpPollingTimer(J)V
    .registers 5

    .line 863
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleSetTestLowTcpPollingTimer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AutomaticOnOffKeepaliveTracker"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mTestLowTcpPollingTimerUntilMs:J

    return-void
.end method

.method public handleStartKeepalive(Landroid/os/Message;)V
    .registers 12

    .line 494
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    .line 495
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v1

    .line 496
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStartKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/util/Pair;

    move-result-object v0

    .line 497
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 498
    const-string v2, " on "

    if-eqz v1, :cond_44

    .line 499
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Failed to start keepalive "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getNetwork()Landroid/net/Network;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " with error "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 499
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void

    .line 506
    :cond_44
    :try_start_44
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->withKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    move-result-object v0

    .line 507
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->close()V
    :try_end_4f
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_44 .. :try_end_4f} :catch_c7

    .line 513
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Start keepalive "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 514
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveStatsTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    .line 515
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getNetwork()Landroid/net/Network;

    move-result-object v3

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    .line 516
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getSlot()I

    move-result v4

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    .line 517
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p1

    iget-object v5, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    .line 518
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getKeepaliveIntervalSec()I

    move-result v6

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    .line 519
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getUid()I

    move-result v7

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result p1

    const/4 v1, 0x0

    const/4 v9, 0x2

    if-eq v9, p1, :cond_a3

    const/4 p1, 0x1

    move v8, p1

    goto :goto_a4

    :cond_a3
    move v8, v1

    .line 514
    :goto_a4
    invoke-virtual/range {v2 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onStartKeepalive(Landroid/net/Network;ILandroid/net/NetworkCapabilities;IIZ)V

    .line 524
    :try_start_a7
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-interface {p1}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_b4
    .catch Landroid/os/RemoteException; {:try_start_a7 .. :try_end_b4} :catch_c3

    .line 530
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 531
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result p1

    if-eq v9, p1, :cond_c2

    .line 532
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->startTcpPollingAlarm(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    :cond_c2
    return-void

    .line 527
    :catch_c3
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->binderDied()V

    return-void

    :catch_c7
    move-exception v0

    move-object p0, v0

    .line 509
    const-string p1, "AutomaticOnOffKeepaliveTracker"

    const-string v0, "Fail to create AutomaticOnOffKeepalive"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public handleStopAllKeepalives(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V
    .registers 8

    .line 476
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stop all keepalives on "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " because "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 477
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStopAllKeepalives(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    .line 478
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mAutomaticOnOffKeepalives:Ljava/util/ArrayList;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    .line 479
    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->filter(Ljava/util/Collection;Ljava/util/function/Predicate;)Ljava/util/ArrayList;

    move-result-object p1

    .line 480
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_32
    if-ge v1, v0, :cond_50

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    .line 481
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4c

    .line 482
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v4

    invoke-virtual {v3, v4, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->finalizePausedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;I)V

    .line 484
    :cond_4c
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->cleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    goto :goto_32

    :cond_50
    return-void
.end method

.method public handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V
    .registers 6

    .line 570
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stop keepalive "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " because "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 573
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_38

    .line 574
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v0

    .line 575
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v2

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getSlot()I

    move-result v0

    invoke-virtual {v1, v2, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    goto :goto_41

    .line 577
    :cond_38
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->-$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->finalizePausedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;I)V

    .line 580
    :goto_41
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->cleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    return-void
.end method

.method isAnyTcpSocketConnected(I)Z
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 750
    :try_start_2
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->createConnectedNetlinkSocket()Ljava/io/FileDescriptor;

    move-result-object v1

    .line 753
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v2, p1}, Landroid/net/connectivity/android/net/INetd;->getFwmarkForNetwork(I)Landroid/net/connectivity/android/net/MarkMaskParcel;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 754
    iget v2, p1, Landroid/net/connectivity/android/net/MarkMaskParcel;->mark:I

    goto :goto_18

    :catchall_13
    move-exception p0

    goto :goto_41

    :catch_15
    move-exception p0

    goto :goto_38

    :cond_17
    const/4 v2, -0x1

    :goto_18
    if-eqz p1, :cond_1d

    .line 755
    iget p1, p1, Landroid/net/connectivity/android/net/MarkMaskParcel;->mask:I

    goto :goto_1e

    :cond_1d
    move p1, v0

    .line 758
    :goto_1e
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->ADDRESS_FAMILIES:[I

    array-length v4, v3

    move v5, v0

    :goto_22
    if-ge v5, v4, :cond_34

    aget v6, v3, v5

    .line 759
    invoke-direct {p0, v1, v6, v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->isAnyTcpSocketConnectedForFamily(Ljava/io/FileDescriptor;III)Z

    move-result v6
    :try_end_2a
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_2a} :catch_15
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_2a} :catch_15
    .catch Ljava/io/InterruptedIOException; {:try_start_2 .. :try_end_2a} :catch_15
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2a} :catch_15
    .catchall {:try_start_2 .. :try_end_2a} :catchall_13

    if-eqz v6, :cond_31

    .line 766
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/SocketUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    const/4 p0, 0x1

    return p0

    :cond_31
    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    :cond_34
    :goto_34
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/SocketUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    goto :goto_40

    .line 764
    :goto_38
    :try_start_38
    const-string p1, "AutomaticOnOffKeepaliveTracker"

    const-string v2, "Fail to get socket info via netlink."

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3f
    .catchall {:try_start_38 .. :try_end_3f} :catchall_13

    goto :goto_34

    :goto_40
    return v0

    .line 766
    :goto_41
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/SocketUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 767
    throw p0
.end method

.method public startNattKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;IILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;Ljava/lang/String;IZLandroid/net/Network;)V
    .registers 22

    move-object/from16 v9, p10

    .line 645
    const-string v10, "Start natt keepalive "

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->makeNattKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;IILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;Ljava/lang/String;I)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p2

    if-nez p2, :cond_19

    return-void

    .line 649
    :cond_19
    :try_start_19
    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    move/from16 v0, p9

    invoke-direct {p3, p0, p2, v0, v9}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;ZLandroid/net/Network;)V

    .line 651
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " on "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2192 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, p8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " auto="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " underpinned="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 656
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    const/16 p2, 0x7d2

    invoke-virtual {p1, p2, p3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 657
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_74
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_19 .. :try_end_74} :catch_75

    return-void

    :catch_75
    move-exception v0

    move-object p1, v0

    .line 659
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget p1, p1, Landroid/net/SocketKeepalive$InvalidSocketException;->error:I

    invoke-virtual {p0, v5, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-void
.end method

.method public startNattKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;ILjava/lang/String;IZLandroid/net/Network;)V
    .registers 23

    move-object/from16 v9, p10

    .line 611
    const-string v10, ":"

    const-string v11, "Start natt keepalive "

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->makeNattKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;ILjava/lang/String;I)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p2

    if-nez p2, :cond_1c

    return-void

    .line 615
    :cond_1c
    :try_start_1c
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    move/from16 v2, p9

    invoke-direct {v0, p0, p2, v2, v9}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;ZLandroid/net/Network;)V

    .line 617
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mEventLog:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u2192 "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, p8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " auto="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " underpinned="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 622
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    const/16 p2, 0x7d2

    invoke-virtual {p1, p2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 623
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_7d
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_1c .. :try_end_7d} :catch_7e

    return-void

    :catch_7e
    move-exception v0

    move-object p1, v0

    .line 625
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget p1, p1, Landroid/net/SocketKeepalive$InvalidSocketException;->error:I

    invoke-virtual {p0, v4, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-void
.end method

.method public startTcpKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;)V
    .registers 6

    .line 678
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->makeTcpKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 682
    :cond_9
    :try_start_9
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-direct {p2, p0, p1, p3, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;ZLandroid/net/Network;)V

    .line 685
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    const/16 p3, 0x7d2

    invoke-virtual {p1, p3, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 686
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_1b
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_9 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p1

    .line 688
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->mKeepaliveTracker:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget p1, p1, Landroid/net/SocketKeepalive$InvalidSocketException;->error:I

    invoke-virtual {p0, p4, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-void
.end method
