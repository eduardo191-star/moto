.class public final Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;
.super Ljava/lang/Object;
.source "HapticFeedbackVibrationProvider.java"


# static fields
.field private static final COMMUNICATION_REQUEST_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

.field private static final HARDWARE_FEEDBACK_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

.field private static final PHYSICAL_EMULATION_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

.field private static final TAG:Ljava/lang/String; = "HapticFeedbackVibrationProvider"

.field private static final TOUCH_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;


# instance fields
.field private final mHapticCustomizations:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/VibrationEffect;",
            ">;"
        }
    .end annotation
.end field

.field private final mHapticTextHandleEnabled:Z

.field private mKeyboardVibrationFixedAmplitude:F

.field private final mSafeModeEnabledVibrationEffect:Landroid/os/VibrationEffect;

.field private final mVibratorInfo:Landroid/os/VibratorInfo;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    nop

    .line 42
    const/16 v0, 0x12

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->TOUCH_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 43
    nop

    .line 44
    const/16 v0, 0x22

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->PHYSICAL_EMULATION_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 45
    nop

    .line 46
    const/16 v0, 0x32

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->HARDWARE_FEEDBACK_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 47
    nop

    .line 48
    const/16 v0, 0x41

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->COMMUNICATION_REQUEST_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 47
    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Landroid/os/Vibrator;)V
    .registers 4
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "vibrator"    # Landroid/os/Vibrator;

    .line 62
    invoke-virtual {p2}, Landroid/os/Vibrator;->getInfo()Landroid/os/VibratorInfo;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;-><init>(Landroid/content/res/Resources;Landroid/os/VibratorInfo;)V

    .line 63
    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Landroid/os/VibratorInfo;)V
    .registers 4
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "vibratorInfo"    # Landroid/os/VibratorInfo;

    .line 66
    invoke-static {p1, p2}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->loadHapticCustomizations(Landroid/content/res/Resources;Landroid/os/VibratorInfo;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;-><init>(Landroid/content/res/Resources;Landroid/os/VibratorInfo;Landroid/util/SparseArray;)V

    .line 67
    return-void
.end method

.method constructor <init>(Landroid/content/res/Resources;Landroid/os/VibratorInfo;Landroid/util/SparseArray;)V
    .registers 6
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "vibratorInfo"    # Landroid/os/VibratorInfo;
    .param p3    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/Resources;",
            "Landroid/os/VibratorInfo;",
            "Landroid/util/SparseArray<",
            "Landroid/os/VibrationEffect;",
            ">;)V"
        }
    .end annotation

    .line 72
    .local p3, "hapticCustomizations":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/VibrationEffect;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p2, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mVibratorInfo:Landroid/os/VibratorInfo;

    .line 74
    const v0, 0x1110172

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticTextHandleEnabled:Z

    .line 77
    if-eqz p3, :cond_17

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_17

    .line 78
    const/4 p3, 0x0

    .line 80
    :cond_17
    iput-object p3, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    .line 81
    nop

    .line 82
    const/16 v0, 0x2711

    invoke-direct {p0, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->effectHasCustomization(I)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 83
    iget-object v1, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibrationEffect;

    goto :goto_32

    .line 84
    :cond_2b
    const v0, 0x10700bb

    invoke-static {p1, v0}, Lcom/android/server/vibrator/VibrationSettings;->createEffectFromResource(Landroid/content/res/Resources;I)Landroid/os/VibrationEffect;

    move-result-object v0

    :goto_32
    iput-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mSafeModeEnabledVibrationEffect:Landroid/os/VibrationEffect;

    .line 87
    const v0, 0x10500d8

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v0

    iput v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mKeyboardVibrationFixedAmplitude:F

    .line 89
    iget v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mKeyboardVibrationFixedAmplitude:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_4c

    iget v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mKeyboardVibrationFixedAmplitude:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_50

    .line 90
    :cond_4c
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mKeyboardVibrationFixedAmplitude:F

    .line 92
    :cond_50
    return-void
.end method

.method private createKeyboardVibrationAttributes(Z)Landroid/os/VibrationAttributes;
    .registers 4
    .param p1, "fromIme"    # Z

    .line 378
    invoke-static {}, Landroid/os/vibrator/Flags;->keyboardCategoryEnabled()Z

    move-result v0

    if-eqz v0, :cond_8

    if-nez p1, :cond_9

    :cond_8
    goto :goto_1a

    .line 382
    :cond_9
    new-instance v0, Landroid/os/VibrationAttributes$Builder;

    sget-object v1, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->TOUCH_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    invoke-direct {v0, v1}, Landroid/os/VibrationAttributes$Builder;-><init>(Landroid/os/VibrationAttributes;)V

    .line 383
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/VibrationAttributes$Builder;->setCategory(I)Landroid/os/VibrationAttributes$Builder;

    move-result-object v0

    .line 384
    invoke-virtual {v0}, Landroid/os/VibrationAttributes$Builder;->build()Landroid/os/VibrationAttributes;

    move-result-object v0

    .line 382
    return-object v0

    .line 379
    :goto_1a
    sget-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->TOUCH_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    return-object v0
.end method

.method private effectHasCustomization(I)Z
    .registers 3
    .param p1, "effectId"    # I

    .line 325
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private getAssistantButtonVibration()Landroid/os/VibrationEffect;
    .registers 5

    .line 309
    const/16 v0, 0x2712

    invoke-direct {p0, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->effectHasCustomization(I)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 310
    iget-object v1, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibrationEffect;

    return-object v0

    .line 312
    :cond_11
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mVibratorInfo:Landroid/os/VibratorInfo;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/VibratorInfo;->isPrimitiveSupported(I)Z

    move-result v0

    nop

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mVibratorInfo:Landroid/os/VibratorInfo;

    .line 313
    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Landroid/os/VibratorInfo;->isPrimitiveSupported(I)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 315
    invoke-static {}, Landroid/os/VibrationEffect;->startComposition()Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    .line 316
    const/high16 v3, 0x3e800000    # 0.25f

    invoke-virtual {v0, v1, v3}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IF)Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    .line 317
    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v3, 0x32

    invoke-virtual {v0, v2, v1, v3}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IFI)Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composition;->compose()Landroid/os/VibrationEffect;

    move-result-object v0

    .line 315
    return-object v0

    .line 321
    :cond_3b
    const/4 v0, 0x5

    invoke-static {v0}, Landroid/os/VibrationEffect;->get(I)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0
