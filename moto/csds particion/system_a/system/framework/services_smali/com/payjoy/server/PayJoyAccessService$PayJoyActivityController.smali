.class public Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;
.super Landroid/app/IActivityController$Stub;
.source "PayJoyAccessService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/server/PayJoyAccessService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PayJoyActivityController"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/payjoy/server/PayJoyAccessService;


# direct methods
.method public constructor <init>(Lcom/payjoy/server/PayJoyAccessService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/payjoy/server/PayJoyAccessService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 578
    iput-object p1, p0, Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-direct {p0}, Landroid/app/IActivityController$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public activityResuming(Ljava/lang/String;)Z
    .registers 5
    .param p1, "pkg"    # Ljava/lang/String;

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "activity resuming "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PayJoyAccessService"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    iget-object v0, v0, Lcom/payjoy/server/PayJoyAccessService;->mPayJoyHandler:Landroid/os/Handler;

    if-nez v0, :cond_1e

    .line 584
    const/4 v0, 0x0

    return v0

    .line 586
    :cond_1e
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    iget-object v0, v0, Lcom/payjoy/server/PayJoyAccessService;->mPayJoyHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 587
    .local v0, "msg":Landroid/os/Message;
    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    iget-object v2, v2, Lcom/payjoy/server/PayJoyAccessService;->mPayJoyHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 588
    return v1
.end method

.method public activityStarting(Landroid/content/Intent;Ljava/lang/String;)Z
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "pkg"    # Ljava/lang/String;

    .line 593
    const/4 v0, 0x1

    return v0
.end method

.method public appCrashed(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JLjava/lang/String;)Z
    .registers 9
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "pid"    # I
    .param p3, "shortMsg"    # Ljava/lang/String;
    .param p4, "longMsg"    # Ljava/lang/String;
    .param p5, "timeMillis"    # J
    .param p7, "stackTrace"    # Ljava/lang/String;

    .line 599
    const/4 v0, 0x1

    return v0
.end method

.method public appEarlyNotResponding(Ljava/lang/String;ILjava/lang/String;)I
    .registers 5
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "pid"    # I
    .param p3, "annotation"    # Ljava/lang/String;

    .line 604
    const/4 v0, 0x0

    return v0
.end method

.method public appNotResponding(Ljava/lang/String;ILjava/lang/String;)I
    .registers 5
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "pid"    # I
    .param p3, "processStats"    # Ljava/lang/String;

    .line 609
    const/4 v0, 0x0

    return v0
.end method

.method public systemNotResponding(Ljava/lang/String;)I
    .registers 3
    .param p1, "message"    # Ljava/lang/String;

    .line 614
    const/4 v0, -0x1

    return v0
.end method
