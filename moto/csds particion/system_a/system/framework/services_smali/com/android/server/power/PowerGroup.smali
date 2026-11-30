.class public Lcom/android/server/power/PowerGroup;
.super Ljava/lang/Object;
.source "PowerGroup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/power/PowerGroup$PowerGroupListener;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mDisplayManagerInternal:Landroid/hardware/display/DisplayManagerInternal;

.field final mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mGroupId:I

.field private mIsSandmanSummoned:Z

.field private mLastPowerOnTime:J

.field private mLastSleepTime:J

.field private mLastUserActivityEvent:I

.field private mLastUserActivityTime:J

.field private mLastUserActivityTimeNoChangeLights:J

.field private mLastWakeTime:J

.field private final mNotifier:Lcom/android/server/power/Notifier;

.field private mPoweringOn:Z

.field private mReady:Z

.field private mShutdownFlag:Z

.field private final mSupportsSandman:Z

.field private mUserActivitySummary:I

.field private mWakeLockSummary:I

.field private mWakefulness:I

.field private final mWakefulnessListener:Lcom/android/server/power/PowerGroup$PowerGroupListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 55
    const-class v0, Lcom/android/server/power/PowerGroup;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/power/PowerGroup;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(ILcom/android/server/power/PowerGroup$PowerGroupListener;Lcom/android/server/power/Notifier;Landroid/hardware/display/DisplayManagerInternal;IZZJ)V
    .registers 11
    .param p1, "groupId"    # I
    .param p2, "wakefulnessListener"    # Lcom/android/server/power/PowerGroup$PowerGroupListener;
    .param p3, "notifier"    # Lcom/android/server/power/Notifier;
    .param p4, "displayManagerInternal"    # Landroid/hardware/display/DisplayManagerInternal;
    .param p5, "wakefulness"    # I
    .param p6, "ready"    # Z
    .param p7, "supportsSandman"    # Z
    .param p8, "eventTime"    # J

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-direct {v0}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mShutdownFlag:Z

    .line 91
    iput p1, p0, Lcom/android/server/power/PowerGroup;->mGroupId:I

    .line 92
    iput-object p2, p0, Lcom/android/server/power/PowerGroup;->mWakefulnessListener:Lcom/android/server/power/PowerGroup$PowerGroupListener;

    .line 93
    iput-object p3, p0, Lcom/android/server/power/PowerGroup;->mNotifier:Lcom/android/server/power/Notifier;

    .line 94
    iput-object p4, p0, Lcom/android/server/power/PowerGroup;->mDisplayManagerInternal:Landroid/hardware/display/DisplayManagerInternal;

    .line 95
    iput p5, p0, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    .line 96
    iput-boolean p6, p0, Lcom/android/server/power/PowerGroup;->mReady:Z

    .line 97
    iput-boolean p7, p0, Lcom/android/server/power/PowerGroup;->mSupportsSandman:Z

    .line 98
    iput-wide p8, p0, Lcom/android/server/power/PowerGroup;->mLastWakeTime:J

    .line 99
    iput-wide p8, p0, Lcom/android/server/power/PowerGroup;->mLastSleepTime:J

    .line 100
    return-void
.end method

