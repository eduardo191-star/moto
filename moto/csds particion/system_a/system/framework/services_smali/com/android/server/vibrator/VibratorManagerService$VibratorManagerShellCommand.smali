.class final Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;
.super Landroid/os/ShellCommand;
.source "VibratorManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/vibrator/VibratorManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "VibratorManagerShellCommand"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;
    }
.end annotation


# static fields
.field public static final SHELL_PACKAGE_NAME:Ljava/lang/String; = "com.android.shell"

.field public static final VIBRATION_END_TIMEOUT_MS:J = 0x1f4L


# instance fields
.field private final mShellCallbacksToken:Landroid/os/IBinder;

.field final synthetic this$0:Lcom/android/server/vibrator/VibratorManagerService;


# direct methods
.method private constructor <init>(Lcom/android/server/vibrator/VibratorManagerService;Landroid/os/IBinder;)V
    .registers 3
    .param p2, "shellCallbacksToken"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 2283
    iput-object p1, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 2284
    iput-object p2, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->mShellCallbacksToken:Landroid/os/IBinder;

    .line 2285
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/vibrator/VibratorManagerService;Landroid/os/IBinder;Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;-><init>(Lcom/android/server/vibrator/VibratorManagerService;Landroid/os/IBinder;)V

    return-void
.end method

