.class Landroid/os/profiling/ProfilingService$1;
.super Ljava/lang/Object;
.source "ProfilingService.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# instance fields
.field final synthetic this$0:Landroid/os/profiling/ProfilingService;


# direct methods
.method constructor <init>(Landroid/os/profiling/ProfilingService;)V
    .registers 2

    .line 182
    iput-object p1, p0, Landroid/os/profiling/ProfilingService$1;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 6

    .line 185
    iget-object v0, p0, Landroid/os/profiling/ProfilingService$1;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-static {v0}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmLock(Landroid/os/profiling/ProfilingService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 186
    :try_start_7
    iget-object v1, p0, Landroid/os/profiling/ProfilingService$1;->this$0:Landroid/os/profiling/ProfilingService;

    const-string v2, "delete_unredacted_trace.disabled"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v1, v2}, Landroid/os/profiling/ProfilingService;->-$$Nest$fputmKeepUnredactedTrace(Landroid/os/profiling/ProfilingService;Z)V

    .line 188
    iget-object p0, p0, Landroid/os/profiling/ProfilingService$1;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-static {p0}, Landroid/os/profiling/ProfilingService;->-$$Nest$mgetRateLimiter(Landroid/os/profiling/ProfilingService;)Landroid/os/profiling/RateLimiter;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/os/profiling/RateLimiter;->maybeUpdateRateLimiterDisabled(Landroid/provider/DeviceConfig$Properties;)V

    .line 189
    monitor-exit v0

    return-void

    :catchall_1e
    move-exception p0

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_7 .. :try_end_20} :catchall_1e

    throw p0
.end method
