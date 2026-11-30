.class public Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
.super Ljava/lang/Object;
.source "SessionMetricsStats.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "SessionMetricsStats"

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;


# instance fields
.field private blacklist mCountOfFailedOutgoingDatagram:I

.field private blacklist mCountOfIncomingDatagramFailed:I

.field private blacklist mCountOfSuccessfulIncomingDatagram:I

.field private blacklist mCountOfSuccessfulOutgoingDatagram:I

.field private blacklist mCountOfTimedOutUserMessagesWaitingForAck:I

.field private blacklist mCountOfTimedOutUserMessagesWaitingForConnection:I

.field private blacklist mInitializationProcessingTimeMillis:J

.field private blacklist mInitializationResult:I

.field private blacklist mIsDemoMode:Z

.field private blacklist mMaxNtnSignalStrengthLevel:I

.field private blacklist mRadioTechnology:I

.field private blacklist mSessionDurationSec:I

.field private blacklist mTerminationProcessingTimeMillis:J

.field private blacklist mTerminationResult:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->initializeSessionMetricsParam()V

    return-void
.end method

.method private blacklist addCountOfTimedOutUserMessagesWaitingForAck(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 3
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    return-object p0

    .line 177
    :cond_4
    iget p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 178
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addCountOfTimedOutUserMessagesWaitingForAck: current count="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    return-object p0
.end method

.method private blacklist addCountOfTimedOutUserMessagesWaitingForConnection(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 3
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    return-object p0

    .line 163
    :cond_4
    iget p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 164
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addCountOfTimedOutUserMessagesWaitingForConnection: current count="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    return-object p0
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 1

    .line 68
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    if-nez v0, :cond_10

    .line 69
    const-string v0, "create new SessionMetricsStats."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->loge(Ljava/lang/String;)V

    .line 70
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-direct {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 72
    :cond_10
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    return-object v0
.end method

.method private blacklist initializeSessionMetricsParam()V
    .registers 4

    const/4 v0, 0x0

    .line 266
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mInitializationResult:I

    .line 267
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mRadioTechnology:I

    .line 268
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mTerminationResult:I

    const-wide/16 v1, 0x0

    .line 269
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mInitializationProcessingTimeMillis:J

    .line 270
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mTerminationProcessingTimeMillis:J

    .line 271
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mSessionDurationSec:I

    .line 272
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulOutgoingDatagram:I

    .line 273
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfFailedOutgoingDatagram:I

    .line 274
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 275
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 276
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulIncomingDatagram:I

    .line 277
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfIncomingDatagramFailed:I

    .line 278
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mIsDemoMode:Z

    .line 279
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mMaxNtnSignalStrengthLevel:I

    return-void
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 289
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public blacklist addCountOfFailedIncomingDatagram()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 3

    .line 193
    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfIncomingDatagramFailed:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfIncomingDatagramFailed:I

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addCountOfFailedIncomingDatagram: current count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfIncomingDatagramFailed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    return-object p0
.end method

.method public blacklist addCountOfFailedOutgoingDatagram(II)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 5
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    return-object p0

    .line 143
    :cond_4
    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfFailedOutgoingDatagram:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfFailedOutgoingDatagram:I

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addCountOfFailedOutgoingDatagram: current count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfFailedOutgoingDatagram:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    const/16 v0, 0x12

    if-ne p2, v0, :cond_28

    .line 147
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->addCountOfTimedOutUserMessagesWaitingForConnection(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    goto :goto_2f

    :cond_28
    const/16 v0, 0x18

    if-ne p2, v0, :cond_2f

    .line 149
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->addCountOfTimedOutUserMessagesWaitingForAck(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    :cond_2f
    :goto_2f
    return-object p0
.end method

.method public blacklist addCountOfSuccessfulIncomingDatagram()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 3

    .line 185
    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulIncomingDatagram:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulIncomingDatagram:I

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addCountOfSuccessfulIncomingDatagram: current count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulIncomingDatagram:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    return-object p0
.end method

.method public blacklist addCountOfSuccessfulOutgoingDatagram(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 3
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    return-object p0

    .line 128
    :cond_4
    iget p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulOutgoingDatagram:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulOutgoingDatagram:I

    .line 129
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addCountOfSuccessfulOutgoingDatagram: current count="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulOutgoingDatagram:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    return-object p0
.end method

.method public blacklist getSessionInitializationProcessingTimeMillis()J
    .registers 3

    .line 257
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mInitializationProcessingTimeMillis:J

    return-wide v0
.end method

.method public blacklist getSessionTerminationProcessingTimeMillis()J
    .registers 3

    .line 262
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mTerminationProcessingTimeMillis:J

    return-wide v0
.end method

.method public blacklist reportSessionMetrics()V
    .registers 4

    .line 218
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;-><init>()V

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mInitializationResult:I

    .line 220
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setSatelliteServiceInitializationResult(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mRadioTechnology:I

    .line 221
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setSatelliteTechnology(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mTerminationResult:I

    .line 222
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setTerminationResult(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mInitializationProcessingTimeMillis:J

    .line 223
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setInitializationProcessingTime(J)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mTerminationProcessingTimeMillis:J

    .line 224
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setTerminationProcessingTime(J)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mSessionDurationSec:I

    .line 225
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setSessionDuration(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulOutgoingDatagram:I

    .line 226
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setCountOfOutgoingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfFailedOutgoingDatagram:I

    .line 227
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setCountOfOutgoingDatagramFailed(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulIncomingDatagram:I

    .line 228
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setCountOfIncomingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfIncomingDatagramFailed:I

    .line 229
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setCountOfIncomingDatagramFailed(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mIsDemoMode:Z

    .line 230
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setIsDemoMode(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mMaxNtnSignalStrengthLevel:I

    .line 231
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->setMaxNtnSignalStrengthLevel(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;

    move-result-object v0

    .line 232
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams;

    move-result-object v0

    .line 233
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reportSessionMetrics: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    .line 234
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteSessionMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSessionParams;)V

    .line 235
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->initializeSessionMetricsParam()V

    return-void
.end method

.method public blacklist requestSatelliteSessionStats(ILandroid/os/ResultReceiver;)V
    .registers 5
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 240
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 241
    new-instance v0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;

    invoke-direct {v0}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;-><init>()V

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfSuccessfulOutgoingDatagram:I

    .line 242
    invoke-virtual {v0, v1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->setCountOfSuccessfulUserMessages(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfFailedOutgoingDatagram:I

    .line 243
    invoke-virtual {v0, v1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->setCountOfUnsuccessfulUserMessages(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 244
    invoke-virtual {v0, v1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->setCountOfTimedOutUserMessagesWaitingForConnection(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;

    move-result-object v0

    iget p0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 246
    invoke-virtual {v0, p0}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->setCountOfTimedOutUserMessagesWaitingForAck(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;

    move-result-object p0

    .line 249
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getInstance()Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingUserMessagesCount()I

    move-result v0

    .line 248
    invoke-virtual {p0, v0}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->setCountOfUserMessagesInQueueToBeSent(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;

    move-result-object p0

    .line 250
    invoke-virtual {p0}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->build()Landroid/telephony/satellite/SatelliteSessionStats;

    move-result-object p0

    .line 251
    const-string v0, "session_stats"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/4 p0, 0x0

    .line 252
    invoke-virtual {p2, p0, p1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void
.end method

.method public blacklist setInitializationProcessingTime(J)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 5

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setInitializationProcessingTime("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    .line 102
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mInitializationProcessingTimeMillis:J

    return-object p0
.end method

.method public blacklist setInitializationResult(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 4

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setInitializationResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    .line 79
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mInitializationResult:I

    return-object p0
.end method

.method public blacklist setIsDemoMode(Z)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 3

    .line 200
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mIsDemoMode:Z

    .line 201
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setIsDemoMode("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mIsDemoMode:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    return-object p0
.end method

.method public blacklist setSatelliteTechnology(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 4

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSatelliteTechnology("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    .line 87
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mRadioTechnology:I

    return-object p0
.end method

.method public blacklist setSessionDurationSec(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 4

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSessionDuration("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    .line 116
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mSessionDurationSec:I

    return-object p0
.end method

.method public blacklist setTerminationProcessingTime(J)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 5

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTerminationProcessingTime("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    .line 109
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mTerminationProcessingTimeMillis:J

    return-object p0
.end method

.method public blacklist setTerminationResult(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 4

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTerminationResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    .line 95
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mTerminationResult:I

    return-object p0
.end method

.method public blacklist updateMaxNtnSignalStrengthLevel(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .registers 4

    .line 208
    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mMaxNtnSignalStrengthLevel:I

    if-le p1, v0, :cond_6

    .line 209
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mMaxNtnSignalStrengthLevel:I

    .line 211
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateMaxNtnSignalsStrength: latest signal strength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", max signal strength="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->mMaxNtnSignalStrengthLevel:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->logd(Ljava/lang/String;)V

    return-object p0
.end method