.method private addOneShotToComposition(Landroid/os/VibrationEffect$Composition;)V
    .registers 10
    .param p1, "composition"    # Landroid/os/VibrationEffect$Composition;

    .line 2434
    const/4 v0, 0x0

    .line 2435
    .local v0, "hasAmplitude":Z
    const/4 v1, 0x0

    .line 2437
    .local v1, "delay":I
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    .line 2439
    :cond_5
    :goto_5
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "nextOption":Ljava/lang/String;
    if-eqz v2, :cond_27

    .line 2440
    const-string v2, "-a"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 2441
    const/4 v0, 0x1

    goto :goto_5

    .line 2442
    :cond_16
    const-string v2, "-w"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2443
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_5

    .line 2447
    :cond_27
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 2448
    .local v4, "duration":J
    if-eqz v0, :cond_3a

    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_3b

    .line 2449
    :cond_3a
    const/4 v2, -0x1

    :goto_3b
    nop

    .line 2450
    .local v2, "amplitude":I
    int-to-long v6, v1

    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/os/VibrationEffect$Composition;->addOffDuration(Ljava/time/Duration;)Landroid/os/VibrationEffect$Composition;

    .line 2451
    invoke-static {v4, v5, v2}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/os/VibrationEffect$Composition;->addEffect(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect$Composition;

    .line 2452
    return-void
.end method

.method private addPrebakedToComposition(Landroid/os/VibrationEffect$Composition;)V
    .registers 8
    .param p1, "composition"    # Landroid/os/VibrationEffect$Composition;

    .line 2548
    const/4 v0, 0x0

    .line 2549
    .local v0, "shouldFallback":Z
    const/4 v1, 0x0

    .line 2551
    .local v1, "delay":I
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    .line 2553
    :cond_5
    :goto_5
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "nextOption":Ljava/lang/String;
    if-eqz v2, :cond_27

    .line 2554
    const-string v2, "-b"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 2555
    const/4 v0, 0x1

    goto :goto_5

    .line 2556
    :cond_16
    const-string v2, "-w"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2557
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_5

    .line 2561
    :cond_27
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 2562
    .local v2, "effectId":I
    int-to-long v4, v1

    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/VibrationEffect$Composition;->addOffDuration(Ljava/time/Duration;)Landroid/os/VibrationEffect$Composition;

    .line 2563
    invoke-static {v2, v0}, Landroid/os/VibrationEffect;->get(IZ)Landroid/os/VibrationEffect;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/VibrationEffect$Composition;->addEffect(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect$Composition;

    .line 2564
    return-void
.end method

.method private addPrimitivesToComposition(Landroid/os/VibrationEffect$Composition;)V
    .registers 6
    .param p1, "composition"    # Landroid/os/VibrationEffect$Composition;

    .line 2567
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    .line 2569
    :goto_3
    invoke-virtual {p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .local v1, "nextArg":Ljava/lang/String;
    if-eqz v0, :cond_32

    .line 2570
    const/4 v0, 0x0

    .line 2571
    .local v0, "delay":I
    const-string v2, "-w"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 2572
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    .line 2573
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 2574
    invoke-virtual {p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v1

    .line 2577
    :cond_22
    :try_start_22
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2, v3, v0}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IFI)Landroid/os/VibrationEffect$Composition;

    .line 2578
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;
    :try_end_2e
    .catch Ljava/lang/NumberFormatException; {:try_start_22 .. :try_end_2e} :catch_30
    .catch Ljava/lang/NullPointerException; {:try_start_22 .. :try_end_2e} :catch_30

    .line 2582
    nop

    .line 2583
    .end local v0    # "delay":I
    goto :goto_3

    .line 2579
    .restart local v0    # "delay":I
    :catch_30
    move-exception v2

    .line 2581
    .local v2, "e":Ljava/lang/RuntimeException;
    nop

    .line 2584
    .end local v0    # "delay":I
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :cond_32
    return-void
.end method

.method private addWaveformToComposition(Landroid/os/VibrationEffect$Composition;)V
    .registers 20
    .param p1, "composition"    # Landroid/os/VibrationEffect$Composition;

    .line 2455
    move-object/from16 v1, p1

    const/4 v0, 0x0

    .line 2456
    .local v0, "hasAmplitudes":Z
    const/4 v2, 0x0

    .line 2457
    .local v2, "hasFrequencies":Z
    const/4 v3, 0x0

    .line 2458
    .local v3, "isContinuous":Z
    const/4 v4, -0x1

    .line 2459
    .local v4, "repeat":I
    const/4 v5, 0x0

    .line 2461
    .local v5, "delay":I
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move v6, v5

    move v5, v4

    move v4, v3

    move v3, v2

    move v2, v0

    .line 2463
    .end local v0    # "hasAmplitudes":Z
    .local v2, "hasAmplitudes":Z
    .local v3, "hasFrequencies":Z
    .local v4, "isContinuous":Z
    .local v5, "repeat":I
    .local v6, "delay":I
    :cond_f
    :goto_f
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    .local v7, "nextOption":Ljava/lang/String;
    if-eqz v0, :cond_56

    .line 2464
    const-string v0, "-a"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 2465
    const/4 v2, 0x1

    goto :goto_f

    .line 2466
    :cond_20
    const-string v0, "-r"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 2467
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_f

    .line 2468
    :cond_31
    const-string v0, "-w"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 2469
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    goto :goto_f

    .line 2470
    :cond_42
    const-string v0, "-f"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 2471
    const/4 v3, 0x1

    goto :goto_f

    .line 2472
    :cond_4c
    const-string v0, "-c"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 2473
    const/4 v4, 0x1

    goto :goto_f

    .line 2476
    :cond_56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    .line 2477
    .local v8, "durations":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v0

    .line 2478
    .local v9, "amplitudes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v0

    .line 2480
    .local v10, "frequencies":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    const/4 v0, 0x0

    move v11, v0

    .line 2482
    .local v11, "nextAmplitude":F
    :cond_6a
    :goto_6a
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .local v12, "nextArg":Ljava/lang/String;
    if-eqz v0, :cond_b5

    .line 2484
    :try_start_71
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2485
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;
    :try_end_7f
    .catch Ljava/lang/NumberFormatException; {:try_start_71 .. :try_end_7f} :catch_b3

    .line 2489
    nop

    .line 2490
    if-eqz v2, :cond_96

    .line 2491
    nop

    .line 2492
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v13, 0x437f0000    # 255.0f

    div-float/2addr v0, v13

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 2491
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    .line 2494
    :cond_96
    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2495
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v11

    move v11, v0

    .line 2497
    :goto_a1
    if-eqz v3, :cond_6a

    .line 2498
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6a

    .line 2486
    :catch_b3
    move-exception v0

    .line 2488
    .local v0, "e":Ljava/lang/NumberFormatException;
    nop

    .line 2503
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_b5
    int-to-long v13, v6

    invoke-static {v13, v14}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/VibrationEffect$Composition;->addOffDuration(Ljava/time/Duration;)Landroid/os/VibrationEffect$Composition;

    .line 2505
    invoke-static {}, Landroid/os/VibrationEffect;->startWaveform()Landroid/os/VibrationEffect$WaveformBuilder;

    move-result-object v0

    .line 2506
    .local v0, "waveform":Landroid/os/VibrationEffect$WaveformBuilder;
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_c2
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_17f

    .line 2507
    if-eqz v4, :cond_da

    .line 2508
    invoke-interface {v8, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    int-to-long v14, v14

    invoke-static {v14, v15}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v14

    goto :goto_dc

    .line 2509
    :cond_da
    sget-object v14, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    :goto_dc
    nop

    .line 2510
    .local v14, "transitionDuration":Ljava/time/Duration;
    if-eqz v4, :cond_e6

    .line 2511
    sget-object v15, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    move/from16 v17, v6

    move-object/from16 v16, v7

    goto :goto_f9

    .line 2512
    :cond_e6
    invoke-interface {v8, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    move/from16 v17, v6

    move-object/from16 v16, v7

    .end local v6    # "delay":I
    .end local v7    # "nextOption":Ljava/lang/String;
    .local v16, "nextOption":Ljava/lang/String;
    .local v17, "delay":I
    int-to-long v6, v15

    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v15

    :goto_f9
    move-object v6, v15

    .line 2514
    .local v6, "sustainDuration":Ljava/time/Duration;
    if-eqz v3, :cond_11c

    .line 2515
    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    invoke-static {v7}, Landroid/os/VibrationEffect$VibrationParameter;->targetAmplitude(F)Landroid/os/VibrationEffect$VibrationParameter;

    move-result-object v7

    .line 2516
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Float;

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    invoke-static {v15}, Landroid/os/VibrationEffect$VibrationParameter;->targetFrequency(F)Landroid/os/VibrationEffect$VibrationParameter;

    move-result-object v15

    .line 2515
    invoke-virtual {v0, v14, v7, v15}, Landroid/os/VibrationEffect$WaveformBuilder;->addTransition(Ljava/time/Duration;Landroid/os/VibrationEffect$VibrationParameter;Landroid/os/VibrationEffect$VibrationParameter;)Landroid/os/VibrationEffect$WaveformBuilder;

    goto :goto_12d

    .line 2518
    :cond_11c
    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    invoke-static {v7}, Landroid/os/VibrationEffect$VibrationParameter;->targetAmplitude(F)Landroid/os/VibrationEffect$VibrationParameter;

    move-result-object v7

    invoke-virtual {v0, v14, v7}, Landroid/os/VibrationEffect$WaveformBuilder;->addTransition(Ljava/time/Duration;Landroid/os/VibrationEffect$VibrationParameter;)Landroid/os/VibrationEffect$WaveformBuilder;

    .line 2520
    :goto_12d
    invoke-virtual {v6}, Ljava/time/Duration;->isZero()Z

    move-result v7

    if-nez v7, :cond_136

    .line 2523
    invoke-virtual {v0, v6}, Landroid/os/VibrationEffect$WaveformBuilder;->addSustain(Ljava/time/Duration;)Landroid/os/VibrationEffect$WaveformBuilder;

    .line 2526
    :cond_136
    if-lez v13, :cond_177

    if-ne v13, v5, :cond_177

    .line 2528
    invoke-virtual {v0}, Landroid/os/VibrationEffect$WaveformBuilder;->build()Landroid/os/VibrationEffect;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/os/VibrationEffect$Composition;->addEffect(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect$Composition;

    .line 2530
    if-eqz v3, :cond_164

    .line 2531
    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    invoke-static {v7}, Landroid/os/VibrationEffect$VibrationParameter;->targetAmplitude(F)Landroid/os/VibrationEffect$VibrationParameter;

    move-result-object v7

    .line 2532
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Float;

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    invoke-static {v15}, Landroid/os/VibrationEffect$VibrationParameter;->targetFrequency(F)Landroid/os/VibrationEffect$VibrationParameter;

    move-result-object v15

    .line 2531
    invoke-static {v7, v15}, Landroid/os/VibrationEffect;->startWaveform(Landroid/os/VibrationEffect$VibrationParameter;Landroid/os/VibrationEffect$VibrationParameter;)Landroid/os/VibrationEffect$WaveformBuilder;

    move-result-object v0

    goto :goto_177

    .line 2534
    :cond_164
    nop

    .line 2535
    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    invoke-static {v7}, Landroid/os/VibrationEffect$VibrationParameter;->targetAmplitude(F)Landroid/os/VibrationEffect$VibrationParameter;

    move-result-object v7

    .line 2534
    invoke-static {v7}, Landroid/os/VibrationEffect;->startWaveform(Landroid/os/VibrationEffect$VibrationParameter;)Landroid/os/VibrationEffect$WaveformBuilder;

    move-result-object v0

    .line 2506
    .end local v6    # "sustainDuration":Ljava/time/Duration;
    .end local v14    # "transitionDuration":Ljava/time/Duration;
    :cond_177
    :goto_177
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v7, v16

    move/from16 v6, v17

    goto/16 :goto_c2

    .end local v16    # "nextOption":Ljava/lang/String;
    .end local v17    # "delay":I
    .local v6, "delay":I
    .restart local v7    # "nextOption":Ljava/lang/String;
    :cond_17f
    move/from16 v17, v6

    move-object/from16 v16, v7

    .line 2539
    .end local v6    # "delay":I
    .end local v7    # "nextOption":Ljava/lang/String;
    .end local v13    # "i":I
    .restart local v16    # "nextOption":Ljava/lang/String;
    .restart local v17    # "delay":I
    if-gez v5, :cond_18d

    .line 2540
    invoke-virtual {v0}, Landroid/os/VibrationEffect$WaveformBuilder;->build()Landroid/os/VibrationEffect;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/os/VibrationEffect$Composition;->addEffect(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect$Composition;

    goto :goto_194

    .line 2543
    :cond_18d
    invoke-virtual {v0}, Landroid/os/VibrationEffect$WaveformBuilder;->build()Landroid/os/VibrationEffect;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/os/VibrationEffect$Composition;->repeatEffectIndefinitely(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect$Composition;

    .line 2545
    :goto_194
    return-void
.end method

.method private createVibrationAttributes(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;)Landroid/os/VibrationAttributes;
    .registers 5
    .param p1, "commonOptions"    # Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;

    .line 2588
    iget-boolean v0, p1, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;->force:Z

    if-eqz v0, :cond_7

    const/16 v0, 0x13

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 2589
    .local v0, "flags":I
    :goto_8
    new-instance v1, Landroid/os/VibrationAttributes$Builder;

    invoke-direct {v1}, Landroid/os/VibrationAttributes$Builder;-><init>()V

    .line 2590
    invoke-virtual {v1, v0}, Landroid/os/VibrationAttributes$Builder;->setFlags(I)Landroid/os/VibrationAttributes$Builder;

    move-result-object v1

    .line 2593
    const/16 v2, 0x41

    invoke-virtual {v1, v2}, Landroid/os/VibrationAttributes$Builder;->setUsage(I)Landroid/os/VibrationAttributes$Builder;

    move-result-object v1

    .line 2594
    invoke-virtual {v1}, Landroid/os/VibrationAttributes$Builder;->build()Landroid/os/VibrationAttributes;

    move-result-object v1

    .line 2589
    return-object v1
.end method

.method private maybeWaitOnVibration(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;)V
    .registers 8
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;
    .param p2, "commonOptions"    # Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;

    .line 2621
    if-eqz p1, :cond_22

    iget-boolean v0, p2, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;->background:Z

    if-nez v0, :cond_22

    .line 2625
    :try_start_6
    invoke-virtual {p1}, Lcom/android/server/vibrator/HalVibration;->waitForEnd()V

    .line 2627
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-static {v0}, Lcom/android/server/vibrator/VibratorManagerService;->-$$Nest$fgetmVibrationThread(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibrationThread;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-static {v1}, Lcom/android/server/vibrator/VibratorManagerService;->-$$Nest$fgetmVibrationSettings(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibrationSettings;

    move-result-object v1

    .line 2628
    invoke-virtual {v1}, Lcom/android/server/vibrator/VibrationSettings;->getRampDownDuration()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x1f4

    add-long/2addr v1, v3

    .line 2627
    invoke-virtual {v0, v1, v2}, Lcom/android/server/vibrator/VibrationThread;->waitForThreadIdle(J)Z
    :try_end_20
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_20} :catch_21

    .line 2630
    goto :goto_22

    .line 2629
    :catch_21
    move-exception v0

    .line 2632
    :cond_22
    :goto_22
    return-void
.end method

.method private nextEffect()Landroid/os/VibrationEffect;
    .registers 4

    .line 2412
    invoke-static {}, Landroid/os/VibrationEffect;->startComposition()Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    .line 2415
    .local v0, "composition":Landroid/os/VibrationEffect$Composition;
    :goto_4
    invoke-virtual {p0}, Landroid/os/ShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "nextArg":Ljava/lang/String;
    if-eqz v1, :cond_3b

    .line 2416
    const-string v1, "oneshot"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 2417
    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->addOneShotToComposition(Landroid/os/VibrationEffect$Composition;)V

    goto :goto_4

    .line 2418
    :cond_17
    const-string v1, "waveform"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 2419
    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->addWaveformToComposition(Landroid/os/VibrationEffect$Composition;)V

    goto :goto_4

    .line 2420
    :cond_23
    const-string v1, "prebaked"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 2421
    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->addPrebakedToComposition(Landroid/os/VibrationEffect$Composition;)V

    goto :goto_4

    .line 2422
    :cond_2f
    const-string v1, "primitives"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 2423
    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->addPrimitivesToComposition(Landroid/os/VibrationEffect$Composition;)V

    goto :goto_4

    .line 2430
    :cond_3b
    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composition;->compose()Landroid/os/VibrationEffect;

    move-result-object v1

    return-object v1
.end method

.method private parseXml(Ljava/lang/String;)Landroid/os/CombinedVibration;
    .registers 9
    .param p1, "xml"    # Ljava/lang/String;

    .line 2599
    const-string v0, "Error parsing vibration XML "

    :try_start_2
    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 2600
    invoke-static {v1}, Landroid/os/vibrator/persistence/VibrationXmlParser;->parseDocument(Ljava/io/Reader;)Landroid/os/vibrator/persistence/ParsedVibration;

    move-result-object v1

    .line 2601
    .local v1, "parsedVibration":Landroid/os/vibrator/persistence/ParsedVibration;
    if-eqz v1, :cond_50

    .line 2604
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-static {v2}, Lcom/android/server/vibrator/VibratorManagerService;->-$$Nest$mgetCombinedVibratorInfo(Lcom/android/server/vibrator/VibratorManagerService;)Landroid/os/VibratorInfo;

    move-result-object v2

    .line 2605
    .local v2, "combinedVibratorInfo":Landroid/os/VibratorInfo;
    if-eqz v2, :cond_39

    .line 2609
    invoke-virtual {v1, v2}, Landroid/os/vibrator/persistence/ParsedVibration;->resolve(Landroid/os/VibratorInfo;)Landroid/os/VibrationEffect;

    move-result-object v3

    .line 2610
    .local v3, "effect":Landroid/os/VibrationEffect;
    if-eqz v3, :cond_22

    .line 2614
    invoke-static {v3}, Landroid/os/CombinedVibration;->createParallel(Landroid/os/VibrationEffect;)Landroid/os/CombinedVibration;

    move-result-object v0

    return-object v0

    .line 2615
    .end local v1    # "parsedVibration":Landroid/os/vibrator/persistence/ParsedVibration;
    .end local v2    # "combinedVibratorInfo":Landroid/os/VibratorInfo;
    .end local v3    # "effect":Landroid/os/VibrationEffect;
    :catch_20
    move-exception v1

    goto :goto_65

    .line 2611
    .restart local v1    # "parsedVibration":Landroid/os/vibrator/persistence/ParsedVibration;
    .restart local v2    # "combinedVibratorInfo":Landroid/os/VibratorInfo;
    .restart local v3    # "effect":Landroid/os/VibrationEffect;
    :cond_22
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Parsed vibration cannot be resolved for vibration XML "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;
    .end local p1    # "xml":Ljava/lang/String;
    throw v4

    .line 2606
    .end local v3    # "effect":Landroid/os/VibrationEffect;
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;
    .restart local p1    # "xml":Ljava/lang/String;
    :cond_39
    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No combined vibrator info to parse vibration XML "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;
    .end local p1    # "xml":Ljava/lang/String;
    throw v3

    .line 2602
    .end local v2    # "combinedVibratorInfo":Landroid/os/VibratorInfo;
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;
    .restart local p1    # "xml":Ljava/lang/String;
    :cond_50
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;
    .end local p1    # "xml":Ljava/lang/String;
    throw v2
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_65} :catch_20

    .line 2615
    .end local v1    # "parsedVibration":Landroid/os/vibrator/persistence/ParsedVibration;
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;
    .restart local p1    # "xml":Ljava/lang/String;
    :goto_65
    nop

    .line 2616
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private runCancel()I
    .registers 4

    .line 2392
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    const/4 v1, -0x1

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/vibrator/VibratorManagerService;->cancelVibrate(ILandroid/os/IBinder;)V

    .line 2393
    const/4 v0, 0x0

    return v0
.end method

.method private runHapticFeedback()I
    .registers 12

    .line 2397
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;-><init>(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;)V

    .line 2398
    .local v0, "commonOptions":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 2400
    .local v1, "constant":I
    iget-boolean v2, v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;->background:Z

    if-eqz v2, :cond_15

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    move-object v9, v2

    goto :goto_18

    .line 2401
    :cond_15
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->mShellCallbacksToken:Landroid/os/IBinder;

    move-object v9, v2

    :goto_18
    nop

    .line 2402
    .local v9, "deathBinder":Landroid/os/IBinder;
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    iget-boolean v7, v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;->force:Z

    iget-object v8, v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;->description:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v4, 0x0

    const-string v5, "com.android.shell"

    move v6, v1

    invoke-virtual/range {v2 .. v10}, Lcom/android/server/vibrator/VibratorManagerService;->performHapticFeedbackInternal(IILjava/lang/String;IZLjava/lang/String;Landroid/os/IBinder;Z)Lcom/android/server/vibrator/HalVibration;

    move-result-object v2

    .line 2406
    .local v2, "vib":Lcom/android/server/vibrator/HalVibration;
    invoke-direct {p0, v2, v0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->maybeWaitOnVibration(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;)V

    .line 2408
    const/4 v3, 0x0

    return v3
.end method

.method private runListVibrators()I
    .registers 7

    .line 2319
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 2320
    .local v0, "pw":Ljava/io/PrintWriter;
    :try_start_4
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-static {v1}, Lcom/android/server/vibrator/VibratorManagerService;->-$$Nest$fgetmVibratorIds(Lcom/android/server/vibrator/VibratorManagerService;)[I

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x0

    if-nez v1, :cond_16

    .line 2321
    const-string v1, "No vibrator found"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_28

    .line 2319
    :catchall_14
    move-exception v1

    goto :goto_32

    .line 2323
    :cond_16
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-static {v1}, Lcom/android/server/vibrator/VibratorManagerService;->-$$Nest$fgetmVibratorIds(Lcom/android/server/vibrator/VibratorManagerService;)[I

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_1e
    if-ge v4, v3, :cond_28

    aget v5, v1, v4

    .line 2324
    .local v5, "id":I
    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(I)V

    .line 2323
    .end local v5    # "id":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 2327
    :cond_28
    :goto_28
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_2d
    .catchall {:try_start_4 .. :try_end_2d} :catchall_14

    .line 2328
    nop

    .line 2329
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    .line 2328
    return v2

    .line 2319
    :goto_32
    if-eqz v0, :cond_3c

    :try_start_34
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3c
    :goto_3c
    throw v1
.end method

.method private runMono()I
    .registers 3

    .line 2352
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;-><init>(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;)V

    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->nextEffect()Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-static {v1}, Landroid/os/CombinedVibration;->createParallel(Landroid/os/VibrationEffect;)Landroid/os/CombinedVibration;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runVibrate(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;Landroid/os/CombinedVibration;)V

    .line 2353
    const/4 v0, 0x0

    return v0
.end method

.method private runSequential()I
    .registers 5

    .line 2369
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;-><init>(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;)V

    .line 2371
    .local v0, "commonOptions":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;
    invoke-static {}, Landroid/os/CombinedVibration;->startSequential()Landroid/os/CombinedVibration$SequentialCombination;

    move-result-object v1

    .line 2372
    .local v1, "combination":Landroid/os/CombinedVibration$SequentialCombination;
    :goto_9
    const-string v2, "-v"

    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 2373
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 2374
    .local v2, "vibratorId":I
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->nextEffect()Landroid/os/VibrationEffect;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/CombinedVibration$SequentialCombination;->addNext(ILandroid/os/VibrationEffect;)Landroid/os/CombinedVibration$SequentialCombination;

    .line 2375
    .end local v2    # "vibratorId":I
    goto :goto_9

    .line 2376
    :cond_25
    invoke-virtual {v1}, Landroid/os/CombinedVibration$SequentialCombination;->combine()Landroid/os/CombinedVibration;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runVibrate(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;Landroid/os/CombinedVibration;)V

    .line 2377
    const/4 v2, 0x0

    return v2
.end method

.method private runStereo()I
    .registers 5

    .line 2357
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;-><init>(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;)V

    .line 2359
    .local v0, "commonOptions":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;
    invoke-static {}, Landroid/os/CombinedVibration;->startParallel()Landroid/os/CombinedVibration$ParallelCombination;

    move-result-object v1

    .line 2360
    .local v1, "combination":Landroid/os/CombinedVibration$ParallelCombination;
    :goto_9
    const-string v2, "-v"

    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 2361
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 2362
    .local v2, "vibratorId":I
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->nextEffect()Landroid/os/VibrationEffect;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/CombinedVibration$ParallelCombination;->addVibrator(ILandroid/os/VibrationEffect;)Landroid/os/CombinedVibration$ParallelCombination;

    .line 2363
    .end local v2    # "vibratorId":I
    goto :goto_9

    .line 2364
    :cond_25
    invoke-virtual {v1}, Landroid/os/CombinedVibration$ParallelCombination;->combine()Landroid/os/CombinedVibration;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runVibrate(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;Landroid/os/CombinedVibration;)V

    .line 2365
    const/4 v2, 0x0

    return v2
.end method

.method private runVibrate(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;Landroid/os/CombinedVibration;)V
    .registers 14
    .param p1, "commonOptions"    # Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;
    .param p2, "combined"    # Landroid/os/CombinedVibration;

    .line 2336
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->createVibrationAttributes(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;)Landroid/os/VibrationAttributes;

    move-result-object v8

    .line 2340
    .local v8, "attrs":Landroid/os/VibrationAttributes;
    iget-boolean v0, p1, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;->background:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    move-object v7, v0

    goto :goto_f

    .line 2341
    :cond_c
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->mShellCallbacksToken:Landroid/os/IBinder;

    move-object v7, v0

    :goto_f
    nop

    .line 2342
    .local v7, "deathBinder":Landroid/os/IBinder;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    .line 2345
    .local v9, "uid":I
    const-string v0, "com.android.shell"

    invoke-static {v9, v0}, Landroid/app/AppOpsManager;->resolvePackageName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2346
    .local v10, "resolvedPackageName":Ljava/lang/String;
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    const/4 v2, 0x0

    iget-object v6, p1, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;->description:Ljava/lang/String;

    move v1, v9

    move-object v3, v10

    move-object v4, p2

    move-object v5, v8

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/vibrator/VibratorManagerService;->vibrateWithPermissionCheck(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    .line 2348
    .local v0, "vib":Lcom/android/server/vibrator/HalVibration;
    invoke-direct {p0, v0, p1}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->maybeWaitOnVibration(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;)V

    .line 2349
    return-void
.end method

.method private runXml()I
    .registers 5

    .line 2381
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;-><init>(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;)V

    .line 2382
    .local v0, "commonOptions":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 2383
    .local v1, "xml":Ljava/lang/String;
    invoke-direct {p0, v1}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->parseXml(Ljava/lang/String;)Landroid/os/CombinedVibration;

    move-result-object v2

    .line 2384
    .local v2, "vibration":Landroid/os/CombinedVibration;
    invoke-direct {p0, v0, v2}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runVibrate(Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand$CommonOptions;Landroid/os/CombinedVibration;)V

    .line 2385
    const/4 v3, 0x0

    return v3
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 5
    .param p1, "cmd"    # Ljava/lang/String;

    .line 2289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCommand "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2291
    :try_start_17
    const-string v0, "list"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 2292
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runListVibrators()I

    move-result v0
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2292
    return v0

    .line 2314
    :catchall_27
    move-exception v0

    goto :goto_91

    .line 2294
    :cond_29
    :try_start_29
    const-string v0, "synced"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 2295
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runMono()I

    move-result v0
    :try_end_35
    .catchall {:try_start_29 .. :try_end_35} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2295
    return v0

    .line 2297
    :cond_39
    :try_start_39
    const-string v0, "combined"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 2298
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runStereo()I

    move-result v0
    :try_end_45
    .catchall {:try_start_39 .. :try_end_45} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2298
    return v0

    .line 2300
    :cond_49
    :try_start_49
    const-string v0, "sequential"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 2301
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runSequential()I

    move-result v0
    :try_end_55
    .catchall {:try_start_49 .. :try_end_55} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2301
    return v0

    .line 2303
    :cond_59
    :try_start_59
    const-string v0, "xml"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 2304
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runXml()I

    move-result v0
    :try_end_65
    .catchall {:try_start_59 .. :try_end_65} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2304
    return v0

    .line 2306
    :cond_69
    :try_start_69
    const-string v0, "cancel"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 2307
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runCancel()I

    move-result v0
    :try_end_75
    .catchall {:try_start_69 .. :try_end_75} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2307
    return v0

    .line 2309
    :cond_79
    :try_start_79
    const-string v0, "feedback"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    .line 2310
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;->runHapticFeedback()I

    move-result v0
    :try_end_85
    .catchall {:try_start_79 .. :try_end_85} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2310
    return v0

    .line 2312
    :cond_89
    :try_start_89
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0
    :try_end_8d
    .catchall {:try_start_89 .. :try_end_8d} :catchall_27

    .line 2314
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2312
    return v0

    .line 2314
    :goto_91
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2315
    throw v0
.end method

.method public onHelp()V
    .registers 8

    .line 2636
    const-string v0, "    (Do Not Disturb) mode; touch feedback strength user setting "

    const-string v1, "    will be used to scale amplitude."

    const-string v2, "    wait time in milliseconds."

    const-string v3, "    If -w is provided, the effect will be played after the specified"

    const-string v4, ""

    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v5

    .line 2637
    .local v5, "pw":Ljava/io/PrintWriter;
    :try_start_e
    const-string v6, "Vibrator Manager commands:"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2638
    const-string v6, "  help"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2639
    const-string v6, "    Prints this help text."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2640
    invoke-virtual {v5, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2641
    const-string v6, "  list"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2642
    const-string v6, "    Prints the id of device vibrators. This does not include any "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2643
    const-string v6, "    connected input device."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2644
    const-string v6, "  synced [options] <effect>..."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2645
    const-string v6, "    Vibrates effect on all vibrators in sync."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2646
    const-string v6, "  combined [options] (-v <vibrator-id> <effect>...)..."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2647
    const-string v6, "    Vibrates different effects on each vibrator in sync."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2648
    const-string v6, "  sequential [options] (-v <vibrator-id> <effect>...)..."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2649
    const-string v6, "    Vibrates different effects on each vibrator in sequence."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2650
    const-string v6, "  xml [options] <xml>"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2651
    const-string v6, "    Vibrates using combined vibration described in given XML string"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2652
    const-string v6, "    on all vibrators in sync. The XML could be:"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2653
    const-string v6, "        XML containing a single effect, or"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2654
    const-string v6, "        A vibration select XML containing multiple effects."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2655
    const-string v6, "    Vibrates using combined vibration described in given XML string."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2656
    const-string v6, "    XML containing a single effect it runs on all vibrators in sync."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2657
    const-string v6, "  cancel"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2658
    const-string v6, "    Cancels any active vibration"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2659
    const-string v6, "  feedback [-f] [-d <description>] <constant>"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2660
    const-string v6, "    Performs a haptic feedback with the given constant."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2661
    const-string v6, "    The force (-f) option enables the `always` configuration, which"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2662
    const-string v6, "    plays the haptic irrespective of the vibration intensity settings"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2663
    invoke-virtual {v5, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2664
    const-string v6, "Effect commands:"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2665
    const-string v6, "  oneshot [-w delay] [-a] <duration> [<amplitude>]"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2666
    const-string v6, "    Vibrates for duration milliseconds; ignored when device is on "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2667
    const-string v6, "    DND (Do Not Disturb) mode; touch feedback strength user setting "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2668
    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2669
    invoke-virtual {v5, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2670
    invoke-virtual {v5, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2671
    const-string v6, "    If -a is provided, the command accepts a second argument for "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2672
    const-string v6, "    amplitude, in a scale of 1-255."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2673
    const-string v6, "  waveform [-w delay] [-r index] [-a] [-f] [-c] "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2674
    const-string v6, "(<duration> [<amplitude>] [<frequency>])..."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2675
    const-string v6, "    Vibrates for durations and amplitudes in list; ignored when "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2676
    const-string v6, "    device is on DND (Do Not Disturb) mode; touch feedback strength "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2677
    const-string v6, "    user setting will be used to scale amplitude."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2678
    invoke-virtual {v5, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2679
    invoke-virtual {v5, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2680
    const-string v6, "    If -r is provided, the waveform loops back to the specified"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2681
    const-string v6, "    index (e.g. 0 loops from the beginning)"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2682
    const-string v6, "    If -a is provided, the command expects amplitude to follow each"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2683
    const-string v6, "    duration; otherwise, it accepts durations only and alternates"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2684
    const-string v6, "    off/on"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2685
    const-string v6, "    If -f is provided, the command expects frequency to follow each"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2686
    const-string v6, "    amplitude or duration; otherwise, it uses resonant frequency"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2687
    const-string v6, "    If -c is provided, the waveform is continuous and will ramp"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2688
    const-string v6, "    between values; otherwise each entry is a fixed step."

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2689
    const-string v6, "    Duration is in milliseconds; amplitude is a scale of 1-255;"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2690
    const-string v6, "    frequency is an absolute value in hertz;"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2691
    const-string v6, "  prebaked [-w delay] [-b] <effect-id>"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2692
    const-string v6, "    Vibrates with prebaked effect; ignored when device is on DND "

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2693
    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2694
    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2695
    invoke-virtual {v5, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2696
    invoke-virtual {v5, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2697
    const-string v1, "    If -b is provided, the prebaked fallback effect will be played if"

    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2698
    const-string v1, "    the device doesn\'t support the given effect-id."

    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2699
    const-string v1, "  primitives ([-w delay] <primitive-id>)..."

    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2700
    const-string v1, "    Vibrates with a composed effect; ignored when device is on DND "

    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2701
    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2702
    const-string v0, "    will be used to scale primitive intensities."

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2703
    const-string v0, "    If -w is provided, the next primitive will be played after the "

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2704
    const-string v0, "    specified wait time in milliseconds."

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2705
    invoke-virtual {v5, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2706
    const-string v0, "Common Options:"

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2707
    const-string v0, "  -f"

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2708
    const-string v0, "    Force. Ignore Do Not Disturb setting."

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2709
    const-string v0, "  -B"

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2710
    const-string v0, "    Run in the background; without this option the shell cmd will"

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2711
    const-string v0, "    block until the vibration has completed."

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2712
    const-string v0, "  -d <description>"

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2713
    const-string v0, "    Add description to the vibration."

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2714
    invoke-virtual {v5, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_178
    .catchall {:try_start_e .. :try_end_178} :catchall_17c

    .line 2715
    invoke-virtual {v5}, Ljava/io/PrintWriter;->close()V

    .line 2716
    .end local v5    # "pw":Ljava/io/PrintWriter;
    return-void

    .line 2636
    .restart local v5    # "pw":Ljava/io/PrintWriter;
    :catchall_17c
    move-exception v0

    if-eqz v5, :cond_187

    :try_start_17f
    invoke-virtual {v5}, Ljava/io/PrintWriter;->close()V
    :try_end_182
    .catchall {:try_start_17f .. :try_end_182} :catchall_183

    goto :goto_187

    :catchall_183
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_187
    :goto_187
    throw v0
.end method
