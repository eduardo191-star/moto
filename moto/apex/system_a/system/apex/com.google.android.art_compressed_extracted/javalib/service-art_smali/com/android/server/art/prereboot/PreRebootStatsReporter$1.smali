.class abstract synthetic Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;
.super Ljava/lang/Object;
.source "PreRebootStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/prereboot/PreRebootStatsReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$android$server$art$proto$PreRebootStats$FailureReason:[I

.field static final synthetic $SwitchMap$com$android$server$art$proto$PreRebootStats$JobType:[I

.field static final synthetic $SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 316
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->values()[Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$FailureReason:[I

    const/4 v1, 0x1

    :try_start_a
    sget-object v2, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UNSPECIFIED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_12} :catch_12

    :catch_12
    const/4 v0, 0x2

    :try_start_13
    sget-object v2, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$FailureReason:[I

    sget-object v3, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UPDATE_ENGINE:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1d} :catch_1d

    :catch_1d
    const/4 v2, 0x3

    :try_start_1e
    sget-object v3, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$FailureReason:[I

    sget-object v4, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CHROOT_SETUP:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    const/4 v3, 0x4

    :try_start_29
    sget-object v4, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$FailureReason:[I

    sget-object v5, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CLASS_LOADER:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_33} :catch_33

    .line 305
    :catch_33
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$JobType;->values()[Lcom/android/server/art/proto/PreRebootStats$JobType;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$JobType:[I

    :try_start_3c
    sget-object v5, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$JobType;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3c .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v4, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$JobType:[I

    sget-object v5, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_OTA:Lcom/android/server/art/proto/PreRebootStats$JobType;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v0, v4, v5
    :try_end_4e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4e} :catch_4e

    :catch_4e
    :try_start_4e
    sget-object v4, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$JobType:[I

    sget-object v5, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_MAINLINE:Lcom/android/server/art/proto/PreRebootStats$JobType;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v2, v4, v5
    :try_end_58
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4e .. :try_end_58} :catch_58

    .line 284
    :catch_58
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$Status;->values()[Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    :try_start_61
    sget-object v5, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_61 .. :try_end_69} :catch_69

    :catch_69
    :try_start_69
    sget-object v1, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v4, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_SCHEDULED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v0, v1, v4
    :try_end_73
    .catch Ljava/lang/NoSuchFieldError; {:try_start_69 .. :try_end_73} :catch_73

    :catch_73
    :try_start_73
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_STARTED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_7d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_73 .. :try_end_7d} :catch_7d

    :catch_7d
    :try_start_7d
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_87
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7d .. :try_end_87} :catch_87

    :catch_87
    :try_start_87
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_92
    .catch Ljava/lang/NoSuchFieldError; {:try_start_87 .. :try_end_92} :catch_92

    :catch_92
    :try_start_92
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_CANCELLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_9d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_92 .. :try_end_9d} :catch_9d

    :catch_9d
    :try_start_9d
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_a8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9d .. :try_end_a8} :catch_a8

    :catch_a8
    :try_start_a8
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_b4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a8 .. :try_end_b4} :catch_b4

    :catch_b4
    :try_start_b4
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_JOB_SCHEDULER:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_c0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b4 .. :try_end_c0} :catch_c0

    :catch_c0
    return-void
.end method
