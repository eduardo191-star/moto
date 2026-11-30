.class Landroid/os/profiling/ProfilingService$3;
.super Ljava/lang/Object;
.source "ProfilingService.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Landroid/os/profiling/ProfilingService;


# direct methods
.method constructor <init>(Landroid/os/profiling/ProfilingService;)V
    .registers 2

    .line 236
    iput-object p1, p0, Landroid/os/profiling/ProfilingService$3;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 239
    iget-object p0, p0, Landroid/os/profiling/ProfilingService$3;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-static {p0}, Landroid/os/profiling/ProfilingService;->-$$Nest$mmaybeCleanupTemporaryDirectory(Landroid/os/profiling/ProfilingService;)V

    return-void
.end method
