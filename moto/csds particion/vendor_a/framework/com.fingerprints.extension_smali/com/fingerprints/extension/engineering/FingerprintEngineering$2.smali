.class synthetic Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;
.super Ljava/lang/Object;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$fingerprints$extension$engineering$FingerprintEngineering$CaptureMode:[I

.field static final synthetic $SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 441
    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$engineering$FingerprintEngineering$CaptureMode:[I

    const/4 v1, 0x1

    :try_start_a
    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    move-exception v0

    :goto_14
    const/4 v0, 0x2

    :try_start_15
    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$engineering$FingerprintEngineering$CaptureMode:[I

    sget-object v3, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->VERIFY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-virtual {v3}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1f} :catch_20

    goto :goto_21

    :catch_20
    move-exception v2

    :goto_21
    const/4 v2, 0x3

    :try_start_22
    sget-object v3, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$engineering$FingerprintEngineering$CaptureMode:[I

    sget-object v4, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ENROLL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-virtual {v4}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_2c} :catch_2d

    goto :goto_2e

    :catch_2d
    move-exception v3

    .line 111
    :goto_2e
    invoke-static {}, Lcom/fingerprints/extension/util/FpcError$Error;->values()[Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    :try_start_37
    sget-object v4, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_LOW_COVERAGE:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v4}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_3f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_37 .. :try_end_3f} :catch_40

    goto :goto_41

    :catch_40
    move-exception v1

    :goto_41
    :try_start_41
    sget-object v1, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v3, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_LOW_QUALITY:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v3}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v3

    aput v0, v1, v3
    :try_end_4b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_41 .. :try_end_4b} :catch_4c

    goto :goto_4d

    :catch_4c
    move-exception v0

    :goto_4d
    :try_start_4d
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_LOW_MOBILITY:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_57
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_57} :catch_58

    goto :goto_59

    :catch_58
    move-exception v0

    :goto_59
    :try_start_59
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_NO_OVERLAP:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_64
    .catch Ljava/lang/NoSuchFieldError; {:try_start_59 .. :try_end_64} :catch_65

    goto :goto_66

    :catch_65
    move-exception v0

    :goto_66
    :try_start_66
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_SLIDE:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_71
    .catch Ljava/lang/NoSuchFieldError; {:try_start_66 .. :try_end_71} :catch_72

    goto :goto_73

    :catch_72
    move-exception v0

    :goto_73
    :try_start_73
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_SWIPE_TOO_LONG:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_7e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_73 .. :try_end_7e} :catch_7f

    goto :goto_80

    :catch_7f
    move-exception v0

    :goto_80
    :try_start_80
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_SWIPE_PARALLEL:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_8b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_80 .. :try_end_8b} :catch_8c

    goto :goto_8d

    :catch_8c
    move-exception v0

    :goto_8d
    :try_start_8d
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_TOO_MANY_ATTEMPTS:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_99
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8d .. :try_end_99} :catch_9a

    goto :goto_9b

    :catch_9a
    move-exception v0

    :goto_9b
    :try_start_9b
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_STATUS_ENROLL_OTHER:Lcom/fingerprints/extension/util/FpcError$Error;

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_a7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9b .. :try_end_a7} :catch_a8

    goto :goto_a9

    :catch_a8
    move-exception v0

    :goto_a9
    return-void
.end method
