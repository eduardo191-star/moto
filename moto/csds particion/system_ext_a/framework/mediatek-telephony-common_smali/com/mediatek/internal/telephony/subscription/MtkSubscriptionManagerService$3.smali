.class Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;
.super Landroid/content/BroadcastReceiver;
.source "MtkSubscriptionManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 412
    iput-object p1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 415
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 416
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive, Action: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Ljava/lang/String;)V

    .line 418
    const-string v1, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_7a

    .line 419
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_7a

    .line 427
    :cond_2e
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 428
    const-string v1, "ss"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 429
    .local v1, "stateExtra":Ljava/lang/String;
    const-string v3, "LOADED"

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_79

    .line 432
    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmSubscriptionManager(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Landroid/telephony/SubscriptionManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionIdList()[I

    move-result-object v3

    .line 433
    .local v3, "subIdLists":[I
    array-length v4, v3

    :goto_4f
    if-ge v2, v4, :cond_79

    aget v5, v3, v2

    .line 436
    .local v5, "subId":I
    iget-object v6, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v6, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mupdateSubNameFogo(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;I)V

    .line 433
    .end local v5    # "subId":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_4f

    .line 442
    .end local v1    # "stateExtra":Ljava/lang/String;
    .end local v3    # "subIdLists":[I
    :cond_5b
    const-string v1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 443
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fputmIsShutDown(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Z)V

    .line 445
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmContext(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "for_dsds_pop_set_flag"

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_92

    .line 442
    :cond_79
    goto :goto_92

    .line 420
    :cond_7a
    :goto_7a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmSubscriptionManager(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Landroid/telephony/SubscriptionManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionIdList()[I

    move-result-object v1

    .line 421
    .local v1, "subIdList":[I
    array-length v3, v1

    :goto_85
    if-ge v2, v3, :cond_91

    aget v4, v1, v2

    .line 424
    .local v4, "subId":I
    iget-object v5, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v5, v4}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mupdateSubNameFogo(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;I)V

    .line 421
    .end local v4    # "subId":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_85

    .line 427
    .end local v1    # "subIdList":[I
    :cond_91
    nop

    .line 450
    :goto_92
    return-void
.end method