.method constructor <init>(ILcom/android/server/power/PowerGroup$PowerGroupListener;Lcom/android/server/power/Notifier;Landroid/hardware/display/DisplayManagerInternal;J)V
    .registers 8
    .param p1, "wakefulness"    # I
    .param p2, "wakefulnessListener"    # Lcom/android/server/power/PowerGroup$PowerGroupListener;
    .param p3, "notifier"    # Lcom/android/server/power/Notifier;
    .param p4, "displayManagerInternal"    # Landroid/hardware/display/DisplayManagerInternal;
    .param p5, "eventTime"    # J

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-direct {v0}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mShutdownFlag:Z

    .line 104
    iput v0, p0, Lcom/android/server/power/PowerGroup;->mGroupId:I

    .line 105
    iput-object p2, p0, Lcom/android/server/power/PowerGroup;->mWakefulnessListener:Lcom/android/server/power/PowerGroup$PowerGroupListener;

    .line 106
    iput-object p3, p0, Lcom/android/server/power/PowerGroup;->mNotifier:Lcom/android/server/power/Notifier;

    .line 107
    iput-object p4, p0, Lcom/android/server/power/PowerGroup;->mDisplayManagerInternal:Landroid/hardware/display/DisplayManagerInternal;

    .line 108
    iput p1, p0, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    .line 109
    iput-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mReady:Z

    .line 110
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mSupportsSandman:Z

    .line 111
    iput-wide p5, p0, Lcom/android/server/power/PowerGroup;->mLastWakeTime:J

    .line 112
    iput-wide p5, p0, Lcom/android/server/power/PowerGroup;->mLastSleepTime:J

    .line 113
    return-void
.end method


