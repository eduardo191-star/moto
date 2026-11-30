.class final Lcom/android/server/vibrator/CompleteEffectVibratorStep;
.super Lcom/android/server/vibrator/AbstractVibratorStep;
.source "CompleteEffectVibratorStep.java"


# instance fields
.field private final mCancelled:Z


# direct methods
.method constructor <init>(Lcom/android/server/vibrator/VibrationStepConductor;JZLcom/android/server/vibrator/VibratorController;J)V
    .registers 17
    .param p1, "conductor"    # Lcom/android/server/vibrator/VibrationStepConductor;
    .param p2, "startTime"    # J
    .param p4, "cancelled"    # Z
    .param p5, "controller"    # Lcom/android/server/vibrator/VibratorController;
    .param p6, "pendingVibratorOffDeadline"    # J

    .line 38
    const/4 v5, 0x0

    const/4 v6, -0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p5

    move-wide v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/android/server/vibrator/AbstractVibratorStep;-><init>(Lcom/android/server/vibrator/VibrationStepConductor;JLcom/android/server/vibrator/VibratorController;Landroid/os/VibrationEffect$Composed;IJ)V

    .line 40
    move v1, p4

    iput-boolean v1, v0, Lcom/android/server/vibrator/CompleteEffectVibratorStep;->mCancelled:Z

    .line 41
    return-void
.end method


