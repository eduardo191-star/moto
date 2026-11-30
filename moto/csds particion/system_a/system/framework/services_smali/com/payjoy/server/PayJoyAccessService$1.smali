.class Lcom/payjoy/server/PayJoyAccessService$1;
.super Landroid/content/BroadcastReceiver;
.source "PayJoyAccessService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/server/PayJoyAccessService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/payjoy/server/PayJoyAccessService;


# direct methods
.method constructor <init>(Lcom/payjoy/server/PayJoyAccessService;)V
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

    .line 116
    iput-object p1, p0, Lcom/payjoy/server/PayJoyAccessService$1;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 119
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 120
    .local v0, "action":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 121
    .local v1, "data":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Intent data="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PayJoyAccessService"

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7e

    if-eqz v1, :cond_7e

    .line 123
    const-string v2, "com.payjoy.status"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_7e

    .line 124
    const-string v2, "android.intent.extra.REPLACING"

    const/4 v4, 0x0

    invoke-virtual {p2, v2, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 125
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PayJoy Main app updated. data="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    return-void

    .line 128
    :cond_4f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PayJoy Main app installed. data="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 130
    .local v2, "bcIntent":Landroid/content/Intent;
    const-string v3, "com.payjoy.server.PAYJOY_PACKAGE_ADDED"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 131
    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService$1;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v3}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v3

    new-instance v5, Landroid/os/UserHandle;

    invoke-direct {v5, v4}, Landroid/os/UserHandle;-><init>(I)V

    const-string v4, "com.payjoy.permission.ACCESS"

    invoke-virtual {v3, v2, v5, v4}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 133
    return-void

    .line 135
    .end local v2    # "bcIntent":Landroid/content/Intent;
    :cond_7e
    const-string v2, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a1

    .line 136
    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService$1;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v2}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v2

    .line 137
    const-string v4, "persistent_data_block"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/persistentdata/PersistentDataBlockManager;

    .line 138
    .local v2, "manager":Landroid/service/persistentdata/PersistentDataBlockManager;
    if-nez v2, :cond_9c

    .line 139
    const-string v4, "Cannot get persistent manager"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    return-void

    .line 142
    :cond_9c
    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService$1;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v3, v2}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$mpersistSystemCountryCodes(Lcom/payjoy/server/PayJoyAccessService;Landroid/service/persistentdata/PersistentDataBlockManager;)V

    .line 144
    .end local v2    # "manager":Landroid/service/persistentdata/PersistentDataBlockManager;
    :cond_a1
    return-void
.end method
