.class Landroid/os/profiling/ProfilingService$6;
.super Ljava/lang/Object;
.source "ProfilingService.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Landroid/os/profiling/ProfilingService;

.field final synthetic val$session:Landroid/os/profiling/TracingSession;


# direct methods
.method constructor <init>(Landroid/os/profiling/ProfilingService;Landroid/os/profiling/TracingSession;)V
    .registers 3

    .line 1094
    iput-object p1, p0, Landroid/os/profiling/ProfilingService$6;->this$0:Landroid/os/profiling/ProfilingService;

    iput-object p2, p0, Landroid/os/profiling/ProfilingService$6;->val$session:Landroid/os/profiling/TracingSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1098
    iget-object v0, p0, Landroid/os/profiling/ProfilingService$6;->this$0:Landroid/os/profiling/ProfilingService;

    iget-object p0, p0, Landroid/os/profiling/ProfilingService$6;->val$session:Landroid/os/profiling/TracingSession;

    invoke-static {v0, p0}, Landroid/os/profiling/ProfilingService;->-$$Nest$mcheckRedactionStatus(Landroid/os/profiling/ProfilingService;Landroid/os/profiling/TracingSession;)V

    return-void
.end method
