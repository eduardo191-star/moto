.class public Lcom/android/server/wifi/WifiWakeMetrics$Session;
.super Ljava/lang/Object;
.source "WifiWakeMetrics.java"


# instance fields
.field mInitEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

.field private mInitializeNetworks:I

.field mResetEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

.field private final mStartNetworks:I

.field private final mStartTimestamp:J

.field mUnlockEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

.field mWakeupEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;


# direct methods
.method public constructor <init>(IJ)V
    .registers 5

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 220
    iput v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitializeNetworks:I

    .line 237
    iput p1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartNetworks:I

    .line 238
    iput-wide p2, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartTimestamp:J

    return-void
.end method


# virtual methods
.method public buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;
    .registers 4

    .line 308
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;-><init>()V

    .line 309
    iget-wide v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartTimestamp:J

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->startTimeMillis:J

    .line 310
    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartNetworks:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtStart:I

    .line 312
    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-eqz v1, :cond_1b

    .line 313
    iget v2, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitializeNetworks:I

    iput v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtInitialize:I

    .line 314
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->initializeEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    .line 316
    :cond_1b
    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mUnlockEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-eqz v1, :cond_25

    .line 317
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->unlockEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    .line 319
    :cond_25
    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mWakeupEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-eqz v1, :cond_2f

    .line 320
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->wakeupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    .line 322
    :cond_2f
    iget-object p0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mResetEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-eqz p0, :cond_39

    .line 323
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->resetEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    :cond_39
    return-object v0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 331
    const-string v0, "WifiWakeMetrics.Session:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mStartTimestamp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mStartNetworks: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartNetworks:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mInitializeNetworks: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitializeNetworks:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mInitEvent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    const-string v2, "{}"

    if-nez v1, :cond_4d

    move-object v1, v2

    goto :goto_51

    :cond_4d
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mUnlockEvent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mUnlockEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-nez v1, :cond_68

    move-object v1, v2

    goto :goto_6c

    :cond_68
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_6c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mWakeupEvent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mWakeupEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-nez v1, :cond_83

    move-object v1, v2

    goto :goto_87

    :cond_83
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_87
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mResetEvent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mResetEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-nez p0, :cond_9d

    goto :goto_a1

    :cond_9d
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiWakeMetrics$Event;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_a1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public hasWakeupTriggered()Z
    .registers 1

    .line 289
    iget-object p0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mWakeupEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public recordInitializeEvent(IIJ)V
    .registers 7

    .line 251
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-nez v0, :cond_10

    .line 252
    iput p2, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitializeNetworks:I

    .line 253
    new-instance p2, Lcom/android/server/wifi/WifiWakeMetrics$Event;

    iget-wide v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartTimestamp:J

    sub-long/2addr p3, v0

    invoke-direct {p2, p1, p3, p4}, Lcom/android/server/wifi/WifiWakeMetrics$Event;-><init>(IJ)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mInitEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    :cond_10
    return-void
.end method

.method public recordResetEvent(IJ)V
    .registers 7

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mResetEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-nez v0, :cond_e

    .line 302
    new-instance v0, Lcom/android/server/wifi/WifiWakeMetrics$Event;

    iget-wide v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartTimestamp:J

    sub-long/2addr p2, v1

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiWakeMetrics$Event;-><init>(IJ)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mResetEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    :cond_e
    return-void
.end method

.method public recordUnlockEvent(IJ)V
    .registers 7

    .line 266
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mUnlockEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-nez v0, :cond_e

    .line 267
    new-instance v0, Lcom/android/server/wifi/WifiWakeMetrics$Event;

    iget-wide v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartTimestamp:J

    sub-long/2addr p2, v1

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiWakeMetrics$Event;-><init>(IJ)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mUnlockEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    :cond_e
    return-void
.end method

.method public recordWakeupEvent(IJ)V
    .registers 7

    .line 280
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mWakeupEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    if-nez v0, :cond_e

    .line 281
    new-instance v0, Lcom/android/server/wifi/WifiWakeMetrics$Event;

    iget-wide v1, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mStartTimestamp:J

    sub-long/2addr p2, v1

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiWakeMetrics$Event;-><init>(IJ)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics$Session;->mWakeupEvent:Lcom/android/server/wifi/WifiWakeMetrics$Event;

    :cond_e
    return-void
.end method
