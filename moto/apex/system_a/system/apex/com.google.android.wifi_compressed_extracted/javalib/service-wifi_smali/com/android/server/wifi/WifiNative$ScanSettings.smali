.class public Lcom/android/server/wifi/WifiNative$ScanSettings;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field public base_period_ms:I

.field public buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

.field public enable6GhzRnr:Z

.field public hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

.field public max_ap_per_scan:I

.field public num_buckets:I

.field public report_threshold_num_scans:I

.field public report_threshold_percent:I

.field public scanType:I

.field public vendorIes:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3668
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
