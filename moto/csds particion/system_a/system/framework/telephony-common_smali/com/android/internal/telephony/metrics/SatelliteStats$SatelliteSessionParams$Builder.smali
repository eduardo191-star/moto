.class public Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
.super Ljava/lang/Object;
.source "SatelliteStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCountOfIncomingDatagramFailed:I

.field private blacklist mCountOfIncomingDatagramSuccess:I

.field private blacklist mCountOfOutgoingDatagramFailed:I

.field private blacklist mCountOfOutgoingDatagramSuccess:I

.field private blacklist mInitializationProcessingTimeMillis:J

.field private blacklist mIsDemoMode:Z

.field private blacklist mMaxNtnSignalStrengthLevel:I

.field private blacklist mSatelliteServiceInitializationResult:I

.field private blacklist mSatelliteTechnology:I

.field private blacklist mSessionDurationSec:I

.field private blacklist mTerminationProcessingTimeMillis:J

.field private blacklist mTerminationResult:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCountOfIncomingDatagramFailed(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfIncomingDatagramFailed:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfIncomingDatagramSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfIncomingDatagramSuccess:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfOutgoingDatagramFailed(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfOutgoingDatagramFailed:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfOutgoingDatagramSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfOutgoingDatagramSuccess:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmInitializationProcessingTimeMillis(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mInitializationProcessingTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsDemoMode(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mIsDemoMode:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxNtnSignalStrengthLevel(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mMaxNtnSignalStrengthLevel:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteServiceInitializationResult(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSatelliteServiceInitializationResult:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteTechnology(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSatelliteTechnology:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSessionDurationSec(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSessionDurationSec:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTerminationProcessingTimeMillis(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mTerminationProcessingTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTerminationResult(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mTerminationResult:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 4

    .line 702
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 703
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSatelliteServiceInitializationResult:I

    .line 704
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSatelliteTechnology:I

    .line 705
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mTerminationResult:I

    const-wide/16 v1, -0x1

    .line 706
    iput-wide v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mInitializationProcessingTimeMillis:J

    .line 707
    iput-wide v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mTerminationProcessingTimeMillis:J

    .line 708
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSessionDurationSec:I

    .line 709
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfOutgoingDatagramSuccess:I

    .line 710
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfOutgoingDatagramFailed:I

    .line 711
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfIncomingDatagramSuccess:I

    .line 712
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfIncomingDatagramFailed:I

    const/4 v0, 0x0

    .line 713
    iput-boolean v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mIsDemoMode:Z

    .line 714
    iput v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mMaxNtnSignalStrengthLevel:I

    return-void
.end method


# virtual methods
.method public blacklist build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams;
    .registers 4

    .line 803
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams;

    new-instance v1, Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-direct {v1}, Lcom/android/internal/telephony/metrics/SatelliteStats;-><init>()V

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams;-><init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams-IA;)V

    return-object v0
.end method

.method public blacklist setCountOfIncomingDatagramFailed(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 781
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfIncomingDatagramFailed:I

    return-object p0
.end method

.method public blacklist setCountOfIncomingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 775
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfIncomingDatagramSuccess:I

    return-object p0
.end method

.method public blacklist setCountOfOutgoingDatagramFailed(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 769
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfOutgoingDatagramFailed:I

    return-object p0
.end method

.method public blacklist setCountOfOutgoingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 763
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mCountOfOutgoingDatagramSuccess:I

    return-object p0
.end method

.method public blacklist setInitializationProcessingTime(J)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 3

    .line 745
    iput-wide p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mInitializationProcessingTimeMillis:J

    return-object p0
.end method

.method public blacklist setIsDemoMode(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 787
    iput-boolean p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mIsDemoMode:Z

    return-object p0
.end method

.method public blacklist setMaxNtnSignalStrengthLevel(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 794
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mMaxNtnSignalStrengthLevel:I

    return-object p0
.end method

.method public blacklist setSatelliteServiceInitializationResult(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 723
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSatelliteServiceInitializationResult:I

    return-object p0
.end method

.method public blacklist setSatelliteTechnology(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 732
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSatelliteTechnology:I

    return-object p0
.end method

.method public blacklist setSessionDuration(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 757
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mSessionDurationSec:I

    return-object p0
.end method

.method public blacklist setTerminationProcessingTime(J)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 3

    .line 751
    iput-wide p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mTerminationProcessingTimeMillis:J

    return-object p0
.end method

.method public blacklist setTerminationResult(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;
    .registers 2

    .line 739
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->mTerminationResult:I

    return-object p0
.end method
