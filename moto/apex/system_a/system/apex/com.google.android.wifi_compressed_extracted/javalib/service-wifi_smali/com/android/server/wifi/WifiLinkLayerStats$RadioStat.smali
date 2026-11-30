.class public Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;
.super Ljava/lang/Object;
.source "WifiLinkLayerStats.java"


# instance fields
.field public final channelStatsMap:Landroid/util/SparseArray;

.field public on_time:I

.field public on_time_background_scan:I

.field public on_time_hs20_scan:I

.field public on_time_nan_scan:I

.field public on_time_pno_scan:I

.field public on_time_roam_scan:I

.field public on_time_scan:I

.field public radio_id:I

.field public rx_time:I

.field public tx_time:I

.field public tx_time_in_ms_per_level:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 442
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 491
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->channelStatsMap:Landroid/util/SparseArray;

    return-void
.end method
