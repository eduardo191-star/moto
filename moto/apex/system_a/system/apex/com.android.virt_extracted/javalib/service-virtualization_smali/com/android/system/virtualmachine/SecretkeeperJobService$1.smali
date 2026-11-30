.class Lcom/android/system/virtualmachine/SecretkeeperJobService$1;
.super Ljava/lang/Thread;
.source "SecretkeeperJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/virtualmachine/SecretkeeperJobService;->onStartJob(Landroid/app/job/JobParameters;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService;

.field final synthetic val$job:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

.field final synthetic val$params:Landroid/app/job/JobParameters;


# direct methods
.method constructor <init>(Lcom/android/system/virtualmachine/SecretkeeperJobService;Ljava/lang/String;Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;Landroid/app/job/JobParameters;)V
    .registers 5
    .param p1, "this$0"    # Lcom/android/system/virtualmachine/SecretkeeperJobService;
    .param p2, "arg0"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;->this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService;

    iput-object p3, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;->val$job:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    iput-object p4, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;->val$params:Landroid/app/job/JobParameters;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;->val$job:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    invoke-virtual {v0}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->run()V

    .line 92
    invoke-static {}, Lcom/android/system/virtualmachine/SecretkeeperJobService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Job finished"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 95
    goto :goto_19

    .line 93
    :catch_f
    move-exception v0

    .line 94
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/android/system/virtualmachine/SecretkeeperJobService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Job failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_19
    invoke-static {}, Lcom/android/system/virtualmachine/SecretkeeperJobService;->-$$Nest$sfgetsJob()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 98
    iget-object v0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;->this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService;

    iget-object v1, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;->val$params:Landroid/app/job/JobParameters;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/system/virtualmachine/SecretkeeperJobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 99
    return-void
.end method