.end method

.method private getKeyboardVibration(I)Landroid/os/VibrationEffect;
    .registers 7
    .param p1, "effectId"    # I

    .line 329
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->effectHasCustomization(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 330
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibrationEffect;

    return-object v0

    .line 337
    :cond_f
    packed-switch p1, :pswitch_data_44

    .line 345
    const/4 v0, 0x1

    .line 346
    .local v0, "primitiveId":I
    const/4 v1, 0x0

    .line 347
    .local v1, "predefinedEffectId":I
    const/4 v2, 0x1

    .local v2, "predefinedEffectFallback":Z
    goto :goto_1a

    .line 339
    .end local v0    # "primitiveId":I
    .end local v1    # "predefinedEffectId":I
    .end local v2    # "predefinedEffectFallback":Z
    :pswitch_16
    const/4 v0, 0x7

    .line 340
    .restart local v0    # "primitiveId":I
    const/4 v1, 0x2

    .line 341
    .restart local v1    # "predefinedEffectId":I
    const/4 v2, 0x0

    .line 342
    .restart local v2    # "predefinedEffectFallback":Z
    nop

    .line 349
    :goto_1a
    invoke-static {}, Landroid/os/vibrator/Flags;->keyboardCategoryEnabled()Z

    move-result v3

    if-eqz v3, :cond_3e

    iget v3, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mKeyboardVibrationFixedAmplitude:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3e

    .line 350
    iget-object v3, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mVibratorInfo:Landroid/os/VibratorInfo;

    invoke-virtual {v3, v0}, Landroid/os/VibratorInfo;->isPrimitiveSupported(I)Z

    move-result v3

    if-eqz v3, :cond_3e

    .line 351
    invoke-static {}, Landroid/os/VibrationEffect;->startComposition()Landroid/os/VibrationEffect$Composition;

    move-result-object v3

    iget v4, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mKeyboardVibrationFixedAmplitude:F

    .line 352
    invoke-virtual {v3, v0, v4}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IF)Landroid/os/VibrationEffect$Composition;

    move-result-object v3

    .line 353
    invoke-virtual {v3}, Landroid/os/VibrationEffect$Composition;->compose()Landroid/os/VibrationEffect;

    move-result-object v3

    .line 351
    return-object v3

    .line 356
    :cond_3e
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(IIZ)Landroid/os/VibrationEffect;

    move-result-object v3

    return-object v3

    nop

    :pswitch_data_44
    .packed-switch 0x7
        :pswitch_16
    .end packed-switch
