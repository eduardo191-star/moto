.class Landroid/os/profiling/ProfilingService$7;
.super Ljava/lang/Object;
.source "ProfilingService.java"

# interfaces
.implements Landroid/os/profiling/RateLimiter$HandlerCallback;


# instance fields
.field final synthetic this$0:Landroid/os/profiling/ProfilingService;


# direct methods
.method constructor <init>(Landroid/os/profiling/ProfilingService;)V
    .registers 2

    .line 1323
    iput-object p1, p0, Landroid/os/profiling/ProfilingService$7;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public obtainHandler()Landroid/os/Handler;
    .registers 1

    .line 1326
    iget-object p0, p0, Landroid/os/profiling/ProfilingService$7;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-static {p0}, Landroid/os/profiling/ProfilingService;->-$$Nest$mgetHandler(Landroid/os/profiling/ProfilingService;)Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method
