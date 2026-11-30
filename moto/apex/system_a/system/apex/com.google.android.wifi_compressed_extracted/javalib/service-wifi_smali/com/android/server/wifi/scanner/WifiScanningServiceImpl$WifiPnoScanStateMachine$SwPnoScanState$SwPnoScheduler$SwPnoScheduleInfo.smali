.class final Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;
.super Ljava/lang/Object;
.source "WifiScanningServiceImpl.java"


# instance fields
.field private final mBackoff:Z

.field private final mExact:Z

.field private final mMaxIterations:I

.field private final mTimerBaseMs:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmBackoff(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mBackoff:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmExact(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mExact:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxIterations(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mMaxIterations:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTimerBaseMs(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mTimerBaseMs:I

    return p0
.end method

.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;IZIZ)V
    .registers 6

    .line 2844
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    if-lt p2, p1, :cond_11

    if-lt p4, p1, :cond_11

    .line 2849
    iput p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mMaxIterations:I

    .line 2850
    iput-boolean p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mExact:Z

    .line 2851
    iput p4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mTimerBaseMs:I

    .line 2852
    iput-boolean p5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->mBackoff:Z

    return-void

    .line 2846
    :cond_11
    const-string p0, "WifiScanningService"

    const-string p1, "Invalid Sw PNO Schedule Info."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2847
    const-string p0, "Invalid Sw PNO Schedule Info"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