# virtual methods
.method public cancel()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/vibrator/Step;",
            ">;"
        }
    .end annotation

    .line 52
    iget-boolean v0, p0, Lcom/android/server/vibrator/CompleteEffectVibratorStep;->mCancelled:Z

    if-eqz v0, :cond_1c

    .line 54
    new-instance v0, Lcom/android/server/vibrator/TurnOffVibratorStep;

    iget-object v2, p0, Lcom/android/server/vibrator/Step;->conductor:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/server/vibrator/AbstractVibratorStep;->controller:Lcom/android/server/vibrator/VibratorController;

    const/4 v6, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/vibrator/TurnOffVibratorStep;-><init>(Lcom/android/server/vibrator/VibrationStepConductor;JLcom/android/server/vibrator/VibratorController;Z)V

    filled-new-array {v0}, [Lcom/android/server/vibrator/Step;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 57
    :cond_1c
    invoke-super {p0}, Lcom/android/server/vibrator/AbstractVibratorStep;->cancel()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isCleanUp()Z
    .registers 2

    .line 47
    iget-boolean v0, p0, Lcom/android/server/vibrator/CompleteEffectVibratorStep;->mCancelled:Z

    return v0
.end method

.method public play()Ljava/util/List;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/vibrator/Step;",
            ">;"
        }
    .end annotation

    .line 62
    move-object/from16 v1, p0

    const-string v0, "CompleteEffectVibratorStep"

    const-wide/32 v2, 0x800000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 69
    :try_start_a
    iget-boolean v0, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->mVibratorCompleteCallbackReceived:Z

    if-eqz v0, :cond_1a

    .line 72
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/vibrator/AbstractVibratorStep;->stopVibrating()V

    .line 73
    sget-object v0, Lcom/android/server/vibrator/VibrationStepConductor;->EMPTY_STEP_LIST:Ljava/util/List;
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_17

    .line 119
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 73
    return-object v0

    .line 119
    :catchall_17
    move-exception v0

    goto/16 :goto_b4

    .line 76
    :cond_1a
    :try_start_1a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 77
    .local v4, "now":J
    iget-object v0, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->controller:Lcom/android/server/vibrator/VibratorController;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibratorController;->getCurrentAmplitude()F

    move-result v0

    .line 78
    .local v0, "currentAmplitude":F
    iget-wide v6, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->mPendingVibratorOffDeadline:J

    sub-long/2addr v6, v4

    const-wide/16 v8, 0x3e8

    sub-long/2addr v6, v8

    .line 81
    .local v6, "remainingOnDuration":J
    iget-object v8, v1, Lcom/android/server/vibrator/Step;->conductor:Lcom/android/server/vibrator/VibrationStepConductor;

    iget-object v8, v8, Lcom/android/server/vibrator/VibrationStepConductor;->vibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    .line 83
    invoke-virtual {v8}, Lcom/android/server/vibrator/VibrationSettings;->getRampDownDuration()I

    move-result v8

    int-to-long v8, v8

    .line 82
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 84
    .local v8, "rampDownDuration":J
    iget-object v10, v1, Lcom/android/server/vibrator/Step;->conductor:Lcom/android/server/vibrator/VibrationStepConductor;

    iget-object v10, v10, Lcom/android/server/vibrator/VibrationStepConductor;->vibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    invoke-virtual {v10}, Lcom/android/server/vibrator/VibrationSettings;->getRampStepDuration()I

    move-result v10

    int-to-long v10, v10

    .line 85
    .local v10, "stepDownDuration":J
    const v12, 0x3a83126f    # 0.001f

    cmpg-float v12, v0, v12

    if-ltz v12, :cond_4b

    cmp-long v12, v8, v10

    if-gtz v12, :cond_4c

    :cond_4b
    goto :goto_83

    .line 112
    :cond_4c
    iget-boolean v12, v1, Lcom/android/server/vibrator/CompleteEffectVibratorStep;->mCancelled:Z

    if-eqz v12, :cond_55

    add-long v12, v4, v8

    :goto_52
    move-wide/from16 v21, v12

    goto :goto_58

    :cond_55
    iget-wide v12, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->mPendingVibratorOffDeadline:J

    goto :goto_52

    .line 113
    .local v21, "rampOffVibratorOffDeadline":J
    :goto_58
    div-long v12, v8, v10

    long-to-float v12, v12

    div-float v12, v0, v12

    .line 114
    .local v12, "amplitudeDelta":F
    sub-float v13, v0, v12

    .line 115
    .local v13, "amplitudeTarget":F
    new-instance v23, Lcom/android/server/vibrator/RampOffVibratorStep;

    iget-object v15, v1, Lcom/android/server/vibrator/Step;->conductor:Lcom/android/server/vibrator/VibrationStepConductor;

    iget-wide v2, v1, Lcom/android/server/vibrator/Step;->startTime:J

    iget-object v14, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->controller:Lcom/android/server/vibrator/VibratorController;

    move-object/from16 v20, v14

    move-object/from16 v14, v23

    move-wide/from16 v16, v2

    move/from16 v18, v13

    move/from16 v19, v12

    invoke-direct/range {v14 .. v22}, Lcom/android/server/vibrator/RampOffVibratorStep;-><init>(Lcom/android/server/vibrator/VibrationStepConductor;JFFLcom/android/server/vibrator/VibratorController;J)V

    filled-new-array/range {v23 .. v23}, [Lcom/android/server/vibrator/Step;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_7c
    .catchall {:try_start_1a .. :try_end_7c} :catchall_17

    .line 119
    const-wide/32 v14, 0x800000

    invoke-static {v14, v15}, Landroid/os/Trace;->traceEnd(J)V

    .line 115
    return-object v2

    .line 88
    .end local v12    # "amplitudeDelta":F
    .end local v13    # "amplitudeTarget":F
    .end local v21    # "rampOffVibratorOffDeadline":J
    :goto_83
    :try_start_83
    iget-boolean v2, v1, Lcom/android/server/vibrator/CompleteEffectVibratorStep;->mCancelled:Z

    if-eqz v2, :cond_93

    .line 90
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/vibrator/AbstractVibratorStep;->stopVibrating()V

    .line 91
    sget-object v2, Lcom/android/server/vibrator/VibrationStepConductor;->EMPTY_STEP_LIST:Ljava/util/List;
    :try_end_8c
    .catchall {:try_start_83 .. :try_end_8c} :catchall_17

    .line 119
    const-wide/32 v12, 0x800000

    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 91
    return-object v2

    .line 95
    :cond_93
    :try_start_93
    new-instance v2, Lcom/android/server/vibrator/TurnOffVibratorStep;

    iget-object v15, v1, Lcom/android/server/vibrator/Step;->conductor:Lcom/android/server/vibrator/VibrationStepConductor;

    iget-wide v12, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->mPendingVibratorOffDeadline:J

    iget-object v3, v1, Lcom/android/server/vibrator/AbstractVibratorStep;->controller:Lcom/android/server/vibrator/VibratorController;

    const/16 v19, 0x0

    move-object v14, v2

    move-wide/from16 v16, v12

    move-object/from16 v18, v3

    invoke-direct/range {v14 .. v19}, Lcom/android/server/vibrator/TurnOffVibratorStep;-><init>(Lcom/android/server/vibrator/VibrationStepConductor;JLcom/android/server/vibrator/VibratorController;Z)V

    filled-new-array {v2}, [Lcom/android/server/vibrator/Step;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_ad
    .catchall {:try_start_93 .. :try_end_ad} :catchall_17

    .line 119
    const-wide/32 v12, 0x800000

    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 95
    return-object v2

    .line 119
    .end local v0    # "currentAmplitude":F
    .end local v4    # "now":J
    .end local v6    # "remainingOnDuration":J
    .end local v8    # "rampDownDuration":J
    .end local v10    # "stepDownDuration":J
    :goto_b4
    const-wide/32 v2, 0x800000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 120
    throw v0
.end method
