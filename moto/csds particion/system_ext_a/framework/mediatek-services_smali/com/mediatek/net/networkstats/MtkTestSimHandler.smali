.class public Lcom/mediatek/net/networkstats/MtkTestSimHandler;
.super Ljava/lang/Object;
.source "MtkTestSimHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;
    }
.end annotation


# static fields
.field private static final MB_IN_BYTES:J = 0x100000L

.field private static final SUBSCRIPTION_OR_SIM_CHANGED:I = 0x0

.field private static final TAG:Ljava/lang/String;

.field private static final TB_IN_BYTES:J = 0x10000000000L


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEmGlobalAlert:J

.field private mHandler:Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mNetworkStats:Landroid/app/usage/NetworkStatsManager;

.field private final mOnSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/mediatek/net/networkstats/MtkTestSimHandler;)Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mHandler:Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleSimChange(Lcom/mediatek/net/networkstats/MtkTestSimHandler;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->handleSimChange()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 22
    const-class v0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-wide/32 v0, 0x200000

    iput-wide v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mEmGlobalAlert:J

    .line 94
    new-instance v0, Lcom/mediatek/net/networkstats/MtkTestSimHandler$1;

    invoke-direct {v0, p0}, Lcom/mediatek/net/networkstats/MtkTestSimHandler$1;-><init>(Lcom/mediatek/net/networkstats/MtkTestSimHandler;)V

    iput-object v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mOnSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 37
    sget-object v0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->TAG:Ljava/lang/String;

    const-string v1, "MtkTestSimHandler setting up"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    iput-object p1, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mContext:Landroid/content/Context;

    .line 39
    const-class v0, Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/NetworkStatsManager;

    iput-object v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mNetworkStats:Landroid/app/usage/NetworkStatsManager;

    .line 40
    iget-object v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mNetworkStats:Landroid/app/usage/NetworkStatsManager;

    if-nez v0, :cond_2e

    .line 41
    sget-object v0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->TAG:Ljava/lang/String;

    const-string v1, "No mNetworkStats, NetworkStatsManager set up fail !!!"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    return-void

    .line 44
    :cond_2e
    invoke-direct {p0, p1}, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->initDataUsageIntent(Landroid/content/Context;)V

    .line 45
    return-void
.end method

.method private handleSimChange()V
    .registers 10

    .line 74
    invoke-static {}, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->isTestSim()Z

    move-result v0

    .line 75
    .local v0, "isTestSim":Z
    iget-object v1, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-wide/16 v2, 0x0

    const-string v4, "netstats_global_alert_bytes"

    invoke-static {v1, v4, v2, v3}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mEmGlobalAlert:J

    .line 77
    const-wide v1, 0x20c49ba5e353f7L

    const-wide v5, 0x20000000000L

    if-eqz v0, :cond_3c

    .line 78
    iget-wide v7, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mEmGlobalAlert:J

    cmp-long v3, v7, v5

    if-eqz v3, :cond_5a

    .line 79
    iget-object v3, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v4, v5, v6}, Landroid/provider/Settings$Global;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z

    .line 81
    iget-object v3, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mNetworkStats:Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {v3, v1, v2}, Landroid/app/usage/NetworkStatsManager;->setDefaultGlobalAlert(J)V

    .line 82
    sget-object v1, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->TAG:Ljava/lang/String;

    const-string v2, "Configure for test sim with 2TB"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a

    .line 85
    :cond_3c
    iget-wide v7, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mEmGlobalAlert:J

    cmp-long v3, v7, v5

    if-nez v3, :cond_5a

    .line 86
    iget-object v3, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-wide/32 v5, 0x200000

    invoke-static {v3, v4, v5, v6}, Landroid/provider/Settings$Global;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z

    .line 88
    iget-object v3, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mNetworkStats:Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {v3, v1, v2}, Landroid/app/usage/NetworkStatsManager;->setDefaultGlobalAlert(J)V

    .line 89
    sget-object v1, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->TAG:Ljava/lang/String;

    const-string v2, "Restore for test sim with 2MB"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    :cond_5a
    :goto_5a
    return-void
.end method

.method private initDataUsageIntent(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 48
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "MtkTestSimInternalHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mHandlerThread:Landroid/os/HandlerThread;

    .line 49
    iget-object v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 50
    new-instance v0, Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;

    iget-object v1, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;-><init>(Lcom/mediatek/net/networkstats/MtkTestSimHandler;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mHandler:Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;

    .line 52
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->mOnSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 53
    invoke-virtual {v0, v1}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 54
    return-void
.end method

.method public static isTestSim()Z
    .registers 3

    .line 103
    const/4 v0, 0x0

    .line 104
    .local v0, "isTestSim":Z
    const-string v1, "vendor.gsm.sim.ril.testsim"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 105
    const-string v1, "vendor.gsm.sim.ril.testsim.2"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 106
    const-string v1, "vendor.gsm.sim.ril.testsim.3"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 107
    const-string v1, "vendor.gsm.sim.ril.testsim.4"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    goto :goto_36

    :cond_34
    const/4 v1, 0x0

    goto :goto_37

    :cond_36
    :goto_36
    const/4 v1, 0x1

    :goto_37
    move v0, v1

    .line 108
    return v0
.end method
