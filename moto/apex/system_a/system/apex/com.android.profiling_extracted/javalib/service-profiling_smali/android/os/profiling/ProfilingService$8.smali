.class abstract synthetic Landroid/os/profiling/ProfilingService$8;
.super Ljava/lang/Object;
.source "ProfilingService.java"


# static fields
.field static final synthetic $SwitchMap$android$os$profiling$TracingSession$TracingState:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1189
    invoke-static {}, Landroid/os/profiling/TracingSession$TracingState;->values()[Landroid/os/profiling/TracingSession$TracingState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Landroid/os/profiling/ProfilingService$8;->$SwitchMap$android$os$profiling$TracingSession$TracingState:[I

    :try_start_9
    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->NOT_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Landroid/os/profiling/ProfilingService$8;->$SwitchMap$android$os$profiling$TracingSession$TracingState:[I

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Landroid/os/profiling/ProfilingService$8;->$SwitchMap$android$os$profiling$TracingSession$TracingState:[I

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_FINISHED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Landroid/os/profiling/ProfilingService$8;->$SwitchMap$android$os$profiling$TracingSession$TracingState:[I

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->REDACTED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Landroid/os/profiling/ProfilingService$8;->$SwitchMap$android$os$profiling$TracingSession$TracingState:[I

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->COPIED_FILE:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Landroid/os/profiling/ProfilingService$8;->$SwitchMap$android$os$profiling$TracingSession$TracingState:[I

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->DISCARDED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method