# virtual methods
.method dozeLocked(JII)Z
    .registers 21
    .param p1, "eventTime"    # J
    .param p3, "uid"    # I
    .param p4, "reason"    # I

    .line 255
    move-object/from16 v10, p0

    move/from16 v1, p4

    const/16 v0, 0x8

    const/4 v11, 0x1

    if-ne v1, v0, :cond_c

    .line 256
    iput-boolean v11, v10, Lcom/android/server/power/PowerGroup;->mShutdownFlag:Z

    .line 257
    return v11

    .line 261
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/power/PowerGroup;->getLastWakeTimeLocked()J

    move-result-wide v2

    cmp-long v0, p1, v2

    const/4 v2, 0x0

    if-ltz v0, :cond_1d

    iget v0, v10, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    invoke-static {v0}, Landroid/os/PowerManagerInternal;->isInteractive(I)Z

    move-result v0

    if-nez v0, :cond_1f

    :cond_1d
    goto/16 :goto_a7

    .line 265
    :cond_1f
    const-string/jumbo v0, "powerOffDisplay"

    const-wide/32 v12, 0x20000

    invoke-static {v12, v13, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 267
    nop

    .line 268
    :try_start_29
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 267
    const/16 v2, 0xd

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v6
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_a1

    .line 269
    .end local p4    # "reason":I
    .local v6, "reason":I
    :try_start_33
    iget-wide v0, v10, Lcom/android/server/power/PowerGroup;->mLastUserActivityTimeNoChangeLights:J

    iget-wide v2, v10, Lcom/android/server/power/PowerGroup;->mLastUserActivityTime:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sub-long v14, p1, v0

    .line 271
    .local v14, "millisSinceLastUserActivity":J
    sget-object v0, Lcom/android/server/power/PowerGroup;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Powering off display group due to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    invoke-static {v6}, Landroid/os/PowerManager;->sleepReasonToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (groupId= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/power/PowerGroup;->getGroupId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p3

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", millisSinceLastUserActivity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", lastUserActivityEvent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v10, Lcom/android/server/power/PowerGroup;->mLastUserActivityEvent:I

    .line 275
    invoke-static {v2}, Landroid/os/PowerManager;->userActivityEventToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 271
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    invoke-virtual {v10, v11}, Lcom/android/server/power/PowerGroup;->setSandmanSummonedLocked(Z)V

    .line 279
    const/4 v8, 0x0

    const/4 v0, 0x0

    const/4 v2, 0x3

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v3, p1

    move/from16 v5, p3

    move-object v9, v0

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/power/PowerGroup;->setWakefulnessLocked(IJIIILjava/lang/String;Ljava/lang/String;)Z
    :try_end_99
    .catchall {:try_start_33 .. :try_end_99} :catchall_9f

    .line 282
    nop

    .end local v14    # "millisSinceLastUserActivity":J
    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 283
    nop

    .line 284
    return v11

    .line 282
    :catchall_9f
    move-exception v0

    goto :goto_a3

    .end local v6    # "reason":I
    .restart local p4    # "reason":I
    :catchall_a1
    move-exception v0

    move v6, v1

    .end local p4    # "reason":I
    .restart local v6    # "reason":I
    :goto_a3
    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 283
    throw v0

    .line 262
    .end local v6    # "reason":I
    .restart local p4    # "reason":I
    :goto_a7
    return v2
.end method

.method dreamLocked(JIZ)Z
    .registers 19
    .param p1, "eventTime"    # J
    .param p3, "uid"    # I
    .param p4, "allowWake"    # Z

    .line 237
    move-object v10, p0

    iget-wide v0, v10, Lcom/android/server/power/PowerGroup;->mLastWakeTime:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_72

    const/4 v0, 0x1

    if-nez p4, :cond_11

    iget v1, v10, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    if-eq v1, v0, :cond_11

    move/from16 v13, p3

    goto :goto_74

    .line 241
    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dreamPowerGroup"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/power/PowerGroup;->getGroupId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/32 v11, 0x20000

    invoke-static {v11, v12, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 243
    :try_start_2c
    sget-object v1, Lcom/android/server/power/PowerGroup;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Napping power group (groupId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/power/PowerGroup;->getGroupId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_44
    .catchall {:try_start_2c .. :try_end_44} :catchall_6b

    move/from16 v13, p3

    :try_start_46
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    invoke-virtual {p0, v0}, Lcom/android/server/power/PowerGroup;->setSandmanSummonedLocked(Z)V

    .line 245
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    move-wide v3, p1

    move/from16 v5, p3

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/power/PowerGroup;->setWakefulnessLocked(IJIIILjava/lang/String;Ljava/lang/String;)Z
    :try_end_64
    .catchall {:try_start_46 .. :try_end_64} :catchall_69

    .line 248
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 249
    nop

    .line 250
    return v0

    .line 248
    :catchall_69
    move-exception v0

    goto :goto_6e

    :catchall_6b
    move-exception v0

    move/from16 v13, p3

    :goto_6e
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 249
    throw v0

    .line 237
    :cond_72
    move/from16 v13, p3

    .line 238
    :goto_74
    const/4 v0, 0x0

    return v0
.end method

.method getDesiredScreenPolicyLocked(ZZZZZ)I
    .registers 12
    .param p1, "quiescent"    # Z
    .param p2, "dozeAfterScreenOff"    # Z
    .param p3, "bootCompleted"    # Z
    .param p4, "screenBrightnessBoostInProgress"    # Z
    .param p5, "brightWhenDozing"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 416
    invoke-virtual {p0}, Lcom/android/server/power/PowerGroup;->getWakefulnessLocked()I

    move-result v0

    .line 417
    .local v0, "wakefulness":I
    invoke-virtual {p0}, Lcom/android/server/power/PowerGroup;->getWakeLockSummaryLocked()I

    move-result v1

    .line 418
    .local v1, "wakeLockSummary":I
    const/4 v2, 0x0

    if-eqz v0, :cond_11

    if-nez p1, :cond_11

    iget-boolean v3, p0, Lcom/android/server/power/PowerGroup;->mShutdownFlag:Z

    if-eqz v3, :cond_12

    :cond_11
    goto :goto_34

    .line 420
    :cond_12
    const/4 v3, 0x1

    const/4 v4, 0x3

    if-ne v0, v4, :cond_21

    .line 421
    and-int/lit8 v5, v1, 0x40

    if-eqz v5, :cond_1b

    .line 422
    return v3

    .line 424
    :cond_1b
    if-eqz p2, :cond_1e

    .line 425
    return v2

    .line 427
    :cond_1e
    if-eqz p5, :cond_21

    .line 428
    return v4

    .line 435
    :cond_21
    and-int/lit8 v2, v1, 0x2

    if-nez v2, :cond_33

    if-eqz p3, :cond_33

    .line 437
    invoke-virtual {p0}, Lcom/android/server/power/PowerGroup;->getUserActivitySummaryLocked()I

    move-result v2

    and-int/2addr v2, v3

    if-nez v2, :cond_30

    if-eqz p4, :cond_31

    :cond_30
    goto :goto_33

    .line 442
    :cond_31
    const/4 v2, 0x2

    return v2

    .line 439
    :cond_33
    :goto_33
    return v4

    .line 419
    :goto_34
    return v2
.end method

.method getGroupId()I
    .registers 2

    .line 128
    iget v0, p0, Lcom/android/server/power/PowerGroup;->mGroupId:I

    return v0
.end method

.method getLastPowerOnTimeLocked()J
    .registers 3

    .line 182
    iget-wide v0, p0, Lcom/android/server/power/PowerGroup;->mLastPowerOnTime:J

    return-wide v0
.end method

.method getLastSleepTimeLocked()J
    .registers 3

    .line 120
    iget-wide v0, p0, Lcom/android/server/power/PowerGroup;->mLastSleepTime:J

    return-wide v0
.end method

.method getLastUserActivityTimeLocked()J
    .registers 3

    .line 314
    iget-wide v0, p0, Lcom/android/server/power/PowerGroup;->mLastUserActivityTime:J

    return-wide v0
.end method

.method public getLastUserActivityTimeNoChangeLightsLocked()J
    .registers 3

    .line 324
    iget-wide v0, p0, Lcom/android/server/power/PowerGroup;->mLastUserActivityTimeNoChangeLights:J

    return-wide v0
.end method

.method getLastWakeTimeLocked()J
    .registers 3

    .line 116
    iget-wide v0, p0, Lcom/android/server/power/PowerGroup;->mLastWakeTime:J

    return-wide v0
.end method

.method getPolicyLocked()I
    .registers 2

    .line 446
    iget-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    return v0
.end method

.method public getUserActivitySummaryLocked()I
    .registers 2

    .line 334
    iget v0, p0, Lcom/android/server/power/PowerGroup;->mUserActivitySummary:I

    return v0
.end method

.method public getWakeLockSummaryLocked()I
    .registers 2

    .line 354
    iget v0, p0, Lcom/android/server/power/PowerGroup;->mWakeLockSummary:I

    return v0
.end method

.method getWakefulnessLocked()I
    .registers 2

    .line 124
    iget v0, p0, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    return v0
.end method

.method public hasWakeLockKeepingScreenOnLocked()Z
    .registers 3

    .line 368
    const/16 v0, 0x26

    .line 370
    .local v0, "screenOnWakeLockMask":I
    iget v1, p0, Lcom/android/server/power/PowerGroup;->mWakeLockSummary:I

    and-int/lit8 v1, v1, 0x26

    if-eqz v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method public isBrightOrDimLocked()Z
    .registers 2

    .line 346
    iget-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-virtual {v0}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->isBrightOrDim()Z

    move-result v0

    return v0
.end method

.method public isPolicyBrightLocked()Z
    .registers 3

    .line 338
    iget-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public isPolicyDimLocked()Z
    .registers 3

    .line 342
    iget-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method isPoweringOnLocked()Z
    .registers 2

    .line 190
    iget-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mPoweringOn:Z

    return v0
.end method

.method isReadyLocked()Z
    .registers 2

    .line 159
    iget-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mReady:Z

    return v0
.end method

.method isSandmanSummonedLocked()Z
    .registers 2

    .line 198
    iget-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mIsSandmanSummoned:Z

    return v0
.end method

.method needSuspendBlockerLocked(ZZ)Z
    .registers 6
    .param p1, "proximityPositive"    # Z
    .param p2, "suspendWhenScreenOffDueToProximityConfig"    # Z

    .line 391
    invoke-virtual {p0}, Lcom/android/server/power/PowerGroup;->isBrightOrDimLocked()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    .line 396
    iget-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-boolean v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->useProximitySensor:Z

    if-eqz v0, :cond_11

    if-eqz p1, :cond_11

    if-nez p2, :cond_12

    .line 398
    :cond_11
    return v1

    .line 402
    :cond_12
    iget-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    if-ne v0, v1, :cond_20

    iget-object v0, p0, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_20

    .line 407
    return v1

    .line 409
    :cond_20
    const/4 v0, 0x0

    return v0
.end method

.method setIsPoweringOnLocked(Z)V
    .registers 2
    .param p1, "isPoweringOnNew"    # Z

    .line 194
    iput-boolean p1, p0, Lcom/android/server/power/PowerGroup;->mPoweringOn:Z

    .line 195
    return-void
.end method

.method setLastPowerOnTimeLocked(J)V
    .registers 3
    .param p1, "time"    # J

    .line 186
    iput-wide p1, p0, Lcom/android/server/power/PowerGroup;->mLastPowerOnTime:J

    .line 187
    return-void
.end method

.method setLastUserActivityTimeLocked(JI)V
    .registers 4
    .param p1, "lastUserActivityTime"    # J
    .param p3, "event"    # I

    .line 319
    iput-wide p1, p0, Lcom/android/server/power/PowerGroup;->mLastUserActivityTime:J

    .line 320
    iput p3, p0, Lcom/android/server/power/PowerGroup;->mLastUserActivityEvent:I

    .line 321
    return-void
.end method

.method public setLastUserActivityTimeNoChangeLightsLocked(JI)V
    .registers 4
    .param p1, "time"    # J
    .param p3, "event"    # I

    .line 329
    iput-wide p1, p0, Lcom/android/server/power/PowerGroup;->mLastUserActivityTimeNoChangeLights:J

    .line 330
    iput p3, p0, Lcom/android/server/power/PowerGroup;->mLastUserActivityEvent:I

    .line 331
    return-void
.end method

.method setReadyLocked(Z)Z
    .registers 3
    .param p1, "isReady"    # Z

    .line 174
    iget-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mReady:Z

    if-eq v0, p1, :cond_8

    .line 175
    iput-boolean p1, p0, Lcom/android/server/power/PowerGroup;->mReady:Z

    .line 176
    const/4 v0, 0x1

    return v0

    .line 178
    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method setSandmanSummonedLocked(Z)V
    .registers 2
    .param p1, "isSandmanSummoned"    # Z

    .line 207
    iput-boolean p1, p0, Lcom/android/server/power/PowerGroup;->mIsSandmanSummoned:Z

    .line 208
    return-void
.end method

.method public setUserActivitySummaryLocked(I)V
    .registers 2
    .param p1, "summary"    # I

    .line 350
    iput p1, p0, Lcom/android/server/power/PowerGroup;->mUserActivitySummary:I

    .line 351
    return-void
.end method

.method public setWakeLockSummaryLocked(I)V
    .registers 2
    .param p1, "summary"    # I

    .line 374
    iput p1, p0, Lcom/android/server/power/PowerGroup;->mWakeLockSummary:I

    .line 375
    return-void
.end method

.method setWakefulnessLocked(IJIIILjava/lang/String;Ljava/lang/String;)Z
    .registers 24
    .param p1, "newWakefulness"    # I
    .param p2, "eventTime"    # J
    .param p4, "uid"    # I
    .param p5, "reason"    # I
    .param p6, "opUid"    # I
    .param p7, "opPackageName"    # Ljava/lang/String;
    .param p8, "details"    # Ljava/lang/String;

    .line 138
    move-object v0, p0

    move/from16 v1, p1

    move-wide/from16 v12, p2

    iget v2, v0, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    if-eq v2, v1, :cond_3d

    .line 139
    const/4 v14, 0x1

    if-ne v1, v14, :cond_15

    .line 140
    invoke-virtual {p0, v12, v13}, Lcom/android/server/power/PowerGroup;->setLastPowerOnTimeLocked(J)V

    .line 141
    invoke-virtual {p0, v14}, Lcom/android/server/power/PowerGroup;->setIsPoweringOnLocked(Z)V

    .line 142
    iput-wide v12, v0, Lcom/android/server/power/PowerGroup;->mLastWakeTime:J

    goto :goto_25

    .line 143
    :cond_15
    iget v2, v0, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    invoke-static {v2}, Landroid/os/PowerManagerInternal;->isInteractive(I)Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-static/range {p1 .. p1}, Landroid/os/PowerManagerInternal;->isInteractive(I)Z

    move-result v2

    if-nez v2, :cond_25

    .line 144
    iput-wide v12, v0, Lcom/android/server/power/PowerGroup;->mLastSleepTime:J

    .line 146
    :cond_25
    :goto_25
    iput v1, v0, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    .line 147
    iget-object v2, v0, Lcom/android/server/power/PowerGroup;->mWakefulnessListener:Lcom/android/server/power/PowerGroup$PowerGroupListener;

    iget v3, v0, Lcom/android/server/power/PowerGroup;->mGroupId:I

    iget v4, v0, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    move-wide/from16 v5, p2

    move/from16 v7, p5

    move/from16 v8, p4

    move/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    invoke-interface/range {v2 .. v11}, Lcom/android/server/power/PowerGroup$PowerGroupListener;->onWakefulnessChangedLocked(IIJIIILjava/lang/String;Ljava/lang/String;)V

    .line 149
    return v14

    .line 151
    :cond_3d
    const/4 v2, 0x0

    return v2
.end method

.method sleepLocked(JII)Z
    .registers 21
    .param p1, "eventTime"    # J
    .param p3, "uid"    # I
    .param p4, "reason"    # I

    .line 289
    move-object/from16 v10, p0

    const/16 v0, 0x8

    const/4 v11, 0x1

    move/from16 v12, p4

    if-ne v12, v0, :cond_c

    .line 290
    iput-boolean v11, v10, Lcom/android/server/power/PowerGroup;->mShutdownFlag:Z

    .line 291
    return v11

    .line 295
    :cond_c
    iget-wide v0, v10, Lcom/android/server/power/PowerGroup;->mLastWakeTime:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_79

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/power/PowerGroup;->getWakefulnessLocked()I

    move-result v0

    if-nez v0, :cond_1b

    move/from16 v15, p3

    goto :goto_7b

    .line 299
    :cond_1b
    const-string/jumbo v0, "sleepPowerGroup"

    const-wide/32 v13, 0x20000

    invoke-static {v13, v14, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 301
    :try_start_24
    sget-object v0, Lcom/android/server/power/PowerGroup;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sleeping power group (groupId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/power/PowerGroup;->getGroupId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3c
    .catchall {:try_start_24 .. :try_end_3c} :catchall_72

    move/from16 v15, p3

    :try_start_3e
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    invoke-static/range {p4 .. p4}, Landroid/os/PowerManager;->sleepReasonToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 301
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    invoke-virtual {v10, v11}, Lcom/android/server/power/PowerGroup;->setSandmanSummonedLocked(Z)V

    .line 305
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v3, p1

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/power/PowerGroup;->setWakefulnessLocked(IJIIILjava/lang/String;Ljava/lang/String;)Z
    :try_end_6b
    .catchall {:try_start_3e .. :try_end_6b} :catchall_70

    .line 308
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 309
    nop

    .line 310
    return v11

    .line 308
    :catchall_70
    move-exception v0

    goto :goto_75

    :catchall_72
    move-exception v0

    move/from16 v15, p3

    :goto_75
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 309
    throw v0

    .line 295
    :cond_79
    move/from16 v15, p3

    .line 296
    :goto_7b
    const/4 v0, 0x0

    return v0
.end method

.method public supportsSandmanLocked()Z
    .registers 2

    .line 382
    iget-boolean v0, p0, Lcom/android/server/power/PowerGroup;->mSupportsSandman:Z

    return v0
.end method

.method updateLocked(FZZIIFZLandroid/os/PowerSaveState;ZZZZZZ)Z
    .registers 28
    .param p1, "screenBrightnessOverride"    # F
    .param p2, "useProximitySensor"    # Z
    .param p3, "boostScreenBrightness"    # Z
    .param p4, "dozeScreenState"    # I
    .param p5, "dozeScreenStateReason"    # I
    .param p6, "dozeScreenBrightness"    # F
    .param p7, "overrideDrawWakeLock"    # Z
    .param p8, "powerSaverState"    # Landroid/os/PowerSaveState;
    .param p9, "quiescent"    # Z
    .param p10, "dozeAfterScreenOff"    # Z
    .param p11, "bootCompleted"    # Z
    .param p12, "screenBrightnessBoostInProgress"    # Z
    .param p13, "waitForNegativeProximity"    # Z
    .param p14, "brightWhenDozing"    # Z

    .line 457
    move-object v6, p0

    move-object/from16 v7, p8

    iget-object v8, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move-object v0, p0

    move/from16 v1, p9

    move/from16 v2, p10

    move/from16 v3, p11

    move/from16 v4, p12

    move/from16 v5, p14

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/power/PowerGroup;->getDesiredScreenPolicyLocked(ZZZZZ)I

    move-result v0

    iput v0, v8, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    .line 459
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move v1, p1

    iput v1, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->screenBrightnessOverride:F

    .line 460
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move v2, p2

    iput-boolean v2, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->useProximitySensor:Z

    .line 461
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move/from16 v3, p3

    iput-boolean v3, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->boostScreenBrightness:Z

    .line 463
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    const/4 v4, 0x1

    if-ne v0, v4, :cond_6a

    .line 464
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move/from16 v5, p4

    iput v5, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    .line 465
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move/from16 v8, p5

    iput v8, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenStateReason:I

    .line 466
    invoke-virtual {p0}, Lcom/android/server/power/PowerGroup;->getWakeLockSummaryLocked()I

    move-result v0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_63

    if-nez p7, :cond_63

    .line 467
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    const/4 v4, 0x4

    const/4 v9, 0x2

    if-ne v0, v4, :cond_54

    .line 468
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    const/4 v4, 0x3

    iput v4, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    .line 469
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iput v9, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenStateReason:I

    .line 472
    :cond_54
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    const/4 v4, 0x6

    if-ne v0, v4, :cond_63

    .line 473
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iput v9, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    .line 474
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iput v9, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenStateReason:I

    .line 478
    :cond_63
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move/from16 v9, p6

    iput v9, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenBrightness:F

    goto :goto_7f

    .line 480
    :cond_6a
    move/from16 v5, p4

    move/from16 v8, p5

    move/from16 v9, p6

    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    const/4 v10, 0x0

    iput v10, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    .line 481
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    const/high16 v10, 0x7fc00000    # Float.NaN

    iput v10, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenBrightness:F

    .line 482
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iput v4, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenStateReason:I

    .line 485
    :goto_7f
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-boolean v4, v7, Landroid/os/PowerSaveState;->batterySaverEnabled:Z

    iput-boolean v4, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->lowPowerMode:Z

    .line 486
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v4, v7, Landroid/os/PowerSaveState;->brightnessFactor:F

    iput v4, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->screenLowPowerBrightnessFactor:F

    .line 487
    iget-object v0, v6, Lcom/android/server/power/PowerGroup;->mDisplayManagerInternal:Landroid/hardware/display/DisplayManagerInternal;

    iget v4, v6, Lcom/android/server/power/PowerGroup;->mGroupId:I

    iget-object v10, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    move/from16 v11, p13

    invoke-virtual {v0, v4, v10, v11}, Landroid/hardware/display/DisplayManagerInternal;->requestPowerState(ILandroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;Z)Z

    move-result v0

    .line 489
    .local v0, "ready":Z
    iget-object v4, v6, Lcom/android/server/power/PowerGroup;->mNotifier:Lcom/android/server/power/Notifier;

    iget v10, v6, Lcom/android/server/power/PowerGroup;->mGroupId:I

    iget-object v12, v6, Lcom/android/server/power/PowerGroup;->mDisplayPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v12, v12, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    invoke-virtual {v4, v10, v12}, Lcom/android/server/power/Notifier;->onScreenPolicyUpdate(II)V

    .line 490
    return v0
.end method

.method wakeUpLocked(JILjava/lang/String;ILjava/lang/String;ILcom/android/internal/util/LatencyTracker;)V
    .registers 25
    .param p1, "eventTime"    # J
    .param p3, "reason"    # I
    .param p4, "details"    # Ljava/lang/String;
    .param p5, "uid"    # I
    .param p6, "opPackageName"    # Ljava/lang/String;
    .param p7, "opUid"    # I
    .param p8, "latencyTracker"    # Lcom/android/internal/util/LatencyTracker;

    .line 212
    move-object/from16 v10, p0

    iget-wide v0, v10, Lcom/android/server/power/PowerGroup;->mLastSleepTime:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_b8

    iget v0, v10, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    move-object/from16 v14, p4

    move/from16 v13, p5

    move-object/from16 v15, p8

    goto/16 :goto_be

    .line 216
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "wakePowerGroup"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v10, Lcom/android/server/power/PowerGroup;->mGroupId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/32 v11, 0x20000

    invoke-static {v11, v12, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 218
    :try_start_2f
    sget-object v0, Lcom/android/server/power/PowerGroup;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Waking up power group from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v10, Lcom/android/server/power/PowerGroup;->mWakefulness:I

    .line 219
    invoke-static {v2}, Landroid/os/PowerManagerInternal;->wakefulnessToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (groupId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v10, Lcom/android/server/power/PowerGroup;->mGroupId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_53
    .catchall {:try_start_2f .. :try_end_53} :catchall_ae

    move/from16 v13, p5

    :try_start_55
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-static/range {p3 .. p3}, Landroid/os/PowerManager;->wakeReasonToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", details="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_69
    .catchall {:try_start_55 .. :try_end_69} :catchall_aa

    move-object/from16 v14, p4

    :try_start_6b
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 218
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    const-string v0, "Screen turning on"

    iget v1, v10, Lcom/android/server/power/PowerGroup;->mGroupId:I

    invoke-static {v11, v12, v0, v1}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 227
    iget v0, v10, Lcom/android/server/power/PowerGroup;->mGroupId:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0
    :try_end_87
    .catchall {:try_start_6b .. :try_end_87} :catchall_a6

    const/4 v1, 0x5

    move-object/from16 v15, p8

    :try_start_8a
    invoke-virtual {v15, v1, v0}, Lcom/android/internal/util/LatencyTracker;->onActionStart(ILjava/lang/String;)V

    .line 229
    const/4 v2, 0x1

    move-object/from16 v1, p0

    move-wide/from16 v3, p1

    move/from16 v5, p5

    move/from16 v6, p3

    move/from16 v7, p7

    move-object/from16 v8, p6

    move-object/from16 v9, p4

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/power/PowerGroup;->setWakefulnessLocked(IJIIILjava/lang/String;Ljava/lang/String;)Z
    :try_end_9f
    .catchall {:try_start_8a .. :try_end_9f} :catchall_a4

    .line 232
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 233
    nop

    .line 234
    return-void

    .line 232
    :catchall_a4
    move-exception v0

    goto :goto_b4

    :catchall_a6
    move-exception v0

    :goto_a7
    move-object/from16 v15, p8

    goto :goto_b4

    :catchall_aa
    move-exception v0

    move-object/from16 v14, p4

    goto :goto_a7

    :catchall_ae
    move-exception v0

    move-object/from16 v14, p4

    move/from16 v13, p5

    goto :goto_a7

    :goto_b4
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 233
    throw v0

    .line 212
    :cond_b8
    move-object/from16 v14, p4

    move/from16 v13, p5

    move-object/from16 v15, p8

    .line 213
    :goto_be
    return-void
.end method
