.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
.super Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;
.source "IpSecPacketLossDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$ExitRapidModeRunnable;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$DetectionMode;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossResultType;
    }
.end annotation


# static fields
.field static final DETECTION_MODE_NORMAL:I = 0x1

.field static final DETECTION_MODE_RAPID:I = 0x0

.field static final IPSEC_PACKET_LOSS_PERCENT_THRESHOLD_DISABLE_DETECTOR:I = -0x1

.field static final IPSEC_REPLAY_BITMAP_SIZE:I = 0x1000

.field static final LOSS_RESULT_PACKETS_TOO_OLD:I = 0x4

.field static final LOSS_RESULT_SEQ_DIFF_TOO_SMALL:I = 0x1

.field static final LOSS_RESULT_UNEXPECTED_ERROR:I = 0x3

.field static final LOSS_RESULT_UNUSUAL_SEQ_NUM_LEAP:I = 0x2

.field static final LOSS_RESULT_VALID:I = 0x0

.field static final MIN_VALID_EXPECTED_RX_PACKET_NUM:I = 0xa

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCancelExitRapidModeToken:Ljava/lang/Object;

.field private final mCancellationToken:Ljava/lang/Object;

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mConsecutiveReportNotLossyCount:I

.field private mDetectionMode:I

.field private mDeviceIdleReceiver:Landroid/content/BroadcastReceiver;

.field private final mHandler:Landroid/os/Handler;

.field private mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

.field private mLastIpSecTransformState:Landroid/net/IpSecTransformState;

.field private mMaxSeqNumIncreasePerSec:I

.field private mMaxTimeDiffSec:I

.field private mMinSeqNumIncrease:I

.field private final mPacketLossCalculator:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;

.field private mPacketLossRatePercentThreshold:I

.field private mPollIpSecStateIntervalSec:I

.field private final mPowerManager:Landroid/os/PowerManager;

.field private mRapidModeExitTimerSec:I

