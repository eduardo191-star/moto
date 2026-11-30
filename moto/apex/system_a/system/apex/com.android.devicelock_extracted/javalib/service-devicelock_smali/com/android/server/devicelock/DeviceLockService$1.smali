.class Lcom/android/server/devicelock/DeviceLockService$1;
.super Landroid/content/BroadcastReceiver;
.source "DeviceLockService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/devicelock/DeviceLockService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockService;


# direct methods
.method constructor <init>(Lcom/android/server/devicelock/DeviceLockService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/devicelock/DeviceLockService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockService$1;->this$0:Lcom/android/server/devicelock/DeviceLockService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 113
    const-string v0, "android.intent.action.USER_ADDED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 114
    const-string v0, "android.intent.extra.user_handle"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 115
    .local v0, "userId":I
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 116
    .local v1, "userHandle":Landroid/os/UserHandle;
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockService$1;->this$0:Lcom/android/server/devicelock/DeviceLockService;

    invoke-static {v2, v1}, Lcom/android/server/devicelock/DeviceLockService;->-$$Nest$misUserSupported(Lcom/android/server/devicelock/DeviceLockService;Landroid/os/UserHandle;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 117
    return-void

    .line 119
    :cond_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onUserAdded: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DeviceLockService"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockService$1;->this$0:Lcom/android/server/devicelock/DeviceLockService;

    invoke-static {v2}, Lcom/android/server/devicelock/DeviceLockService;->-$$Nest$fgetmImpl(Lcom/android/server/devicelock/DeviceLockService;)Lcom/android/server/devicelock/DeviceLockServiceImpl;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->onUserAdded(Landroid/os/UserHandle;)V

    .line 122
    .end local v0    # "userId":I
    .end local v1    # "userHandle":Landroid/os/UserHandle;
    :cond_41
    return-void
.end method
