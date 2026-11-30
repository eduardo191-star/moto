.class public final Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;
.super Ljava/lang/Object;
.source "ZenModeHelper.java"

# interfaces
.implements Landroid/media/AudioManagerInternal$RingerModeDelegate;


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/notification/ZenModeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x14
    name = "RingerModeDelegate"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/notification/ZenModeHelper;


# direct methods
.method protected constructor <init>(Lcom/android/server/notification/ZenModeHelper;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/notification/ZenModeHelper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2442
    iput-object p1, p0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private areAllPriorityOnlyRingerSoundsMuted()Z
    .registers 3

    .line 2499
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    invoke-static {v0}, Lcom/android/server/notification/ZenModeHelper;->-$$Nest$fgetmConfigLock(Lcom/android/server/notification/ZenModeHelper;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 2500
    :try_start_7
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget-object v1, v1, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-static {v1}, Landroid/service/notification/ZenModeConfig;->areAllPriorityOnlyRingerSoundsMuted(Landroid/service/notification/ZenModeConfig;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 2501
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_11

    throw v1
.end method


# virtual methods
.method public canVolumeDownEnterSilent()Z
    .registers 2

    .line 2543
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v0, v0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public getRingerModeAffectedStreams(I)I
    .registers 4
    .param p1, "streams"    # I

    .line 2550
    or-int/lit8 p1, p1, 0x26

    .line 2554
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v0, v0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    .line 2557
    or-int/lit16 p1, p1, 0x818

    goto :goto_e

    .line 2561
    :cond_c
    and-int/lit16 p1, p1, -0x819

    .line 2566
    :goto_e
    return p1
.end method

.method public onSetRingerModeExternal(IILjava/lang/String;ILandroid/media/VolumePolicy;)I
    .registers 23
    .param p1, "ringerModeOld"    # I
    .param p2, "ringerModeNew"    # I
    .param p3, "caller"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "ringerModeInternal"    # I
    .param p5, "policy"    # Landroid/media/VolumePolicy;

    .line 2507
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p2

    .line 2508
    .local v4, "ringerModeInternalOut":I
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v1, v2, :cond_10

    move v7, v6

    goto :goto_11

    :cond_10
    move v7, v5

    .line 2509
    .local v7, "isChange":Z
    :goto_11
    if-ne v3, v6, :cond_15

    move v8, v6

    goto :goto_16

    :cond_15
    move v8, v5

    .line 2511
    .local v8, "isVibrate":Z
    :goto_16
    const/4 v9, -0x1

    .line 2512
    .local v9, "newZen":I
    packed-switch v2, :pswitch_data_54

    goto :goto_24

    .line 2526
    :pswitch_1b
    iget-object v5, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v5, v5, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-eqz v5, :cond_24

    .line 2527
    const/4 v9, 0x0

    move v5, v9

    goto :goto_3a

    .line 2531
    :cond_24
    :goto_24
    move v5, v9

    goto :goto_3a

    .line 2514
    :pswitch_26
    if-eqz v7, :cond_37

    .line 2515
    iget-object v10, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v10, v10, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-nez v10, :cond_2f

    .line 2516
    const/4 v9, 0x1

    .line 2518
    :cond_2f
    if-eqz v8, :cond_33

    move v5, v6

    goto :goto_34

    .line 2519
    :cond_33
    nop

    :goto_34
    move v4, v5

    move v5, v9

    goto :goto_3a

    .line 2521
    :cond_37
    move/from16 v4, p4

    .line 2523
    move v5, v9

    .line 2531
    .end local v9    # "newZen":I
    .local v5, "newZen":I
    :goto_3a
    const/4 v6, -0x1

    if-eq v5, v6, :cond_4d

    .line 2532
    iget-object v9, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    const/4 v15, 0x0

    const/16 v16, 0x3e8

    const/4 v11, 0x0

    const/4 v12, 0x5

    const-string/jumbo v13, "ringerModeExternal"

    move v10, v5

    move-object/from16 v14, p3

    invoke-static/range {v9 .. v16}, Lcom/android/server/notification/ZenModeHelper;->-$$Nest$msetManualZenMode(Lcom/android/server/notification/ZenModeHelper;ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;ZI)V

    .line 2536
    :cond_4d
    move-object/from16 v6, p3

    invoke-static {v1, v2, v6, v3, v4}, Lcom/android/server/notification/ZenLog;->traceSetRingerModeExternal(IILjava/lang/String;II)V

    .line 2538
    return v4

    nop

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_26
        :pswitch_1b
        :pswitch_1b
    .end packed-switch
.end method

.method public onSetRingerModeInternal(IILjava/lang/String;ILandroid/media/VolumePolicy;)I
    .registers 23
    .param p1, "ringerModeOld"    # I
    .param p2, "ringerModeNew"    # I
    .param p3, "caller"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "ringerModeExternal"    # I
    .param p5, "policy"    # Landroid/media/VolumePolicy;

    .line 2451
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    const/4 v4, 0x1

    if-eq v1, v2, :cond_d

    move v5, v4

    goto :goto_e

    :cond_d
    const/4 v5, 0x0

    .line 2453
    .local v5, "isChange":Z
    :goto_e
    move/from16 v6, p2

    .line 2455
    .local v6, "ringerModeExternalOut":I
    iget-object v7, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v7, v7, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    nop

    if-eqz v7, :cond_23

    iget-object v7, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v7, v7, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-ne v7, v4, :cond_2c

    .line 2457
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->areAllPriorityOnlyRingerSoundsMuted()Z

    move-result v7

    if-nez v7, :cond_2c

    .line 2460
    :cond_23
    iget-object v7, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/android/server/notification/ZenModeHelper;->-$$Nest$msetPreviousRingerModeSetting(Lcom/android/server/notification/ZenModeHelper;Ljava/lang/Integer;)V

    .line 2462
    :cond_2c
    const/4 v7, -0x1

    .line 2463
    .local v7, "newZen":I
    packed-switch v2, :pswitch_data_a8

    move-object/from16 v4, p5

    goto :goto_80

    .line 2474
    :pswitch_33
    if-eqz v5, :cond_56

    if-nez v1, :cond_56

    iget-object v8, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v8, v8, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    const/4 v9, 0x2

    if-eq v8, v9, :cond_51

    iget-object v8, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v8, v8, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    const/4 v9, 0x3

    if-eq v8, v9, :cond_51

    iget-object v8, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v8, v8, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-ne v8, v4, :cond_56

    .line 2478
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->areAllPriorityOnlyRingerSoundsMuted()Z

    move-result v4

    if-eqz v4, :cond_56

    .line 2479
    :cond_51
    const/4 v7, 0x0

    move-object/from16 v4, p5

    move v15, v7

    goto :goto_81

    .line 2480
    :cond_56
    iget-object v4, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v4, v4, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-eqz v4, :cond_61

    .line 2481
    const/4 v6, 0x0

    move-object/from16 v4, p5

    move v15, v7

    goto :goto_81

    .line 2480
    :cond_61
    move-object/from16 v4, p5

    goto :goto_80

    .line 2465
    :pswitch_64
    if-eqz v5, :cond_7e

    move-object/from16 v4, p5

    iget-boolean v8, v4, Landroid/media/VolumePolicy;->doNotDisturbWhenSilent:Z

    if-eqz v8, :cond_80

    .line 2466
    iget-object v8, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    iget v8, v8, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-nez v8, :cond_73

    .line 2467
    const/4 v7, 0x1

    .line 2469
    :cond_73
    iget-object v8, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/android/server/notification/ZenModeHelper;->-$$Nest$msetPreviousRingerModeSetting(Lcom/android/server/notification/ZenModeHelper;Ljava/lang/Integer;)V

    move v15, v7

    goto :goto_81

    .line 2465
    :cond_7e
    move-object/from16 v4, p5

    .line 2486
    :cond_80
    :goto_80
    move v15, v7

    .end local v7    # "newZen":I
    .local v15, "newZen":I
    :goto_81
    const/4 v14, -0x1

    if-eq v15, v14, :cond_97

    .line 2487
    iget-object v7, v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;->this$0:Lcom/android/server/notification/ZenModeHelper;

    const/4 v13, 0x0

    const/16 v16, 0x3e8

    const/4 v9, 0x0

    const/4 v10, 0x5

    const-string/jumbo v11, "ringerModeInternal"

    const/4 v12, 0x0

    move v8, v15

    move v0, v14

    move/from16 v14, v16

    invoke-static/range {v7 .. v14}, Lcom/android/server/notification/ZenModeHelper;->-$$Nest$msetManualZenMode(Lcom/android/server/notification/ZenModeHelper;ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;ZI)V

    goto :goto_98

    .line 2486
    :cond_97
    move v0, v14

    .line 2491
    :goto_98
    if-nez v5, :cond_9e

    if-ne v15, v0, :cond_9e

    if-eq v3, v6, :cond_9f

    :cond_9e
    goto :goto_a2

    :cond_9f
    move-object/from16 v0, p3

    goto :goto_a7

    .line 2492
    :goto_a2
    move-object/from16 v0, p3

    invoke-static {v1, v2, v0, v3, v6}, Lcom/android/server/notification/ZenLog;->traceSetRingerModeInternal(IILjava/lang/String;II)V

    .line 2495
    :goto_a7
    return v6

    :pswitch_data_a8
    .packed-switch 0x0
        :pswitch_64
        :pswitch_33
        :pswitch_33
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 2445
    const-string v0, "ZenModeHelper"

    return-object v0
.end method
