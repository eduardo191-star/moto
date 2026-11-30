.class Lcom/motorola/server/policy/MotoAppLockController$1;
.super Landroid/os/Handler;
.source "MotoAppLockController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/motorola/server/policy/MotoAppLockController;-><init>(Landroid/content/Context;Lcom/android/server/wm/ActivityTaskManagerService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/motorola/server/policy/MotoAppLockController;


# direct methods
.method constructor <init>(Lcom/motorola/server/policy/MotoAppLockController;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/motorola/server/policy/MotoAppLockController;
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/motorola/server/policy/MotoAppLockController$1;->this$0:Lcom/motorola/server/policy/MotoAppLockController;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 122
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 123
    .local v0, "userId":I
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 124
    .local v1, "uid":I
    iget v2, p1, Landroid/os/Message;->what:I

    .line 125
    .local v2, "taskId":I
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 126
    .local v3, "pkgName":Ljava/lang/String;
    invoke-static {}, Lcom/motorola/server/policy/MotoAppLockController;->getInstance()Lcom/motorola/server/policy/MotoAppLockController;

    move-result-object v4

    invoke-virtual {v4, v0, v3}, Lcom/motorola/server/policy/MotoAppLockController;->interceptApp(ILjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 127
    invoke-static {}, Lcom/motorola/server/policy/MotoAppLockController;->getInstance()Lcom/motorola/server/policy/MotoAppLockController;

    move-result-object v4

    .line 128
    invoke-static {v4, v0, v1, v2, v3}, Lcom/motorola/server/policy/MotoAppLockController;->-$$Nest$mstartAppLockProtect(Lcom/motorola/server/policy/MotoAppLockController;IIILjava/lang/String;)V

    .line 131
    :cond_1b
    return-void
.end method
