.class public Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;
.super Ljava/lang/Object;
.source "VcnCarrierConfig.java"


# instance fields
.field private final mNwSelectIpSecLossDetectMaxSeqIncPerSec:I

.field private final mNwSelectIpSecLossDetectMaxTimeDiffSec:I

.field private final mNwSelectIpSecLossDetectMinSeqInc:I

.field private final mNwSelectIpSecLossDetectPercentThreshold:I

.field private final mNwSelectIpSecLossDetectPollIntervalSec:I

.field private final mNwSelectIpSecLossDetectRapidDurationSec:I

.field private final mNwSelectIpSecLossDetectRapidPollIntervalSec:I

.field private final mNwSelectPenaltyTimeoutMillis:Ljava/util/List;


# direct methods
.method public constructor <init>(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V
    .registers 9

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectPenaltyTimeoutMillis:Ljava/util/List;

    .line 63
    const-string v0, "android.net.vcn.key_network_selection_ipsec_loss_detect_poll_interval_sec_int"

    const/16 v1, 0xa

    .line 64
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectPollIntervalSec:I

    .line 69
    const-string v0, "android.net.vcn.key_network_selection_ipsec_loss_detect_percent_thd_int"

    const/16 v1, 0xc

    .line 70
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectPercentThreshold:I

    .line 75
    const-string v0, "android.net.vcn.key_network_selection_ipsec_loss_detect_max_seq_inc_per_sec_int"

    const/4 v1, -0x1

    .line 76
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectMaxSeqIncPerSec:I

    .line 81
    const-string v0, "android.net.vcn.key_network_selection_ipsec_loss_detect_min_seq_inc_int"

    const/16 v1, 0x64

    .line 82
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectMinSeqInc:I

    .line 87
    const-string v0, "android.net.vcn.key_network_selection_ipsec_loss_detect_max_time_diff_sec_int"

    const/16 v1, 0x14

    .line 88
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectMaxTimeDiffSec:I

    .line 93
    const-string v0, "android.net.vcn.key_network_selection_ipsec_loss_detect_rapid_poll_interval_sec_int"

    const/4 v1, 0x2

    .line 94
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectRapidPollIntervalSec:I

    .line 99
    const-string v0, "android.net.vcn.key_network_selection_ipsec_loss_detect_rapid_duration_sec_int"

    const/16 v1, 0x1e

    .line 100
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectRapidDurationSec:I

    .line 105
    const-string v0, "android.net.vcn.key_network_selection_penalty_timeout_min_int_array"

    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->PENALTY_TIMEOUT_MINUTES_DEFAULT:[I

    .line 106
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getCarrierConfigIntArray(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;[I)[I

    move-result-object p1

    .line 110
    array-length v0, p1

    const/4 v1, 0x0

    :goto_58
    if-ge v1, v0, :cond_6f

    aget v2, p1, v1

    .line 111
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectPenaltyTimeoutMillis:Ljava/util/List;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    int-to-long v5, v2

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    :cond_6f
    return-void
.end method

.method private static getCarrierConfigInt(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;I)I
    .registers 3

    if-eqz p0, :cond_7

    .line 120
    invoke-virtual {p0, p1, p2}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_7
    return p2
.end method

.method private static getCarrierConfigIntArray(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Ljava/lang/String;[I)[I
    .registers 3

    if-eqz p0, :cond_7

    .line 130
    invoke-virtual {p0, p1, p2}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getIntArray(Ljava/lang/String;[I)[I

    move-result-object p0

    return-object p0

    :cond_7
    return-object p2
.end method


# virtual methods
.method public getNwSelectIpSecLossDetectMaxSeqIncPerSec()I
    .registers 1

    .line 144
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectMaxSeqIncPerSec:I

    return p0
.end method

.method public getNwSelectIpSecLossDetectMaxTimeDiffSec()I
    .registers 1

    .line 152
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectMaxTimeDiffSec:I

    return p0
.end method

.method public getNwSelectIpSecLossDetectMinSeqInc()I
    .registers 1

    .line 148
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectMinSeqInc:I

    return p0
.end method

.method public getNwSelectIpSecLossDetectPercentThreshold()I
    .registers 1

    .line 140
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectPercentThreshold:I

    return p0
.end method

.method public getNwSelectIpSecLossDetectPollIntervalSec()I
    .registers 1

    .line 136
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectPollIntervalSec:I

    return p0
.end method

.method public getNwSelectIpSecLossDetectRapidDurationSec()I
    .registers 1

    .line 160
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectRapidDurationSec:I

    return p0
.end method

.method public getNwSelectIpSecLossDetectRapidPollIntervalSec()I
    .registers 1

    .line 156
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectIpSecLossDetectRapidPollIntervalSec:I

    return p0
.end method

.method public getNwSelectPenaltyTimeoutMillis()Ljava/util/List;
    .registers 1

    .line 165
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->mNwSelectPenaltyTimeoutMillis:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