.end method

.method private getVibration(II)Landroid/os/VibrationEffect;
    .registers 4
    .param p1, "effectId"    # I
    .param p2, "predefinedVibrationEffectId"    # I

    .line 258
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(IIZ)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0
.end method

.method private getVibration(IIFI)Landroid/os/VibrationEffect;
    .registers 6
    .param p1, "hapticFeedbackId"    # I
    .param p2, "primitiveId"    # I
    .param p3, "primitiveScale"    # F
    .param p4, "elsePredefinedVibrationEffectId"    # I

    .line 296
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->effectHasCustomization(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 297
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibrationEffect;

    return-object v0

    .line 299
    :cond_f
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mVibratorInfo:Landroid/os/VibratorInfo;

    invoke-virtual {v0, p2}, Landroid/os/VibratorInfo;->isPrimitiveSupported(I)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 300
    invoke-static {}, Landroid/os/VibrationEffect;->startComposition()Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    .line 301
    invoke-virtual {v0, p2, p3}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IF)Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    .line 302
    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composition;->compose()Landroid/os/VibrationEffect;

    move-result-object v0

    .line 300
    return-object v0

    .line 304
    :cond_24
    invoke-static {p4}, Landroid/os/VibrationEffect;->get(I)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0
.end method

.method private getVibration(IIZ)Landroid/os/VibrationEffect;
    .registers 5
    .param p1, "hapticFeedbackId"    # I
    .param p2, "predefinedVibrationEffectId"    # I
    .param p3, "fallbackForPredefinedEffect"    # Z

    .line 277
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->effectHasCustomization(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 278
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticCustomizations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibrationEffect;

    return-object v0

    .line 280
    :cond_f
    invoke-static {p2, p3}, Landroid/os/VibrationEffect;->get(IZ)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0
.end method

.method private static loadHapticCustomizations(Landroid/content/res/Resources;Landroid/os/VibratorInfo;)Landroid/util/SparseArray;
    .registers 5
    .param p0, "res"    # Landroid/content/res/Resources;
    .param p1, "vibratorInfo"    # Landroid/os/VibratorInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/Resources;",
            "Landroid/os/VibratorInfo;",
            ")",
            "Landroid/util/SparseArray<",
            "Landroid/os/VibrationEffect;",
            ">;"
        }
    .end annotation

    .line 391
    :try_start_0
    invoke-static {p0, p1}, Lcom/android/server/vibrator/HapticFeedbackCustomization;->loadVibrations(Landroid/content/res/Resources;Landroid/os/VibratorInfo;)Landroid/util/SparseArray;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Lcom/android/server/vibrator/HapticFeedbackCustomization$CustomizationParserException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 392
    :catch_5
    move-exception v0

    .line 393
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "HapticFeedbackVibrationProvider"

    const-string v2, "Unable to load haptic customizations."

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 394
    const/4 v1, 0x0

    return-object v1
.end method

