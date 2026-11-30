.class Lcom/android/server/BatteryService$27;
.super Landroid/content/BroadcastReceiver;
.source "BatteryService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/BatteryService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/BatteryService;


# direct methods
.method constructor <init>(Lcom/android/server/BatteryService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/BatteryService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3332
    iput-object p1, p0, Lcom/android/server/BatteryService$27;->this$0:Lcom/android/server/BatteryService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 3335
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    sparse-switch v1, :sswitch_data_34

    :cond_d
    goto :goto_22

    :sswitch_e
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    move v0, v3

    goto :goto_23

    :sswitch_18
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    move v0, v2

    goto :goto_23

    :goto_22
    const/4 v0, -0x1

    :goto_23
    packed-switch v0, :pswitch_data_3e

    goto :goto_33

    .line 3340
    :pswitch_27
    iget-object v0, p0, Lcom/android/server/BatteryService$27;->this$0:Lcom/android/server/BatteryService;

    invoke-static {v0, v3}, Lcom/android/server/BatteryService;->-$$Nest$monInteractiveStateChanged(Lcom/android/server/BatteryService;Z)V

    goto :goto_33

    .line 3337
    :pswitch_2d
    iget-object v0, p0, Lcom/android/server/BatteryService$27;->this$0:Lcom/android/server/BatteryService;

    invoke-static {v0, v2}, Lcom/android/server/BatteryService;->-$$Nest$monInteractiveStateChanged(Lcom/android/server/BatteryService;Z)V

    .line 3338
    nop

    .line 3343
    :goto_33
    return-void

    :sswitch_data_34
    .sparse-switch
        -0x7ed8ea7f -> :sswitch_18
        -0x56ac2893 -> :sswitch_e
    .end sparse-switch

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_27
    .end packed-switch
.end method
