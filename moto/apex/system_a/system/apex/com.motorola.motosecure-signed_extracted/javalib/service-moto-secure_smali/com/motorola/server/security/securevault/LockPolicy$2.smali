.class Lcom/motorola/server/security/securevault/LockPolicy$2;
.super Landroid/app/TaskStackListener;
.source "LockPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/LockPolicy;


# direct methods
.method public static synthetic $r8$lambda$-Bu_fwujNqZCpStBagV4um2rh5Y(Lcom/motorola/server/security/securevault/LockPolicy$2;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy$2;->lambda$onTaskStackChanged$0()V

    return-void
.end method

.method constructor <init>(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 2

    .line 89
    iput-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-direct {p0}, Landroid/app/TaskStackListener;-><init>()V

    return-void
.end method

.method private synthetic lambda$onTaskStackChanged$0()V
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$monTaskStackUpdated(Lcom/motorola/server/security/securevault/LockPolicy;)V

    return-void
.end method


# virtual methods
.method public onTaskDisplayChanged(II)V
    .registers 4

    .line 106
    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {v0}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fgetmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {v0}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fgetmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v0

    iget v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    if-ne v0, p1, :cond_1a

    if-eqz p2, :cond_1a

    .line 107
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fputmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;Landroid/app/ActivityManager$RunningTaskInfo;)V

    :cond_1a
    return-void
.end method

.method public onTaskFocusChanged(IZ)V
    .registers 4

    .line 99
    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {v0}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fgetmReadyForState(Lcom/motorola/server/security/securevault/LockPolicy;)Z

    move-result v0

    if-nez v0, :cond_22

    if-eqz p2, :cond_22

    iget-object p2, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {p2}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fgetmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p2

    if-eqz p2, :cond_22

    iget-object p2, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {p2}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fgetmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p2

    iget p2, p2, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    if-eq p2, p1, :cond_22

    .line 100
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fputmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;Landroid/app/ActivityManager$RunningTaskInfo;)V

    :cond_22
    return-void
.end method

.method public onTaskMovedToFront(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .registers 3

    if-eqz p1, :cond_b

    .line 113
    iget v0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->displayId:I

    if-nez v0, :cond_b

    .line 114
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fputmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;Landroid/app/ActivityManager$RunningTaskInfo;)V

    :cond_b
    return-void
.end method

.method public onTaskStackChanged()V
    .registers 5

    .line 92
    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$2;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/motorola/server/security/securevault/LockPolicy$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/motorola/server/security/securevault/LockPolicy$2$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/LockPolicy$2;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
