.class Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;
.super Landroid/os/Handler;
.source "IWlanNetworkService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;-><init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

.field final synthetic blacklist val$this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;Landroid/os/Looper;Lcom/mediatek/internal/telephony/IWlanNetworkService;)V
    .registers 4
    .param p1, "this$1"    # Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;
    .param p2, "arg0"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 122
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    iput-object p3, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->val$this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 9
    .param p1, "message"    # Landroid/os/Message;

    .line 125
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->-$$Nest$fgetmCallbackMap(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/NetworkServiceCallback;

    .line 128
    .local v0, "callback":Landroid/telephony/NetworkServiceCallback;
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_ac

    .line 157
    return-void

    .line 138
    :pswitch_12
    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->-$$Nest$fgetmWfcState(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;)I

    move-result v2

    .line 139
    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->-$$Nest$mcreateRegistrationState(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;I)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v1

    .line 140
    .local v1, "netState":Landroid/telephony/NetworkRegistrationInfo;
    const/4 v2, 0x0

    .line 143
    .local v2, "resultCode":I
    :try_start_1f
    iget-object v3, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    iget-object v3, v3, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Calling callback.onGetNetworkRegistrationStateComplete.resultCode = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", netState = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", slotid: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    .line 146
    invoke-virtual {v5}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->getSlotIndex()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 143
    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 148
    invoke-virtual {v0, v2, v1}, Landroid/telephony/NetworkServiceCallback;->onRequestNetworkRegistrationInfoComplete(ILandroid/telephony/NetworkRegistrationInfo;)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_56} :catch_57

    .line 152
    goto :goto_aa

    .line 150
    :catch_57
    move-exception v3

    .line 151
    .local v3, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    iget-object v4, v4, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 154
    .end local v3    # "e":Ljava/lang/Exception;
    goto :goto_aa

    .line 130
    .end local v1    # "netState":Landroid/telephony/NetworkRegistrationInfo;
    .end local v2    # "resultCode":I
    :pswitch_73
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 131
    .local v1, "state":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IWLAN_REGISTRATION_STATE_CHANGED, slotid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->getSlotIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", state: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 133
    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->-$$Nest$fputmWfcState(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;I)V

    .line 134
    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;->this$1:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->notifyNetworkRegistrationInfoChanged()V

    .line 135
    nop

    .line 159
    .end local v1    # "state":I
    :goto_aa
    return-void

    nop

    :pswitch_data_ac
    .packed-switch 0x1
        :pswitch_73
        :pswitch_12
    .end packed-switch
.end method
