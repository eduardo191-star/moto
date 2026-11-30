.class final Lcom/android/server/vibrator/PerformPrebakedVibratorStep;
.super Lcom/android/server/vibrator/AbstractVibratorStep;
.source "PerformPrebakedVibratorStep.java"


# direct methods
.method constructor <init>(Lcom/android/server/vibrator/VibrationStepConductor;JLcom/android/server/vibrator/VibratorController;Landroid/os/VibrationEffect$Composed;IJ)V
    .registers 22
    .param p1, "conductor"    # Lcom/android/server/vibrator/VibrationStepConductor;
    .param p2, "startTime"    # J
    .param p4, "controller"    # Lcom/android/server/vibrator/VibratorController;
    .param p5, "effect"    # Landroid/os/VibrationEffect$Composed;
    .param p6, "index"    # I
    .param p7, "pendingVibratorOffDeadline"    # J

    .line 41
    move-wide v0, p2

    move-wide/from16 v11, p7

    invoke-static {v0, v1, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    move-object v2, p0

    move-object v3, p1

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move-wide/from16 v9, p7

    invoke-direct/range {v2 .. v10}, Lcom/android/server/vibrator/AbstractVibratorStep;-><init>(Lcom/android/server/vibrator/VibrationStepConductor;JLcom/android/server/vibrator/VibratorController;Landroid/os/VibrationEffect$Composed;IJ)V

    .line 43
    return-void
.end method

.method private replaceCurrentSegment(Landroid/os/VibrationEffect$Composed;)Landroid/os/VibrationEffect$Composed;
    .registers 6
    .param p1, "fallback"    # Landroid/os/VibrationEffect$Composed;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/server/vibrator/AbstractVibratorStep;->effect:Landroid/os/VibrationEffect$Composed;

    invoke-virtual {v1}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 99
    .local v0, "newSegments":Ljava/util/List;, "Ljava/util/List<Landroid/os/vibrator/VibrationEffectSegment;>;"
    iget-object v1, p0, Lcom/android/server/vibrator/AbstractVibratorStep;->effect:Landroid/os/VibrationEffect$Composed;

    invoke-virtual {v1}, Landroid/os/VibrationEffect$Composed;->getRepeatIndex()I

    move-result v1

    .line 100
    .local v1, "newRepeatIndex":I
    iget v2, p0, Lcom/android/server/vibrator/AbstractVibratorStep;->segmentIndex:I

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 101
    iget v2, p0, Lcom/android/server/vibrator/AbstractVibratorStep;->segmentIndex:I

    invoke-virtual {p1}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 102
    iget v2, p0, Lcom/android/server/vibrator/AbstractVibratorStep;->segmentIndex:I

    iget-object v3, p0, Lcom/android/server/vibrator/AbstractVibratorStep;->effect:Landroid/os/VibrationEffect$Composed;

    invoke-virtual {v3}, Landroid/os/VibrationEffect$Composed;->getRepeatIndex()I

    move-result v3

    if-ge v2, v3, :cond_34

    .line 103
    invoke-virtual {p1}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    add-int/2addr v1, v2

    .line 105
    :cond_34
    new-instance v2, Landroid/os/VibrationEffect$Composed;

    invoke-direct {v2, v0, v1}, Landroid/os/VibrationEffect$Composed;-><init>(Ljava/util/List;I)V

    return-object v2
.end method


# virtual methods
.method public play()Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/vibrator/Step;",
            ">;"
        }
    .end annotation

    .line 47
    move-object/from16 v1, p0

    const-string v0, "PerformPrebakedVibratorStep"

    const-wide/32 v2, 0x800000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 49
    :try_start_a
    iget-object v0, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->effect:Landroid/os/VibrationEffect$Composed;

    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v0

    iget v4, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->segmentIndex:I

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/vibrator/VibrationEffectSegment;

    .line 50
    .local v0, "segment":Landroid/os/vibrator/VibrationEffectSegment;
    instance-of v4, v0, Landroid/os/vibrator/PrebakedSegment;

    const/4 v5, 0x1

    if-nez v4, :cond_3d

    .line 51
    const-string v4, "VibrationThread"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Ignoring wrong segment for a PerformPrebakedVibratorStep: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    invoke-virtual {v1, v5}, Lcom/android/server/vibrator/AbstractVibratorStep;->nextSteps(I)Ljava/util/List;

    move-result-object v4
    :try_end_37
    .catchall {:try_start_a .. :try_end_37} :catchall_3b

    .line 88
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 54
    return-object v4

    .line 88
    .end local v0    # "segment":Landroid/os/vibrator/VibrationEffectSegment;
    :catchall_3b
    move-exception v0

    goto :goto_a9

    .line 57
    .restart local v0    # "segment":Landroid/os/vibrator/VibrationEffectSegment;
    :cond_3d
    :try_start_3d
    move-object v4, v0

    check-cast v4, Landroid/os/vibrator/PrebakedSegment;

    .line 64
    .local v4, "prebaked":Landroid/os/vibrator/PrebakedSegment;
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/vibrator/Step;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v6

    invoke-virtual {v4}, Landroid/os/vibrator/PrebakedSegment;->getEffectId()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/android/server/vibrator/HalVibration;->getFallback(I)Landroid/os/VibrationEffect;

    move-result-object v6

    .line 65
    .local v6, "fallback":Landroid/os/VibrationEffect;
    iget-object v7, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->controller:Lcom/android/server/vibrator/VibratorController;

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/vibrator/Step;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v8

    iget-wide v8, v8, Lcom/android/server/vibrator/Vibration;->id:J

    invoke-virtual {v7, v4, v8, v9}, Lcom/android/server/vibrator/VibratorController;->on(Landroid/os/vibrator/PrebakedSegment;J)J

    move-result-wide v7

    .line 66
    .local v7, "vibratorOnResult":J
    invoke-virtual {v1, v7, v8}, Lcom/android/server/vibrator/AbstractVibratorStep;->handleVibratorOnResult(J)J

    .line 67
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/vibrator/Step;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v9

    iget-object v9, v9, Lcom/android/server/vibrator/Vibration;->stats:Lcom/android/server/vibrator/VibrationStats;

    invoke-virtual {v9, v7, v8, v4}, Lcom/android/server/vibrator/VibrationStats;->reportPerformEffect(JLandroid/os/vibrator/PrebakedSegment;)V

    .line 69
    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-nez v9, :cond_9e

    invoke-virtual {v4}, Landroid/os/vibrator/PrebakedSegment;->shouldFallback()Z

    move-result v9

    if-eqz v9, :cond_9e

    instance-of v9, v6, Landroid/os/VibrationEffect$Composed;

    if-eqz v9, :cond_9e

    .line 75
    iget-object v10, v1, Lcom/android/server/vibrator/Step;->conductor:Lcom/android/server/vibrator/VibrationStepConductor;

    iget-wide v11, v1, Lcom/android/server/vibrator/Step;->startTime:J

    iget-object v13, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->controller:Lcom/android/server/vibrator/VibratorController;

    move-object v5, v6

    check-cast v5, Landroid/os/VibrationEffect$Composed;

    .line 76
    invoke-direct {v1, v5}, Lcom/android/server/vibrator/PerformPrebakedVibratorStep;->replaceCurrentSegment(Landroid/os/VibrationEffect$Composed;)Landroid/os/VibrationEffect$Composed;

    move-result-object v14

    iget v15, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->segmentIndex:I

    iget-wide v2, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->mPendingVibratorOffDeadline:J

    .line 75
    move-wide/from16 v16, v2

    invoke-virtual/range {v10 .. v17}, Lcom/android/server/vibrator/VibrationStepConductor;->nextVibrateStep(JLcom/android/server/vibrator/VibratorController;Landroid/os/VibrationEffect$Composed;IJ)Lcom/android/server/vibrator/AbstractVibratorStep;

    move-result-object v2

    .line 78
    .local v2, "fallbackStep":Lcom/android/server/vibrator/AbstractVibratorStep;
    invoke-virtual {v2}, Lcom/android/server/vibrator/Step;->play()Ljava/util/List;

    move-result-object v3

    .line 81
    .local v3, "fallbackResult":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/vibrator/Step;>;"
    invoke-virtual {v2}, Lcom/android/server/vibrator/AbstractVibratorStep;->getVibratorOnDuration()J

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/android/server/vibrator/AbstractVibratorStep;->handleVibratorOnResult(J)J
    :try_end_96
    .catchall {:try_start_3d .. :try_end_96} :catchall_3b

    .line 82
    nop

    .line 88
    const-wide/32 v9, 0x800000

    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 82
    return-object v3

    .line 86
    .end local v2    # "fallbackStep":Lcom/android/server/vibrator/AbstractVibratorStep;
    .end local v3    # "fallbackResult":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/vibrator/Step;>;"
    :cond_9e
    :try_start_9e
    invoke-virtual {v1, v5}, Lcom/android/server/vibrator/AbstractVibratorStep;->nextSteps(I)Ljava/util/List;

    move-result-object v2
    :try_end_a2
    .catchall {:try_start_9e .. :try_end_a2} :catchall_3b

    .line 88
    const-wide/32 v9, 0x800000

    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 86
    return-object v2

    .line 88
    .end local v0    # "segment":Landroid/os/vibrator/VibrationEffectSegment;
    .end local v4    # "prebaked":Landroid/os/vibrator/PrebakedSegment;
    .end local v6    # "fallback":Landroid/os/VibrationEffect;
    .end local v7    # "vibratorOnResult":J
    :goto_a9
    const-wide/32 v2, 0x800000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 89
    throw v0
.end method