.method private shouldBypassIntensityScale(IZ)Z
    .registers 6
    .param p1, "effectId"    # I
    .param p2, "isIme"    # Z

    .line 361
    invoke-static {}, Landroid/os/vibrator/Flags;->keyboardCategoryEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mKeyboardVibrationFixedAmplitude:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_10

    if-nez p2, :cond_11

    :cond_10
    goto :goto_25

    .line 365
    :cond_11
    sparse-switch p1, :sswitch_data_26

    .line 373
    return v1

    .line 370
    :sswitch_15
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mVibratorInfo:Landroid/os/VibratorInfo;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/VibratorInfo;->isPrimitiveSupported(I)Z

    move-result v0

    return v0

    .line 367
    :sswitch_1d
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mVibratorInfo:Landroid/os/VibratorInfo;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/VibratorInfo;->isPrimitiveSupported(I)Z

    move-result v0

    return v0

    .line 363
    :goto_25
    return v1

    :sswitch_data_26
    .sparse-switch
        0x3 -> :sswitch_1d
        0x7 -> :sswitch_15
    .end sparse-switch
.end method

.method private static shouldBypassInterruptionPolicy(I)Z
    .registers 2
    .param p0, "effectId"    # I

    .line 399
    packed-switch p0, :pswitch_data_a

    .line 408
    const/4 v0, 0x0

    return v0

    .line 406
    :pswitch_5
    invoke-static {}, Landroid/view/flags/Flags;->scrollFeedbackApi()Z

    move-result v0

    return v0

    :pswitch_data_a
    .packed-switch 0x12
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public dump(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 254
    const-string v0, "mHapticTextHandleEnabled="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticTextHandleEnabled:Z

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 255
    return-void
.end method

.method public getVibrationAttributesForHapticFeedback(IZZ)Landroid/os/VibrationAttributes;
    .registers 7
    .param p1, "effectId"    # I
    .param p2, "bypassVibrationIntensitySetting"    # Z
    .param p3, "fromIme"    # Z

    .line 197
    sparse-switch p1, :sswitch_data_3c

    .line 218
    sget-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->TOUCH_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .local v0, "attrs":Landroid/os/VibrationAttributes;
    goto :goto_14

    .line 215
    .end local v0    # "attrs":Landroid/os/VibrationAttributes;
    :sswitch_6
    sget-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->COMMUNICATION_REQUEST_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 216
    .restart local v0    # "attrs":Landroid/os/VibrationAttributes;
    goto :goto_14

    .line 207
    .end local v0    # "attrs":Landroid/os/VibrationAttributes;
    :sswitch_9
    sget-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->HARDWARE_FEEDBACK_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 208
    .restart local v0    # "attrs":Landroid/os/VibrationAttributes;
    goto :goto_14

    .line 200
    .end local v0    # "attrs":Landroid/os/VibrationAttributes;
    :sswitch_c
    sget-object v0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->PHYSICAL_EMULATION_VIBRATION_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 201
    .restart local v0    # "attrs":Landroid/os/VibrationAttributes;
    goto :goto_14

    .line 211
    .end local v0    # "attrs":Landroid/os/VibrationAttributes;
    :sswitch_f
    invoke-direct {p0, p3}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->createKeyboardVibrationAttributes(Z)Landroid/os/VibrationAttributes;

    move-result-object v0

    .line 212
    .restart local v0    # "attrs":Landroid/os/VibrationAttributes;
    nop

    .line 221
    :goto_14
    const/4 v1, 0x0

    .line 222
    .local v1, "flags":I
    if-eqz p2, :cond_19

    .line 223
    or-int/lit8 v1, v1, 0x2

    .line 225
    :cond_19
    invoke-static {p1}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->shouldBypassInterruptionPolicy(I)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 226
    or-int/lit8 v1, v1, 0x1

    .line 228
    :cond_21
    invoke-direct {p0, p1, p3}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->shouldBypassIntensityScale(IZ)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 229
    or-int/lit8 v1, v1, 0x10

    .line 232
    :cond_29
    if-nez v1, :cond_2d

    move-object v2, v0

    goto :goto_3a

    :cond_2d
    new-instance v2, Landroid/os/VibrationAttributes$Builder;

    invoke-direct {v2, v0}, Landroid/os/VibrationAttributes$Builder;-><init>(Landroid/os/VibrationAttributes;)V

    invoke-virtual {v2, v1}, Landroid/os/VibrationAttributes$Builder;->setFlags(I)Landroid/os/VibrationAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/VibrationAttributes$Builder;->build()Landroid/os/VibrationAttributes;

    move-result-object v2

    :goto_3a
    return-object v2

    nop

    :sswitch_data_3c
    .sparse-switch
        0x3 -> :sswitch_f
        0x7 -> :sswitch_f
        0xe -> :sswitch_c
        0xf -> :sswitch_c
        0x12 -> :sswitch_9
        0x13 -> :sswitch_9
        0x14 -> :sswitch_9
        0x2712 -> :sswitch_9
        0x2713 -> :sswitch_9
        0x2714 -> :sswitch_6
        0x2715 -> :sswitch_6
    .end sparse-switch
.end method

.method public getVibrationForHapticFeedback(I)Landroid/os/VibrationEffect;
    .registers 7
    .param p1, "effectId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 103
    const/4 v0, 0x0

    const/4 v1, 0x7

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/16 v4, 0x15

    sparse-switch p1, :sswitch_data_56

    .line 180
    return-object v2

    .line 155
    :sswitch_a
    invoke-direct {p0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getAssistantButtonVibration()Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 152
    :sswitch_f
    iget-object v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mSafeModeEnabledVibrationEffect:Landroid/os/VibrationEffect;

    return-object v0

    .line 158
    :sswitch_12
    const v0, 0x3ecccccd    # 0.4f

    invoke-direct {p0, p1, v1, v0, v4}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(IIFI)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 172
    :sswitch_1a
    const/16 v0, 0x8

    const v1, 0x3e4ccccd    # 0.2f

    invoke-direct {p0, p1, v0, v1, v4}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(IIFI)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 165
    :sswitch_24
    const/high16 v0, 0x3f000000    # 0.5f

    invoke-direct {p0, p1, v1, v0, v3}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(IIFI)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 149
    :sswitch_2b
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(II)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 112
    :sswitch_31
    iget-boolean v0, p0, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->mHapticTextHandleEnabled:Z

    if-nez v0, :cond_40

    .line 113
    return-object v2

    .line 126
    :sswitch_36
    invoke-direct {p0, p1, v3, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(IIZ)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 109
    :sswitch_3b
    invoke-direct {p0, p1, v3}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(II)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 118
    :cond_40
    :sswitch_40
    invoke-direct {p0, p1, v4}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(II)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 122
    :sswitch_45
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getKeyboardVibration(I)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 139
    :sswitch_4a
    invoke-direct {p0, p1, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(II)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    .line 145
    :sswitch_4f
    const/4 v0, 0x5

    invoke-direct {p0, p1, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibration(II)Landroid/os/VibrationEffect;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_56
    .sparse-switch
        0x0 -> :sswitch_4f
        0x1 -> :sswitch_4a
        0x3 -> :sswitch_45
        0x4 -> :sswitch_40
        0x5 -> :sswitch_4a
        0x6 -> :sswitch_3b
        0x7 -> :sswitch_45
        0x8 -> :sswitch_36
        0x9 -> :sswitch_31
        0xb -> :sswitch_36
        0xc -> :sswitch_4a
        0xd -> :sswitch_3b
        0xe -> :sswitch_4f
        0xf -> :sswitch_4a
        0x10 -> :sswitch_4a
        0x11 -> :sswitch_2b
        0x12 -> :sswitch_3b
        0x13 -> :sswitch_4a
        0x14 -> :sswitch_4a
        0x15 -> :sswitch_24
        0x16 -> :sswitch_1a
        0x17 -> :sswitch_3b
        0x18 -> :sswitch_12
        0x19 -> :sswitch_4f
        0x1a -> :sswitch_3b
        0x1b -> :sswitch_40
        0x2711 -> :sswitch_f
        0x2712 -> :sswitch_a
        0x2713 -> :sswitch_4f
        0x2714 -> :sswitch_4a
        0x2715 -> :sswitch_2b
    .end sparse-switch
.end method

.method public isRestrictedHapticFeedback(I)Z
    .registers 3
    .param p1, "effectId"    # I

    .line 243
    packed-switch p1, :pswitch_data_8

    .line 248
    const/4 v0, 0x0

    return v0

    .line 246
    :pswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_8
    .packed-switch 0x2714
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method
