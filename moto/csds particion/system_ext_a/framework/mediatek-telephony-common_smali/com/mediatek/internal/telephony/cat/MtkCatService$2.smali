.class Lcom/mediatek/internal/telephony/cat/MtkCatService$2;
.super Landroid/content/BroadcastReceiver;
.source "MtkCatService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/cat/MtkCatService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/cat/MtkCatService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/cat/MtkCatService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 280
    iput-object p1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService$2;->this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 283
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 284
    .local v0, "action":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CatServiceReceiver action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 285
    const-string v1, "com.mediatek.intent.action.IVSR_NOTIFY"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_55

    .line 286
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService$2;->this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;

    # getter for: Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I
    invoke-static {v1}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->access$100(Lcom/mediatek/internal/telephony/cat/MtkCatService;)I

    move-result v1

    const-string v2, "slot"

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-eq v1, v2, :cond_32

    .line 288
    return-void

    .line 291
    :cond_32
    const-string v1, "action"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 293
    .local v1, "ivsrAction":Ljava/lang/String;
    const-string v2, "start"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 294
    const-string v2, "[IVSR set IVSR flag"

    invoke-static {p0, v2}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 295
    iget-object v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService$2;->this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->-$$Nest$fputisIvsrBootUp(Lcom/mediatek/internal/telephony/cat/MtkCatService;Z)V

    .line 296
    iget-object v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService$2;->this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;

    const/16 v3, 0xe

    const-wide/32 v4, 0xea60

    invoke-virtual {v2, v3, v4, v5}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendEmptyMessageDelayed(IJ)Z

    .line 299
    .end local v1    # "ivsrAction":Ljava/lang/String;
    :cond_55
    return-void
.end method
