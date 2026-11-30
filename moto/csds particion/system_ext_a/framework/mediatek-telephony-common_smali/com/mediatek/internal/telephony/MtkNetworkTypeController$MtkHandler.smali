.class Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;
.super Landroid/os/Handler;
.source "MtkNetworkTypeController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkNetworkTypeController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MtkHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;-><init>(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: msg = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkNetworkTypeController"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_98

    goto/16 :goto_97

    .line 181
    :pswitch_21
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 182
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_90

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_2e

    goto :goto_90

    .line 185
    :cond_2e
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 186
    .local v2, "info":[I
    array-length v3, v2

    const/4 v4, 0x3

    if-eq v3, v4, :cond_54

    array-length v3, v2

    const/4 v4, 0x4

    if-eq v3, v4, :cond_54

    .line 187
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_5G_ICON_INFO_CHANGED data size wrong: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->loge(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->access$100(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;Ljava/lang/String;)V

    .line 188
    return-void

    .line 190
    :cond_54
    const/4 v3, 0x0

    aget v3, v2, v3

    .line 191
    .local v3, "display":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_5G_ICON_INFO_CHANGED: new= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", oldDisplay = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->-$$Nest$fgetmDisplayNrAdvanced(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->-$$Nest$fgetmDisplayNrAdvanced(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;)I

    move-result v1

    if-eq v3, v1, :cond_8f

    .line 194
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->-$$Nest$fputmDisplayNrAdvanced(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;I)V

    .line 195
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    # invokes: Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->updateOverrideNetworkType()V
    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->access$200(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;)V

    .line 198
    .end local v2    # "info":[I
    .end local v3    # "display":I
    :cond_8f
    goto :goto_97

    .line 183
    :cond_90
    :goto_90
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    const-string v2, "EVENT_5G_ICON_INFO_CHANGED exception"

    # invokes: Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->loge(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->access$000(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;Ljava/lang/String;)V

    .line 202
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :goto_97
    return-void

    :pswitch_data_98
    .packed-switch 0x64
        :pswitch_21
    .end packed-switch
.end method
