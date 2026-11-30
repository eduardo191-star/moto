.class public Lcom/android/server/uwb/UwbMetrics;
.super Ljava/lang/Object;
.source "UwbMetrics.java"


# static fields
.field private static final SUPPORTED_RANGING_MEASUREMENT_TYPES:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;


# instance fields
.field private mFirstDeviceInitFailure:Z

.field private mLastRangingDataLogTimeMs:J

.field private final mLock:Ljava/lang/Object;

.field private mNumApps:I

.field private mNumDeviceInitFailure:I

.field private mNumDeviceInitSuccess:I

.field private mNumDeviceStatusError:I

.field private mNumUciGenericError:I

.field private final mOpenedSessionMap:Landroid/util/SparseArray;

.field private final mRangingReportList:Ljava/util/Deque;

.field private final mRangingSessionList:Ljava/util/Deque;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private final mUwbStateChangeInfoList:Ljava/util/Deque;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/uwb/UwbMetrics;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbMetrics;)Lcom/android/server/uwb/UwbInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mconvertNlos(Lcom/android/server/uwb/UwbMetrics;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics;->convertNlos(I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    .line 60
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    .line 61
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    .line 62
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 60
    invoke-static {v0, v1, v2}, Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbMetrics;->SUPPORTED_RANGING_MEASUREMENT_TYPES:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 4

    .line 392
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbStateChangeInfoList:Ljava/util/Deque;

    .line 65
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mRangingSessionList:Ljava/util/Deque;

    .line 66
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    .line 67
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mRangingReportList:Ljava/util/Deque;

    const/4 v0, 0x0

    .line 68
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumApps:I

    .line 70
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    .line 743
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitSuccess:I

    .line 744
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitFailure:I

    .line 745
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbMetrics;->mFirstDeviceInitFailure:Z

    .line 746
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceStatusError:I

    .line 747
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumUciGenericError:I

    .line 393
    iput-object p1, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private convertNlos(I)I
    .registers 2

    .line 0
    if-nez p1, :cond_4

    const/4 p0, 0x2

    return p0

    :cond_4
    const/4 p0, 0x1

    if-ne p1, p0, :cond_8

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private getAttributionSourceForMetrics(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/content/AttributionSource;
    .registers 2

    .line 420
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->hasNonPrivilegedApp()Z

    move-result p0

    if-eqz p0, :cond_b

    .line 421
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAnyNonPrivilegedAppInAttributionSource()Landroid/content/AttributionSource;

    move-result-object p0

    return-object p0

    .line 422
    :cond_b
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object p0

    return-object p0
.end method

.method private getCountBucket(I)I
    .registers 3

    .line 0
    if-gtz p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x5

    if-gt p1, p0, :cond_9

    const/4 p0, 0x2

    return p0

    :cond_9
    const/16 v0, 0x14

    if-gt p1, v0, :cond_f

    const/4 p0, 0x3

    return p0

    :cond_f
    const/16 v0, 0x64

    if-gt p1, v0, :cond_15

    const/4 p0, 0x4

    return p0

    :cond_15
    const/16 v0, 0x1f4

    if-gt p1, v0, :cond_1a

    return p0

    :cond_1a
    const/4 p0, 0x6

    return p0
.end method

.method private getDurationBucket(I)I
    .registers 2

    .line 0
    const/16 p0, 0x3e8

    if-gt p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/16 p0, 0x2710

    if-gt p1, p0, :cond_c

    const/4 p0, 0x2

    return p0

    :cond_c
    const p0, 0xea60

    if-gt p1, p0, :cond_13

    const/4 p0, 0x3

    return p0

    :cond_13
    const p0, 0x927c0

    if-gt p1, p0, :cond_1a

    const/4 p0, 0x4

    return p0

    :cond_1a
    const p0, 0x36ee80

    if-gt p1, p0, :cond_21

    const/4 p0, 0x5

    return p0

    :cond_21
    const/4 p0, 0x6

    return p0
.end method

.method private getRangingReport(ILcom/android/server/uwb/data/UwbRangingData;)Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_22

    const/4 v0, 0x2

    if-eq p1, v0, :cond_16

    const/4 v0, 0x3

    if-eq p1, v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 690
    :cond_c
    new-instance p1, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;

    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingOwrAoaMeasure()Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;-><init>(Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V

    return-object p1

    .line 687
    :cond_16
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbRangingData;->getUwbDlTDoAMeasurements()[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;

    move-result-object p1

    .line 688
    new-instance p2, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;

    aget-object p1, p1, v1

    invoke-direct {p2, p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;-><init>(Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;)V

    return-object p2

    .line 683
    :cond_22
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingTwoWayMeasures()[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

    move-result-object p1

    .line 684
    new-instance p2, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;

    aget-object p1, p1, v1

    invoke-direct {p2, p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;-><init>(Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/data/UwbTwoWayMeasurement;)V

    return-object p2
.end method

.method private incrementDeviceInitFailureCount(Z)V
    .registers 4

    .line 760
    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitFailure:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitFailure:I

    if-eqz p1, :cond_b

    .line 762
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbMetrics;->mFirstDeviceInitFailure:Z

    return-void

    :cond_b
    const/16 p0, 0x1c8

    .line 764
    invoke-static {p0, v1}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(II)V

    return-void
.end method

.method private incrementDeviceInitSuccessCount()V
    .registers 2

    .line 753
    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitSuccess:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitSuccess:I

    return-void
.end method

.method private takBugReportSessionInitError(Ljava/lang/String;)V
    .registers 3

    .line 482
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isSessionInitErrorBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 483
    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbDiagnostics()Lcom/android/server/uwb/UwbDiagnostics;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbDiagnostics;->takeBugReport(Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method private writeFirstValidRangingResultSinceStart(ILcom/android/server/uwb/UwbMetrics$RangingSessionStats;)V
    .registers 7

    .line 663
    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-static {p2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int p0, v0

    .line 665
    div-int/lit16 v0, p0, 0xc8

    invoke-static {p2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmAttributionSource(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Landroid/content/AttributionSource;

    move-result-object p2

    .line 666
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    const/16 v1, 0x194

    .line 665
    invoke-static {v1, p1, p0, v0, p2}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(IIIII)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 791
    iget-object p1, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 792
    :try_start_3
    const-string p3, "---- Dump of UwbMetrics ----"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 793
    const-string p3, "-- mUwbStateChangeInfoList --"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 794
    iget-object p3, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbStateChangeInfoList:Ljava/util/Deque;

    invoke-interface {p3}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_13
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;

    .line 795
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_13

    :catchall_27
    move-exception p0

    goto/16 :goto_118

    .line 797
    :cond_2a
    const-string p3, "-- mRangingSessionList --"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 798
    iget-object p3, p0, Lcom/android/server/uwb/UwbMetrics;->mRangingSessionList:Ljava/util/Deque;

    invoke-interface {p3}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_35
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    .line 799
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_35

    .line 801
    :cond_49
    const-string p3, "-- mOpenedSessionMap --"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 802
    :goto_4f
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_69

    .line 803
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_4f

    .line 805
    :cond_69
    const-string p3, "-- mRangingReportList --"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 806
    iget-object p3, p0, Lcom/android/server/uwb/UwbMetrics;->mRangingReportList:Ljava/util/Deque;

    invoke-interface {p3}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_74
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_88

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;

    .line 807
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_74

    .line 809
    :cond_88
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumApps="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumApps:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 810
    const-string p3, "-- Device operation success/error count --"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 811
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumDeviceInitSuccess = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitSuccess:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 812
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumDeviceInitFailure = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceInitFailure:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 813
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mFirstDeviceInitFailure = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/server/uwb/UwbMetrics;->mFirstDeviceInitFailure:Z

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 814
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumDeviceStatusError = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceStatusError:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 815
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumUciGenericError = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumUciGenericError:I

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 816
    const-string p0, "---- Dump of UwbMetrics ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 817
    monitor-exit p1

    return-void

    :goto_118
    monitor-exit p1
    :try_end_119
    .catchall {:try_start_3 .. :try_end_119} :catchall_27

    throw p0
.end method

.method public declared-synchronized incrementDeviceStatusErrorCount()V
    .registers 3

    monitor-enter p0

    .line 773
    :try_start_1
    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceStatusError:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumDeviceStatusError:I

    const/16 v0, 0x1c8

    const/4 v1, 0x2

    .line 774
    invoke-static {v0, v1}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(II)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 776
    monitor-exit p0

    return-void

    :catchall_f
    move-exception v0

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw v0
.end method

.method public declared-synchronized incrementUciGenericErrorCount()V
    .registers 3

    monitor-enter p0

    .line 782
    :try_start_1
    iget v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumUciGenericError:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics;->mNumUciGenericError:I

    const/16 v0, 0x1c8

    const/4 v1, 0x3

    .line 783
    invoke-static {v0, v1}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(II)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 785
    monitor-exit p0

    return-void

    :catchall_f
    move-exception v0

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw v0
.end method

.method public declared-synchronized logDataRx(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    monitor-enter p0

    .line 700
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_31

    .line 701
    :try_start_4
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    if-nez p1, :cond_17

    .line 703
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_15

    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    goto :goto_2f

    :cond_17
    if-nez p2, :cond_23

    .line 706
    :try_start_19
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmRxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    goto :goto_2c

    .line 708
    :cond_23
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmRxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 710
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_15

    .line 711
    monitor-exit p0

    return-void

    .line 710
    :goto_2f
    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_15

    :try_start_30
    throw p1

    :catchall_31
    move-exception p1

    monitor-exit p0
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_31

    throw p1
.end method

.method public declared-synchronized logDataToUpperLayer(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    monitor-enter p0

    .line 734
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_24

    .line 735
    :try_start_4
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    if-nez p1, :cond_17

    .line 737
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_15

    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    goto :goto_22

    .line 739
    :cond_17
    :try_start_17
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRxToUpperLayerCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v1

    add-int/2addr v1, p2

    invoke-static {p1, v1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmRxToUpperLayerCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 740
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_15

    .line 741
    monitor-exit p0

    return-void

    .line 740
    :goto_22
    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_15

    :try_start_23
    throw p1

    :catchall_24
    move-exception p1

    monitor-exit p0
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_24

    throw p1
.end method

.method public declared-synchronized logDataTx(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    monitor-enter p0

    .line 717
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_31

    .line 718
    :try_start_4
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    if-nez p1, :cond_17

    .line 720
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_15

    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    goto :goto_2f

    :cond_17
    if-nez p2, :cond_23

    .line 723
    :try_start_19
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmTxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmTxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    goto :goto_2c

    .line 725
    :cond_23
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmTxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmTxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 727
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_15

    .line 728
    monitor-exit p0

    return-void

    .line 727
    :goto_2f
    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_15

    :try_start_30
    throw p1

    :catchall_31
    move-exception p1

    monitor-exit p0
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_31

    throw p1
.end method

.method public logRangingCloseEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 28

    move-object/from16 v0, p0

    .line 513
    iget-object v1, v0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 514
    :try_start_5
    iget-object v2, v0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    if-nez v2, :cond_18

    .line 516
    monitor-exit v1

    return-void

    :catchall_15
    move-exception v0

    goto/16 :goto_c8

    :cond_18
    if-eqz p2, :cond_1c

    .line 519
    monitor-exit v1

    return-void

    .line 522
    :cond_1c
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_50

    .line 523
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v3

    iget-object v4, v0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v7

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)J

    move-result-wide v9

    sub-long/2addr v7, v9

    long-to-int v4, v7

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 525
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v3

    if-nez v3, :cond_49

    .line 526
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartNoValidReportCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartNoValidReportCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 528
    :cond_49
    invoke-static {v2, v5, v6}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;J)V

    const/4 v3, 0x0

    .line 529
    invoke-static {v2, v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;Z)V

    .line 532
    :cond_50
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProfileType()I

    move-result v3

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStsType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v4

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsInitiator(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v5

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsController(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v6

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsDiscoveredByFramework(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v7

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsOutOfBand(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v8

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v9

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v10

    .line 535
    invoke-direct {v0, v10}, Lcom/android/server/uwb/UwbMetrics;->getDurationBucket(I)I

    move-result v10

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v11

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmValidRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v12

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v13

    .line 537
    invoke-direct {v0, v13}, Lcom/android/server/uwb/UwbMetrics;->getCountBucket(I)I

    move-result v13

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmValidRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v14

    .line 538
    invoke-direct {v0, v14}, Lcom/android/server/uwb/UwbMetrics;->getCountBucket(I)I

    move-result v14

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v15

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartFailureCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v16

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartNoValidReportCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v17

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v18

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmTxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v19

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v20

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmTxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v21

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRxToUpperLayerCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v22

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRangingType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v23

    .line 544
    invoke-direct/range {p0 .. p1}, Lcom/android/server/uwb/UwbMetrics;->getAttributionSourceForMetrics(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/content/AttributionSource;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/AttributionSource;->getUid()I

    move-result v24

    const/16 v2, 0x193

    .line 532
    invoke-static/range {v2 .. v24}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(IIIZZZZIIIIIIIIIIIIIIII)V

    .line 545
    iget-object v0, v0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->delete(I)V

    .line 546
    monitor-exit v1

    return-void

    :goto_c8
    monitor-exit v1
    :try_end_c9
    .catchall {:try_start_5 .. :try_end_c9} :catchall_15

    throw v0
.end method

.method public logRangingInitEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 429
    iget-object v2, v0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 431
    :goto_7
    :try_start_7
    iget-object v3, v0, Lcom/android/server/uwb/UwbMetrics;->mRangingSessionList:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->size()I

    move-result v3

    const/16 v4, 0x80

    if-lt v3, v4, :cond_1a

    .line 432
    iget-object v3, v0, Lcom/android/server/uwb/UwbMetrics;->mRangingSessionList:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    goto :goto_7

    :catchall_17
    move-exception v0

    goto/16 :goto_b4

    .line 434
    :cond_1a
    new-instance v3, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v4

    .line 435
    invoke-direct/range {p0 .. p1}, Lcom/android/server/uwb/UwbMetrics;->getAttributionSourceForMetrics(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/content/AttributionSource;

    move-result-object v5

    .line 436
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParallelSessionCount()I

    move-result v6

    invoke-direct {v3, v0, v4, v5, v6}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;-><init>(Lcom/android/server/uwb/UwbMetrics;ILandroid/content/AttributionSource;I)V

    .line 437
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->parseParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    .line 438
    invoke-static {v3, v1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$mconvertInitStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 439
    iget-object v4, v0, Lcom/android/server/uwb/UwbMetrics;->mRangingSessionList:Ljava/util/Deque;

    invoke-interface {v4, v3}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 440
    iget-object v4, v0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v5

    invoke-virtual {v4, v5, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    if-eqz v1, :cond_6f

    .line 442
    const-string v4, "UwbMetrics"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Session init failed with status "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UWB Bugreport: session init failed reason "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbMetrics;->takBugReportSessionInitError(Ljava/lang/String;)V

    .line 445
    :cond_6f
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProfileType()I

    move-result v4

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStsType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v5

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsInitiator(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v6

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsController(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v7

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsDiscoveredByFramework(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v8

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsOutOfBand(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v9

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmChannel(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v10

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmInitStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v11

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmInitLatencyMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v12

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmInitLatencyMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v1

    div-int/lit8 v13, v1, 0x14

    .line 450
    invoke-direct/range {p0 .. p1}, Lcom/android/server/uwb/UwbMetrics;->getAttributionSourceForMetrics(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/content/AttributionSource;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v14

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRangingIntervalMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v15

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmParallelSessionCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v16

    invoke-static {v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmFilterConfigValue(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v17

    const/16 v3, 0x192

    .line 445
    invoke-static/range {v3 .. v17}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(IIIZZZZIIIIIIII)V

    .line 453
    monitor-exit v2

    return-void

    :goto_b4
    monitor-exit v2
    :try_end_b5
    .catchall {:try_start_7 .. :try_end_b5} :catchall_17

    throw v0
.end method

.method public logRangingResult(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbRangingData;Landroid/uwb/RangingMeasurement;)V
    .registers 33

    move-object/from16 v0, p0

    .line 596
    iget-object v1, v0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 597
    :try_start_5
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v2

    .line 598
    sget-object v3, Lcom/android/server/uwb/UwbMetrics;->SUPPORTED_RANGING_MEASUREMENT_TYPES:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/common/collect/ImmutableCollection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_129

    .line 599
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/uwb/data/UwbRangingData;->getNoOfRangingMeasures()I

    move-result v3

    const/4 v4, 0x1

    if-ge v3, v4, :cond_1e

    goto/16 :goto_129

    .line 603
    :cond_1e
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/uwb/data/UwbRangingData;->getSessionId()J

    move-result-wide v5

    long-to-int v3, v5

    .line 604
    iget-object v5, v0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    if-nez v5, :cond_32

    .line 607
    monitor-exit v1

    return-void

    :catchall_2f
    move-exception v0

    goto/16 :goto_12b

    .line 609
    :cond_32
    invoke-static {v5}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v6

    add-int/2addr v6, v4

    invoke-static {v5, v6}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 611
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProfileType()I

    move-result v8

    move-object/from16 v6, p2

    .line 613
    invoke-direct {v0, v2, v6}, Lcom/android/server/uwb/UwbMetrics;->getRangingReport(ILcom/android/server/uwb/data/UwbRangingData;)Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;

    move-result-object v2

    if-nez v2, :cond_48

    .line 615
    monitor-exit v1

    return-void

    .line 617
    :cond_48
    invoke-static {v2, v3}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fputmSessionId(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;I)V

    .line 618
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmRangingType(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v3

    invoke-static {v5, v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmRangingType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 620
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmIsStatusOk(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)Z

    move-result v3

    if-nez v3, :cond_5a

    .line 621
    monitor-exit v1

    return-void

    :cond_5a
    move-object/from16 v3, p3

    .line 623
    invoke-static {v2, v3}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$maddFilteredResults(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;Landroid/uwb/RangingMeasurement;)V

    .line 625
    invoke-static {v5}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmValidRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v3

    add-int/2addr v3, v4

    invoke-static {v5, v3}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmValidRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 626
    invoke-static {v5}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v3

    if-nez v3, :cond_73

    .line 627
    invoke-static {v5, v4}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;Z)V

    .line 628
    invoke-direct {v0, v8, v5}, Lcom/android/server/uwb/UwbMetrics;->writeFirstValidRangingResultSinceStart(ILcom/android/server/uwb/UwbMetrics$RangingSessionStats;)V

    .line 631
    :cond_73
    :goto_73
    iget-object v3, v0, Lcom/android/server/uwb/UwbMetrics;->mRangingReportList:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->size()I

    move-result v3
    :try_end_79
    .catchall {:try_start_5 .. :try_end_79} :catchall_2f

    .line 634
    iget-object v6, v0, Lcom/android/server/uwb/UwbMetrics;->mRangingReportList:Ljava/util/Deque;

    const/16 v7, 0x400

    if-lt v3, v7, :cond_83

    .line 632
    :try_start_7f
    invoke-interface {v6}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    goto :goto_73

    .line 634
    :cond_83
    invoke-interface {v6, v2}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 636
    iget-object v3, v0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v3}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v6

    .line 637
    iget-wide v9, v0, Lcom/android/server/uwb/UwbMetrics;->mLastRangingDataLogTimeMs:J

    sub-long v9, v6, v9

    iget-object v3, v0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v3}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v3

    .line 638
    invoke-virtual {v3}, Lcom/android/server/uwb/DeviceConfigFacade;->getRangingResultLogIntervalMs()I

    move-result v3

    int-to-long v11, v3

    cmp-long v3, v9, v11

    if-gez v3, :cond_a1

    .line 639
    monitor-exit v1

    return-void

    .line 641
    :cond_a1
    iput-wide v6, v0, Lcom/android/server/uwb/UwbMetrics;->mLastRangingDataLogTimeMs:J

    .line 643
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmDistanceCm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v3

    const v6, 0xffff

    const/4 v7, 0x0

    if-eq v3, v6, :cond_af

    move v10, v4

    goto :goto_b0

    :cond_af
    move v10, v7

    .line 644
    :goto_b0
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmAzimuthFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v3

    if-lez v3, :cond_b8

    move v14, v4

    goto :goto_b9

    :cond_b8
    move v14, v7

    .line 645
    :goto_b9
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmElevationFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v3

    if-lez v3, :cond_c2

    move/from16 v18, v4

    goto :goto_c4

    :cond_c2
    move/from16 v18, v7

    :goto_c4
    if-eqz v10, :cond_ce

    .line 646
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmDistanceCm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v3

    div-int/lit8 v3, v3, 0x32

    move v12, v3

    goto :goto_cf

    :cond_ce
    move v12, v7

    :goto_cf
    if-eqz v14, :cond_da

    .line 647
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmAzimuthDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v3

    div-int/lit8 v3, v3, 0xa

    move/from16 v16, v3

    goto :goto_dc

    :cond_da
    move/from16 v16, v7

    :goto_dc
    if-eqz v18, :cond_e4

    .line 648
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmElevationDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v3

    div-int/lit8 v7, v3, 0xa

    :cond_e4
    move/from16 v20, v7

    .line 649
    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmNlos(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v9

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmDistanceCm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v11

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmRssiDbm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v13

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmAzimuthDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v15

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmAzimuthFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v17

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmElevationDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v19

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmElevationFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v21

    invoke-static {v5}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRangingType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v22

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmFilteredDistanceCm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v23

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmFilteredAzimuthDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v24

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmFilteredAzimuthFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v25

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmFilteredElevationDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v26

    invoke-static {v2}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->-$$Nest$fgetmFilteredElevationFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I

    move-result v27

    .line 657
    invoke-direct/range {p0 .. p1}, Lcom/android/server/uwb/UwbMetrics;->getAttributionSourceForMetrics(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/content/AttributionSource;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v28

    const/16 v7, 0x195

    .line 649
    invoke-static/range {v7 .. v28}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(IIIZIIIZIIIZIIIIIIIIII)V

    .line 658
    monitor-exit v1

    return-void

    .line 600
    :cond_129
    :goto_129
    monitor-exit v1

    return-void

    .line 658
    :goto_12b
    monitor-exit v1
    :try_end_12c
    .catchall {:try_start_7f .. :try_end_12c} :catchall_2f

    throw v0
.end method

.method public logUwbStateChangeEvent(ZZZ)V
    .registers 7

    .line 401
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 403
    :goto_3
    :try_start_3
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbStateChangeInfoList:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    const/16 v2, 0x14

    if-lt v1, v2, :cond_15

    .line 404
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbStateChangeInfoList:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    goto :goto_3

    :catchall_13
    move-exception p0

    goto :goto_2c

    .line 406
    :cond_15
    new-instance v1, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;-><init>(Lcom/android/server/uwb/UwbMetrics;ZZ)V

    .line 407
    iget-object v2, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbStateChangeInfoList:Ljava/util/Deque;

    invoke-interface {v2, v1}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    if-eqz p1, :cond_2a

    if-eqz p2, :cond_27

    .line 410
    invoke-direct {p0}, Lcom/android/server/uwb/UwbMetrics;->incrementDeviceInitSuccessCount()V

    goto :goto_2a

    .line 412
    :cond_27
    invoke-direct {p0, p3}, Lcom/android/server/uwb/UwbMetrics;->incrementDeviceInitFailureCount(Z)V

    .line 415
    :cond_2a
    :goto_2a
    monitor-exit v0

    return-void

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_13

    throw p0
.end method

.method public longRangingStartEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 15

    .line 460
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 461
    :try_start_3
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    if-nez v0, :cond_16

    .line 463
    monitor-exit v1

    return-void

    :catchall_13
    move-exception v0

    move-object p0, v0

    goto :goto_6c

    .line 465
    :cond_16
    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 466
    invoke-static {v0, p2}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$mconvertRangingStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 467
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProfileType()I

    move-result v4

    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStsType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v5

    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsInitiator(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v6

    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsController(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v7

    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsDiscoveredByFramework(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v8

    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmIsOutOfBand(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v9

    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmRangingStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v10

    .line 470
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics;->getAttributionSourceForMetrics(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/content/AttributionSource;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v11

    const/16 v3, 0x1e9

    .line 467
    invoke-static/range {v3 .. v11}, Lcom/android/server/uwb/proto/UwbStatsLog;->write(IIIZZZZII)V

    if-eqz p2, :cond_61

    .line 472
    invoke-static {v0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartFailureCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-static {v0, p0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartFailureCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    const-wide/16 p0, 0x0

    .line 473
    invoke-static {v0, p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;J)V

    const/4 p0, 0x0

    .line 474
    invoke-static {v0, p0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;Z)V

    .line 475
    monitor-exit v1

    return-void

    .line 477
    :cond_61
    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide p0

    invoke-static {v0, p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;J)V

    .line 478
    monitor-exit v1

    return-void

    :goto_6c
    monitor-exit v1
    :try_end_6d
    .catchall {:try_start_3 .. :try_end_6d} :catchall_13

    throw p0
.end method

.method public longRangingStopEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 11

    .line 491
    iget-object v0, p0, Lcom/android/server/uwb/UwbMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 492
    :try_start_3
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics;->mOpenedSessionMap:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;

    if-nez p1, :cond_15

    .line 494
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    goto :goto_4d

    .line 496
    :cond_15
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_21

    .line 497
    monitor-exit v0

    return-void

    .line 499
    :cond_21
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z

    move-result v1

    if-nez v1, :cond_30

    .line 500
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartNoValidReportCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {p1, v1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartNoValidReportCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    :cond_30
    const/4 v1, 0x0

    .line 502
    invoke-static {p1, v1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;Z)V

    .line 503
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I

    move-result v1

    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v5

    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fgetmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    long-to-int p0, v5

    add-int/2addr v1, p0

    invoke-static {p1, v1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V

    .line 505
    invoke-static {p1, v3, v4}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->-$$Nest$fputmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;J)V

    .line 506
    monitor-exit v0

    return-void

    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_3 .. :try_end_4e} :catchall_13

    throw p0
.end method
