.class Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl$1;
.super Landroid/content/BroadcastReceiver;
.source "NetworkPolicyServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->onScreenStateChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;


# direct methods
.method constructor <init>(Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl$1;->this$0:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 121
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 122
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 123
    const-string v1, "onScreenStateChanged screen on"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 124
    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl$1;->this$0:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->-$$Nest$fgetmContext(Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->notifyScreenState(Z)V

    goto :goto_3b

    .line 125
    :cond_20
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 126
    const-string v1, "onScreenStateChanged screen off"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 127
    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl$1;->this$0:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->-$$Nest$fgetmContext(Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->notifyScreenState(Z)V

    .line 129
    :cond_3b
    :goto_3b
    return-void
.end method
