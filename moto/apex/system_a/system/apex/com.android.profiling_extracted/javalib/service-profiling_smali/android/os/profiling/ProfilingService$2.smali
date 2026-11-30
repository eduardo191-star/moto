.class Landroid/os/profiling/ProfilingService$2;
.super Ljava/lang/Object;
.source "ProfilingService.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# instance fields
.field final synthetic this$0:Landroid/os/profiling/ProfilingService;


# direct methods
.method constructor <init>(Landroid/os/profiling/ProfilingService;)V
    .registers 2

    .line 195
    iput-object p1, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 6

    .line 198
    iget-object v0, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-static {v0}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmLock(Landroid/os/profiling/ProfilingService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 199
    :try_start_7
    iget-object v1, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-static {v1}, Landroid/os/profiling/ProfilingService;->-$$Nest$mgetRateLimiter(Landroid/os/profiling/ProfilingService;)Landroid/os/profiling/RateLimiter;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/os/profiling/RateLimiter;->maybeUpdateConfigs(Landroid/provider/DeviceConfig$Properties;)V

    .line 200
    invoke-static {p1}, Landroid/os/profiling/Configs;->maybeUpdateConfigs(Landroid/provider/DeviceConfig$Properties;)V

    .line 202
    iget-object v1, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    const-string v2, "perfetto_destroy_timeout_ms"

    invoke-static {v1}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmPerfettoDestroyTimeoutMs(Landroid/os/profiling/ProfilingService;)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Landroid/os/profiling/ProfilingService;->-$$Nest$fputmPerfettoDestroyTimeoutMs(Landroid/os/profiling/ProfilingService;I)V

    .line 206
    iget-object v1, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    const-string v2, "max_result_redelivery_count"

    invoke-static {v1}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmMaxResultRedeliveryCount(Landroid/os/profiling/ProfilingService;)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Landroid/os/profiling/ProfilingService;->-$$Nest$fputmMaxResultRedeliveryCount(Landroid/os/profiling/ProfilingService;I)V

    .line 210
    iget-object v1, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    const-string v2, "profiling_recheck_delay_ms"

    invoke-static {v1}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmProfilingRecheckDelayMs(Landroid/os/profiling/ProfilingService;)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Landroid/os/profiling/ProfilingService;->-$$Nest$fputmProfilingRecheckDelayMs(Landroid/os/profiling/ProfilingService;I)V

    .line 214
    iget-object v1, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    const-string v2, "clear_temporary_directory_frequency_ms"

    invoke-static {v1}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmClearTemporaryDirectoryFrequencyMs(Landroid/os/profiling/ProfilingService;)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Landroid/os/profiling/ProfilingService;->-$$Nest$fputmClearTemporaryDirectoryFrequencyMs(Landroid/os/profiling/ProfilingService;I)V

    .line 223
    iget-object v1, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    const-string v2, "redaction_check_frequency_ms"

    invoke-static {v1}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmRedactionCheckFrequencyMs(Landroid/os/profiling/ProfilingService;)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Landroid/os/profiling/ProfilingService;->-$$Nest$fputmRedactionCheckFrequencyMs(Landroid/os/profiling/ProfilingService;I)V

    .line 227
    iget-object p0, p0, Landroid/os/profiling/ProfilingService$2;->this$0:Landroid/os/profiling/ProfilingService;

    const-string v1, "redaction_max_runtime_allotted_ms"

    invoke-static {p0}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmRedactionMaxRuntimeAllottedMs(Landroid/os/profiling/ProfilingService;)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p0, p1}, Landroid/os/profiling/ProfilingService;->-$$Nest$fputmRedactionMaxRuntimeAllottedMs(Landroid/os/profiling/ProfilingService;I)V

    .line 230
    monitor-exit v0

    return-void

    :catchall_6f
    move-exception p0

    monitor-exit v0
    :try_end_71
    .catchall {:try_start_7 .. :try_end_71} :catchall_6f

    throw p0
.end method
