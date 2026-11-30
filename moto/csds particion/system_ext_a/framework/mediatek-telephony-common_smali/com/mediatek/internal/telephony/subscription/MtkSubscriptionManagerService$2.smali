.class Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;
.super Ljava/lang/Object;
.source "MtkSubscriptionManagerService.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 316
    iput-object p1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 5

    .line 318
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmReadIccIdCount(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fputmReadIccIdCount(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;I)V

    .line 319
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmReadIccIdCount(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)I

    move-result v0

    const/16 v1, 0xa

    if-gt v0, v1, :cond_34

    .line 320
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mcheckAllIccIdReady(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Z

    move-result v0

    if-nez v0, :cond_2f

    .line 321
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmMtkHandler(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmReadCurrentIccIdRunnable(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_34

    .line 323
    :cond_2f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mupdateSubscriptionInfoIfNeed(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V

    .line 326
    :cond_34
    :goto_34
    return-void
.end method
