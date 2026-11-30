.class Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;
.super Landroid/os/Handler;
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

    .line 178
    iput-object p1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 181
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mgetCiIndex(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Landroid/os/Message;)Ljava/lang/Integer;

    move-result-object v0

    .line 183
    .local v0, "index":Ljava/lang/Integer;
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_b4

    .line 216
    :pswitch_c
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_b2

    .line 208
    :pswitch_11
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmLockUpdate(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 209
    :try_start_18
    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetnewSmlDt(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)[I

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aget v4, v4, v5

    iget-object v5, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetnewSmlInfo(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)[I

    move-result-object v5

    aget v2, v5, v2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v3, v4, v2, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mupdateNewSmlInfo(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;III)V

    .line 210
    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mresetSimMountChangeState(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;I)V

    .line 211
    monitor-exit v1

    .line 212
    goto :goto_b2

    .line 211
    :catchall_40
    move-exception v2

    monitor-exit v1
    :try_end_42
    .catchall {:try_start_18 .. :try_end_42} :catchall_40

    throw v2

    .line 203
    :pswitch_43
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->onMultiSimConfigChanged()V

    .line 204
    goto :goto_b2

    .line 186
    :pswitch_49
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleMessage : <EVENT_RADIO_UNAVAILABLE> SIM"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Ljava/lang/String;)V

    .line 187
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmIsUpdateAvailable(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)[Z

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    aput-boolean v3, v1, v2

    .line 190
    sget-boolean v1, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_COMMON:Z

    if-eqz v1, :cond_b2

    .line 191
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_b2

    .line 192
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mdropBoxModemPanic(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V

    goto :goto_b2

    .line 198
    :pswitch_83
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleMessage : <EVENT_RADIO_AVAILABLE> SIM"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Ljava/lang/String;)V

    .line 199
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$fgetmIsUpdateAvailable(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)[Z

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput-boolean v2, v1, v3

    .line 200
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;->this$0:Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->-$$Nest$mupdateSubscriptionForRadioAvailable(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V

    .line 201
    nop

    .line 218
    :cond_b2
    :goto_b2
    return-void

    nop

    :pswitch_data_b4
    .packed-switch 0x65
        :pswitch_83
        :pswitch_49
        :pswitch_43
        :pswitch_c
        :pswitch_c
        :pswitch_11
    .end packed-switch
.end method
