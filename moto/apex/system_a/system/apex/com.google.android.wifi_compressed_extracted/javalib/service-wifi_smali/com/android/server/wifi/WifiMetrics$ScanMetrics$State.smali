.class Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field mClientUid:I

.field mPackageImportance:I

.field mTimeStartMillis:J

.field mWorkSource:Landroid/os/WorkSource;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 10292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10293
    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mWorkSource:Landroid/os/WorkSource;

    const/4 v0, -0x1

    .line 10294
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mClientUid:I

    .line 10296
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mPackageImportance:I

    return-void
.end method
