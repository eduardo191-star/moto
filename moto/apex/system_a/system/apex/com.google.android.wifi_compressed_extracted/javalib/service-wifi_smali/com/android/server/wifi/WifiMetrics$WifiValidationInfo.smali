.class Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mCaptivePortalDetected:Z

.field private mHasReportedValidationResult:Z

.field public mL3ConnectedStateTimestamp:J

.field public mLastValidationTimestamp:J

.field private mRssi:I

.field public mStatus:I

.field private mValidationCount:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCaptivePortalDetected(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mCaptivePortalDetected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasReportedValidationResult(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mHasReportedValidationResult:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRssi(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mRssi:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmValidationCount(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mValidationCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmCaptivePortalDetected(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mCaptivePortalDetected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasReportedValidationResult(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mHasReportedValidationResult:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRssi(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mRssi:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmValidationCount(Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mValidationCount:I

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 781
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 787
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mValidationCount:I

    .line 788
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;->mHasReportedValidationResult:Z

    return-void
.end method