.field private mRapidModePollIpSecStateIntervalSec:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCancellationToken(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancellationToken:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDetectionMode(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPollIpSecStateIntervalSec(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPollIpSecStateIntervalSec:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerManager(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Landroid/os/PowerManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPowerManager:Landroid/os/PowerManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRapidModePollIpSecStateIntervalSec(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mRapidModePollIpSecStateIntervalSec:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmDetectionMode(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastIpSecTransformState(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/IpSecTransformState;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mLastIpSecTransformState:Landroid/net/IpSecTransformState;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcanStart(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->canStart()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monIpSecTransformStateReceived(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/IpSecTransformState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->onIpSecTransformStateReceived(Landroid/net/IpSecTransformState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetRecentPacketCntInReplayWindow(Landroid/net/IpSecTransformState;I)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->getRecentPacketCntInReplayWindow(Landroid/net/IpSecTransformState;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisUnusualSeqNumLeap(JIJ)Z
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->isUnusualSeqNumLeap(JIJ)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smlogVIpSecTransform(Ljava/lang/String;Landroid/net/IpSecTransformState;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->logVIpSecTransform(Ljava/lang/String;Landroid/net/IpSecTransformState;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 67
    const-class v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;)V
    .registers 11

    .line 275
    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;

    invoke-direct {v5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 214
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;)V

    const/4 p1, 0x0

    .line 190
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConsecutiveReportNotLossyCount:I

    .line 192
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    .line 197
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancellationToken:Ljava/lang/Object;

    .line 198
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancelExitRapidModeToken:Ljava/lang/Object;

    .line 216
    const-string p1, "Missing deps"

    invoke-static {p5, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 218
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    .line 220
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class p4, Landroid/os/PowerManager;

    invoke-virtual {p2, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/PowerManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPowerManager:Landroid/os/PowerManager;

    .line 222
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class p4, Landroid/net/ConnectivityManager;

    invoke-virtual {p2, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/ConnectivityManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 224
    invoke-virtual {p5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;->getPacketLossCalculator()Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPacketLossCalculator:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;

    .line 226
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectPollIntervalSec()I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPollIpSecStateIntervalSec:I

    .line 228
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectPercentThreshold()I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPacketLossRatePercentThreshold:I

    .line 229
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectMaxSeqIncPerSec()I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxSeqNumIncreasePerSec:I

    .line 230
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectMinSeqInc()I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMinSeqNumIncrease:I

    .line 231
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectMaxTimeDiffSec()I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxTimeDiffSec:I

    .line 233
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectRapidPollIntervalSec()I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mRapidModePollIpSecStateIntervalSec:I

    .line 234
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectRapidDurationSec()I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mRapidModeExitTimerSec:I

    .line 236
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->validate()V

    .line 239
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 240
    const-string p3, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 242
    new-instance p3, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$1;

    invoke-direct {p3, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$1;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDeviceIdleReceiver:Landroid/content/BroadcastReceiver;

    .line 260
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object p3

    .line 261
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDeviceIdleReceiver:Landroid/content/BroadcastReceiver;

    const/4 p4, 0x0

    .line 262
    invoke-virtual {p3, p0, p2, p4, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private canStart()Z
    .registers 2

    .line 388
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    if-eqz v0, :cond_b

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPacketLossRatePercentThreshold:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private clearTransformStateAndPollingEvents()V
    .registers 3

    .line 418
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancellationToken:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndEqualMessages(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 419
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mLastIpSecTransformState:Landroid/net/IpSecTransformState;

    const/4 v0, 0x0

    .line 422
    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConsecutiveReportNotLossyCount:I

    .line 423
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancelExitRapidModeToken:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacksAndEqualMessages(Ljava/lang/Object;)V

    return-void
.end method

.method private static getPacketCntInReplayWindow(Landroid/net/IpSecTransformState;)J
    .registers 3

    .line 804
    invoke-virtual {p0}, Landroid/net/IpSecTransformState;->getReplayBitmap()[B

    move-result-object p0

    invoke-static {p0}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private static getRecentPacketCntInReplayWindow(Landroid/net/IpSecTransformState;I)I
    .registers 7

    .line 817
    invoke-virtual {p0}, Landroid/net/IpSecTransformState;->getReplayBitmap()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v0

    .line 818
    invoke-virtual {p0}, Landroid/net/IpSecTransformState;->getRxHighestSequenceNumber()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    const-wide/16 v3, 0x1000

    .line 819
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p0, v1

    sub-int p1, p0, p1

    .line 820
    invoke-virtual {v0, p1, p0}, Ljava/util/BitSet;->get(II)Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result p0

    return p0
.end method

.method private static isUnusualSeqNumLeap(JIJ)Z
    .registers 9

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_5

    return v1

    :cond_5
    int-to-long v2, p2

    mul-long/2addr p0, v2

    const-wide/16 v2, 0x3e8

    .line 784
    div-long/2addr p0, v2

    .line 785
    invoke-static {p3, p4, p0, p1}, Ljava/lang/Long;->compareUnsigned(JJ)I

    move-result p0

    if-lez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    return v1
.end method

.method private static logVIpSecTransform(Ljava/lang/String;Landroid/net/IpSecTransformState;Ljava/lang/String;)V
    .registers 6

    .line 790
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " seqNo: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 792
    invoke-virtual {p1}, Landroid/net/IpSecTransformState;->getRxHighestSequenceNumber()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " | pktCnt: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 794
    invoke-virtual {p1}, Landroid/net/IpSecTransformState;->getPacketCount()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " | pktCntInWindow: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 796
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->getPacketCntInReplayWindow(Landroid/net/IpSecTransformState;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " | replayWindow: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    invoke-virtual {p1}, Landroid/net/IpSecTransformState;->getReplayBitmap()[B

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 799
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logV(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private onIpSecTransformStateReceived(Landroid/net/IpSecTransformState;)V
    .registers 11

    .line 519
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mLastIpSecTransformState:Landroid/net/IpSecTransformState;

    if-nez v1, :cond_7

    .line 521
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mLastIpSecTransformState:Landroid/net/IpSecTransformState;

    return-void

    .line 527
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPacketLossCalculator:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;

    iget v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxSeqNumIncreasePerSec:I

    iget v4, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMinSeqNumIncrease:I

    iget v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxTimeDiffSec:I

    .line 534
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getLogPrefix()Ljava/lang/String;

    move-result-object v6

    move-object v2, p1

    .line 528
    invoke-virtual/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;->getPacketLossRatePercentage(Landroid/net/IpSecTransformState;Landroid/net/IpSecTransformState;IIILjava/lang/String;)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    move-result-object p1

    .line 544
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->getResultType()I

    move-result v0

    .line 545
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->getPacketLossRatePercent()I

    move-result v1

    .line 546
    iget v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPacketLossRatePercentThreshold:I

    const/4 v4, 0x0

    if-lt v1, v3, :cond_27

    const/4 v1, 0x1

    goto :goto_28

    :cond_27
    move v1, v4

    .line 548
    :goto_28
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "calculateResult: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "% in the past "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 552
    invoke-virtual {v2}, Landroid/net/IpSecTransformState;->getTimestampMillis()J

    move-result-wide v5

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mLastIpSecTransformState:Landroid/net/IpSecTransformState;

    .line 553
    invoke-virtual {p1}, Landroid/net/IpSecTransformState;->getTimestampMillis()J

    move-result-wide v7

    sub-long/2addr v5, v7

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 556
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->shouldUpdateLastTransformState(I)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 557
    iput-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mLastIpSecTransformState:Landroid/net/IpSecTransformState;

    .line 560
    :cond_56
    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->shouldReportValidationResult(ZI)Z

    move-result v2

    if-eqz v2, :cond_68

    if-eqz v1, :cond_62

    .line 562
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logInfo(Ljava/lang/String;)V

    goto :goto_65

    .line 564
    :cond_62
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logV(Ljava/lang/String;)V

    .line 567
    :goto_65
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->handleValidationResultReceivedInternal(Z)V

    .line 570
    :cond_68
    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->shouldReportNetworkConnectivity(ZI)Z

    move-result p1

    if-eqz p1, :cond_77

    .line 571
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 572
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getNetwork()Landroid/net/Network;

    move-result-object p0

    .line 571
    invoke-virtual {p1, p0, v4}, Landroid/net/ConnectivityManager;->reportNetworkConnectivity(Landroid/net/Network;Z)V

    :cond_77
    return-void
.end method

.method private reschedulePolling()V
    .registers 5

    .line 383
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancellationToken:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndEqualMessages(Ljava/lang/Object;)V

    .line 384
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector-IA;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancellationToken:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method public static shouldReportNetworkConnectivity(ZI)Z
    .registers 3

    .line 0
    if-eqz p1, :cond_6

    const/4 v0, 0x2

    if-eq p1, v0, :cond_6

    const/4 p0, 0x0

    :cond_6
    return p0
.end method

.method public static shouldReportValidationResult(ZI)Z
    .registers 5

    .line 0
    const/4 v0, 0x1

    if-eqz p1, :cond_c

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p1, v1, :cond_8

    return v2

    :cond_8
    if-nez p0, :cond_b

    return v0

    :cond_b
    return v2

    :cond_c
    return v0
.end method

.method public static shouldUpdateLastTransformState(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    return v0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private validate()V
    .registers 7

    .line 290
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPollIpSecStateIntervalSec:I

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxTimeDiffSec:I

    if-gt v0, v1, :cond_35

    .line 301
    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxSeqNumIncreasePerSec:I

    int-to-long v2, v1

    int-to-long v4, v0

    mul-long/2addr v2, v4

    const/4 v0, -0x1

    if-eq v1, v0, :cond_34

    .line 303
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMinSeqNumIncrease:I

    int-to-long v0, v0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_16

    goto :goto_34

    .line 305
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMinSeqNumIncrease:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Minimum sequence increase cannot be greater than maximum sequence increase; minSeqIncrease="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", maxSeqIncrease="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_34
    :goto_34
    return-void

    .line 291
    :cond_35
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPollIpSecStateIntervalSec:I

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxTimeDiffSec:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Poll interval cannot be greater than max time difference; pollInterval="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxTimeDiff="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 429
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->close()V

    .line 431
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 432
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    .line 435
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDeviceIdleReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1d

    .line 436
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDeviceIdleReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 437
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDeviceIdleReceiver:Landroid/content/BroadcastReceiver;

    :cond_1d
    return-void
.end method

.method public getConsecutiveReportNotLossyCount()I
    .registers 1

    .line 455
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConsecutiveReportNotLossyCount:I

    return p0
.end method

.method public getDetectionMode()I
    .registers 1

    .line 450
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    return p0
.end method

.method public getInboundTransformInternal()Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;
    .registers 1

    .line 461
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    return-object p0
.end method

.method public getLastTransformState()Landroid/net/IpSecTransformState;
    .registers 1

    .line 444
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mLastIpSecTransformState:Landroid/net/IpSecTransformState;

    return-object p0
.end method

.method handleValidationResultReceivedInternal(Z)V
    .registers 4

    xor-int/lit8 v0, p1, 0x1

    .line 578
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->onValidationResultReceivedInternal(Z)V

    if-eqz p1, :cond_b

    const/4 p1, 0x0

    .line 582
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConsecutiveReportNotLossyCount:I

    return-void

    .line 584
    :cond_b
    iget p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConsecutiveReportNotLossyCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mConsecutiveReportNotLossyCount:I

    .line 586
    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    if-nez v1, :cond_21

    const/4 v1, 0x3

    if-lt p1, v1, :cond_21

    .line 588
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancelExitRapidModeToken:Ljava/lang/Object;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacksAndEqualMessages(Ljava/lang/Object;)V

    .line 589
    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    :cond_21
    return-void
.end method

.method public onLinkPropertiesOrCapabilitiesChanged()V
    .registers 2

    .line 377
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->isStarted()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 379
    :cond_7
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->reschedulePolling()V

    return-void
.end method

.method protected onSelectedUnderlyingNetworkChanged()V
    .registers 2

    .line 317
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->isSelectedUnderlyingNetwork()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    .line 318
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    .line 319
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->stop()V

    :cond_c
    return-void
.end method

.method public setCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;)V
    .registers 3

    .line 350
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->setCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;)V

    .line 354
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectPollIntervalSec()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPollIpSecStateIntervalSec:I

    .line 356
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectPercentThreshold()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mPacketLossRatePercentThreshold:I

    .line 357
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectMaxSeqIncPerSec()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxSeqNumIncreasePerSec:I

    .line 358
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectMinSeqInc()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMinSeqNumIncrease:I

    .line 359
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectMaxTimeDiffSec()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mMaxTimeDiffSec:I

    .line 361
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectRapidPollIntervalSec()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mRapidModePollIpSecStateIntervalSec:I

    .line 362
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectIpSecLossDetectRapidDurationSec()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mRapidModeExitTimerSec:I

    .line 364
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->validate()V

    .line 366
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->canStart()Z

    move-result p1

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->isStarted()Z

    move-result v0

    if-eq p1, v0, :cond_47

    .line 367
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->canStart()Z

    move-result p1

    if-eqz p1, :cond_44

    .line 368
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->start()V

    return-void

    .line 370
    :cond_44
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->stop()V

    :cond_47
    return-void
.end method

.method public setInboundTransformInternal(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;)V
    .registers 3

    .line 328
    const-string v0, "inboundTransform is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 330
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_25

    .line 334
    :cond_e
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->isSelectedUnderlyingNetwork()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 335
    const-string p1, "setInboundTransform called but network not selected"

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logWtf(Ljava/lang/String;)V

    return-void

    .line 341
    :cond_1a
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mInboundTransform:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    .line 343
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->canStart()Z

    move-result p1

    if-eqz p1, :cond_25

    .line 344
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->start()V

    :cond_25
    :goto_25
    return-void
.end method

.method protected start()V
    .registers 7

    .line 395
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->start()V

    .line 396
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->clearTransformStateAndPollingEvents()V

    .line 397
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector-IA;)V

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancellationToken:Ljava/lang/Object;

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 399
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mRapidModeExitTimerSec:I

    if-lez v0, :cond_32

    const/4 v0, 0x0

    .line 401
    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    .line 402
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$ExitRapidModeRunnable;

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$ExitRapidModeRunnable;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector-IA;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mCancelExitRapidModeToken:Ljava/lang/Object;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mRapidModeExitTimerSec:I

    int-to-long v3, p0

    .line 405
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    .line 402
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void

    :cond_32
    const/4 v0, 0x1

    .line 407
    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->mDetectionMode:I

    return-void
.end method

.method public stop()V
    .registers 1

    .line 413
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->stop()V

    .line 414
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->clearTransformStateAndPollingEvents()V

    return-void
.end method
