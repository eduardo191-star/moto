.class Lcom/android/server/compos/IsolatedCompilationJobService$1;
.super Ljava/lang/Thread;
.source "IsolatedCompilationJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/compos/IsolatedCompilationJobService;->onStartJob(Landroid/app/job/JobParameters;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/compos/IsolatedCompilationJobService;

.field final synthetic val$metrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

.field final synthetic val$newJob:Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

.field final synthetic val$params:Landroid/app/job/JobParameters;


# direct methods
.method constructor <init>(Lcom/android/server/compos/IsolatedCompilationJobService;Ljava/lang/String;Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;Lcom/android/server/compos/IsolatedCompilationMetrics;Landroid/app/job/JobParameters;)V
    .registers 6
    .param p1, "this$0"    # Lcom/android/server/compos/IsolatedCompilationJobService;
    .param p2, "arg0"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 101
    iput-object p1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->this$0:Lcom/android/server/compos/IsolatedCompilationJobService;

    iput-object p3, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->val$newJob:Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

    iput-object p4, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->val$metrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

    iput-object p5, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->val$params:Landroid/app/job/JobParameters;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 105
    :try_start_0
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->val$newJob:Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

    invoke-virtual {v0}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->start()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_6

    .line 112
    goto :goto_2d

    .line 106
    :catch_6
    move-exception v0

    .line 107
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationJobService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Starting CompilationJob failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->val$metrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/android/server/compos/IsolatedCompilationMetrics;->onCompilationEnded(I)V

    .line 109
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->this$0:Lcom/android/server/compos/IsolatedCompilationJobService;

    invoke-static {v1}, Lcom/android/server/compos/IsolatedCompilationJobService;->-$$Nest$fgetmCurrentJob(Lcom/android/server/compos/IsolatedCompilationJobService;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 110
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->val$newJob:Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

    invoke-virtual {v1}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->stop()V

    .line 111
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->this$0:Lcom/android/server/compos/IsolatedCompilationJobService;

    iget-object v2, p0, Lcom/android/server/compos/IsolatedCompilationJobService$1;->val$params:Landroid/app/job/JobParameters;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/android/server/compos/IsolatedCompilationJobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 113
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_2d
    return-void
.end method
