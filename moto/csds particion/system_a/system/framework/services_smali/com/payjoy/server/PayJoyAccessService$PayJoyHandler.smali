.class public Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;
.super Landroid/os/Handler;
.source "PayJoyAccessService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/server/PayJoyAccessService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "PayJoyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/payjoy/server/PayJoyAccessService;


# direct methods
.method constructor <init>(Lcom/payjoy/server/PayJoyAccessService;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/payjoy/server/PayJoyAccessService;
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

    .line 90
    iput-object p1, p0, Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 94
    const-string v0, "PayJoyAccessService"

    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_54

    .line 110
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 112
    return-void

    .line 97
    :pswitch_b
    :try_start_b
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 98
    .local v1, "packageName":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "new package going to top "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 100
    .local v2, "bcIntent":Landroid/content/Intent;
    const-string v3, "com.payjoy.server.am.PAYJOY"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    const/high16 v3, 0x1000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 102
    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 103
    const-string v3, "packageName"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 104
    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v3}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v3

    sget-object v4, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    const-string v5, "com.payjoy.permission.ACCESS"

    invoke-virtual {v3, v2, v4, v5}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_49} :catch_4a

    .line 107
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v2    # "bcIntent":Landroid/content/Intent;
    goto :goto_52

    .line 105
    :catch_4a
    move-exception v1

    .line 106
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_52
    return-void

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_b
    .end packed-switch
.end method
