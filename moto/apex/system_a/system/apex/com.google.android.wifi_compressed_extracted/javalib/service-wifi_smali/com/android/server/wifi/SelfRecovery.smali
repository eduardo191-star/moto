.class public Lcom/android/server/wifi/SelfRecovery;
.super Ljava/lang/Object;
.source "SelfRecovery.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mLastSelfRecoveryTimeStampMillis:J

.field private final mPastRestartTimes:Ljava/util/LinkedList;

.field private mRecoveryState:I

.field private mSelfRecoveryReason:I

.field private mSubsystemRestartListener:Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/SelfRecovery;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SelfRecovery;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/SelfRecovery;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SelfRecovery;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecoveryState(Lcom/android/server/wifi/SelfRecovery;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSelfRecoveryReason(Lcom/android/server/wifi/SelfRecovery;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/SelfRecovery;->mSelfRecoveryReason:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmLastSelfRecoveryTimeStampMillis(Lcom/android/server/wifi/SelfRecovery;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/SelfRecovery;->mLastSelfRecoveryTimeStampMillis:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRecoveryState(Lcom/android/server/wifi/SelfRecovery;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mconvertSelfRecoveryReason(Lcom/android/server/wifi/SelfRecovery;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->convertSelfRecoveryReason(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetTimeElapsedFromLastTrigger(Lcom/android/server/wifi/SelfRecovery;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SelfRecovery;->getTimeElapsedFromLastTrigger()J

    move-result-wide v0

    return-wide v0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiGlobals;)V
    .registers 8

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 86
    iput-wide v0, p0, Lcom/android/server/wifi/SelfRecovery;->mLastSelfRecoveryTimeStampMillis:J

    .line 173
    iput-object p1, p0, Lcom/android/server/wifi/SelfRecovery;->mContext:Landroid/content/Context;

    .line 174
    iput-object p2, p0, Lcom/android/server/wifi/SelfRecovery;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 175
    iput-object p3, p0, Lcom/android/server/wifi/SelfRecovery;->mClock:Lcom/android/server/wifi/Clock;

    .line 176
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SelfRecovery;->mPastRestartTimes:Ljava/util/LinkedList;

    .line 177
    iput-object p4, p0, Lcom/android/server/wifi/SelfRecovery;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 178
    new-instance p1, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;-><init>(Lcom/android/server/wifi/SelfRecovery;Lcom/android/server/wifi/SelfRecovery-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/SelfRecovery;->mSubsystemRestartListener:Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;

    .line 179
    invoke-virtual {p4, p1}, Lcom/android/server/wifi/WifiNative;->registerSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;)V

    .line 180
    iput-object p5, p0, Lcom/android/server/wifi/SelfRecovery;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    const/4 p1, 0x0

    .line 181
    iput p1, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    return-void
.end method

.method private convertSelfRecoveryReason(I)I
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_18

    const/4 v0, 0x2

    if-eq p1, p0, :cond_17

    const/4 p0, 0x3

    if-eq p1, v0, :cond_16

    const/4 v0, 0x4

    if-eq p1, p0, :cond_15

    const/4 p0, 0x5

    if-eq p1, v0, :cond_14

    if-eq p1, p0, :cond_13

    const/4 p0, 0x0

    return p0

    :cond_13
    const/4 p0, 0x6

    :cond_14
    return p0

    :cond_15
    return v0

    :cond_16
    return p0

    :cond_17
    return v0

    :cond_18
    return p0
.end method

.method public static getRecoveryReasonAsString(I)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_2f

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_29

    const/4 v0, 0x3

    if-eq p0, v0, :cond_26

    const/4 v0, 0x4

    if-eq p0, v0, :cond_23

    const/4 v0, 0x5

    if-eq p0, v0, :cond_20

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 109
    :cond_20
    const-string p0, "Interface Added"

    return-object p0

    .line 107
    :cond_23
    const-string p0, "Subsystem Restart"

    return-object p0

    .line 105
    :cond_26
    const-string p0, "API call (e.g. user)"

    return-object p0

    .line 103
    :cond_29
    const-string p0, "Sta Interface Down"

    return-object p0

    .line 101
    :cond_2c
    const-string p0, "WifiNative Failure"

    return-object p0

    .line 99
    :cond_2f
    const-string p0, "Last Resort Watchdog"

    return-object p0
.end method

.method private getTimeElapsedFromLastTrigger()J
    .registers 5

    .line 308
    iget-wide v0, p0, Lcom/android/server/wifi/SelfRecovery;->mLastSelfRecoveryTimeStampMillis:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_b

    const-wide/16 v0, -0x1

    return-wide v0

    .line 311
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/SelfRecovery;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/SelfRecovery;->mLastSelfRecoveryTimeStampMillis:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private trimPastRestartTimes()V
    .registers 8

    .line 276
    iget-object v0, p0, Lcom/android/server/wifi/SelfRecovery;->mPastRestartTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 277
    iget-object p0, p0, Lcom/android/server/wifi/SelfRecovery;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 278
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_29

    .line 279
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    .line 280
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/32 v5, 0x36ee80

    cmp-long p0, v3, v5

    if-lez p0, :cond_29

    .line 281
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_c

    :cond_29
    return-void
.end method


# virtual methods
.method public isRecoveryInProgress()Z
    .registers 1

    .line 136
    iget p0, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public onRecoveryCompleted()V
    .registers 2

    const/4 v0, 0x0

    .line 119
    iput v0, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    return-void
.end method

.method public onWifiStopped()V
    .registers 3

    .line 126
    iget v0, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    .line 127
    invoke-virtual {p0}, Lcom/android/server/wifi/SelfRecovery;->onRecoveryCompleted()V

    :cond_8
    return-void
.end method

.method public trigger(I)V
    .registers 12

    .line 197
    invoke-direct {p0}, Lcom/android/server/wifi/SelfRecovery;->getTimeElapsedFromLastTrigger()J

    move-result-wide v0

    .line 198
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/SelfRecovery;->mLastSelfRecoveryTimeStampMillis:J

    const/4 v2, 0x3

    const/4 v3, 0x5

    const/4 v4, 0x2

    const/16 v5, 0x295

    .line 199
    const-string v6, "WifiSelfRecovery"

    const/4 v7, 0x1

    if-eqz p1, :cond_2b

    if-eq p1, v7, :cond_2b

    if-eq p1, v4, :cond_2b

    if-eq p1, v2, :cond_2b

    if-eq p1, v3, :cond_2b

    .line 202
    const-string v2, "Invalid trigger reason. Ignoring..."

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->convertSelfRecoveryReason(I)I

    move-result p0

    .line 203
    invoke-static {v5, p0, v4, v0, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIJ)V

    return-void

    :cond_2b
    if-ne p1, v4, :cond_41

    .line 210
    const-string v3, "STA interface down, disable wifi"

    invoke-static {v6, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    iget-object v3, p0, Lcom/android/server/wifi/SelfRecovery;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v3}, Lcom/android/server/wifi/ActiveModeWarden;->recoveryDisableWifi()V

    .line 212
    iput v7, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    .line 214
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->convertSelfRecoveryReason(I)I

    move-result p0

    .line 213
    invoke-static {v5, p0, v2, v0, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIJ)V

    return-void

    .line 220
    :cond_41
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v8, "Triggering recovery for reason: "

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/wifi/SelfRecovery;->getRecoveryReasonAsString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p1, v3, :cond_6e

    .line 221
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 222
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isWifiInterfaceAddedSelfRecoveryEnabled()Z

    move-result v2

    if-nez v2, :cond_6e

    .line 223
    const-string v2, "Recovery on added interface is disabled. Ignoring..."

    invoke-static {v6, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->convertSelfRecoveryReason(I)I

    move-result p0

    const/4 p1, 0x4

    .line 224
    invoke-static {v5, p0, p1, v0, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIJ)V

    return-void

    :cond_6e
    if-ne p1, v7, :cond_d3

    .line 231
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v8, 0x7f050067

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    if-nez v2, :cond_93

    .line 234
    const-string v2, "Recovery disabled. Disabling wifi"

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v2}, Lcom/android/server/wifi/ActiveModeWarden;->recoveryDisableWifi()V

    .line 236
    iput v7, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    .line 238
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->convertSelfRecoveryReason(I)I

    move-result p0

    .line 237
    invoke-static {v5, p0, v3, v0, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIJ)V

    return-void

    .line 243
    :cond_93
    invoke-direct {p0}, Lcom/android/server/wifi/SelfRecovery;->trimPastRestartTimes()V

    .line 244
    iget-object v3, p0, Lcom/android/server/wifi/SelfRecovery;->mPastRestartTimes:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    if-lt v3, v2, :cond_c4

    .line 245
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Already restarted wifi "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " times in last 1 hour. Disabling wifi"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v2}, Lcom/android/server/wifi/ActiveModeWarden;->recoveryDisableWifi()V

    .line 248
    iput v7, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    .line 250
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->convertSelfRecoveryReason(I)I

    move-result p0

    const/4 p1, 0x6

    .line 249
    invoke-static {v5, p0, p1, v0, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIJ)V

    return-void

    .line 255
    :cond_c4
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery;->mPastRestartTimes:Ljava/util/LinkedList;

    iget-object v3, p0, Lcom/android/server/wifi/SelfRecovery;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 258
    :cond_d3
    iput p1, p0, Lcom/android/server/wifi/SelfRecovery;->mSelfRecoveryReason:I

    .line 259
    iput v4, p0, Lcom/android/server/wifi/SelfRecovery;->mRecoveryState:I

    .line 260
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiNative;->startSubsystemRestart()Z

    move-result v2

    if-nez v2, :cond_e7

    .line 262
    iget-object p0, p0, Lcom/android/server/wifi/SelfRecovery;->mSubsystemRestartListener:Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;

    const/16 v2, 0x8

    invoke-static {p0, p1, v0, v1, v2}, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->-$$Nest$monSubsystemRestart(Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;IJI)V

    return-void

    .line 267
    :cond_e7
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->convertSelfRecoveryReason(I)I

    move-result p0

    .line 266
    invoke-static {v5, p0, v7, v0, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIJ)V

    return-void
.end method
