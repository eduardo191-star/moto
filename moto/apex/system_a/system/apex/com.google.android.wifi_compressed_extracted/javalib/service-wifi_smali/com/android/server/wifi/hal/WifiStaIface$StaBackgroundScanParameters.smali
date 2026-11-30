.class public Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;
.super Ljava/lang/Object;
.source "WifiStaIface.java"


# instance fields
.field public basePeriodInMs:I

.field public buckets:Ljava/util/List;

.field public maxApPerScan:I

.field public reportThresholdNumScans:I

.field public reportThresholdPercent:I


# direct methods
.method public constructor <init>(IIIILjava/util/List;)V
    .registers 6

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->basePeriodInMs:I

    .line 69
    iput p2, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->maxApPerScan:I

    .line 70
    iput p3, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->reportThresholdPercent:I

    .line 71
    iput p4, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->reportThresholdNumScans:I

    .line 72
    iput-object p5, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->buckets:Ljava/util/List;

    return-void
.end method
