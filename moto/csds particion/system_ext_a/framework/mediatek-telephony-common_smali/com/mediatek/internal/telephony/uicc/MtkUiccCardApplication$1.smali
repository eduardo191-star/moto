.class Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;
.super Landroid/os/Handler;
.source "MtkUiccCardApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 122
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 127
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mDestroyed:Z
    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->access$000(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 129
    const/16 v0, 0x65

    iget v1, p1, Landroid/os/Message;->what:I

    const-string v2, "["

    const-string v3, "Received message "

    if-ne v0, v1, :cond_52

    .line 130
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 131
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    .line 132
    .local v1, "response":Landroid/os/Message;
    invoke-static {v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v5}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v5

    iput-object v5, v4, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 134
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] while being destroyed. return exception."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLoge(Ljava/lang/String;)V

    .line 136
    const/4 v2, -0x1

    iput v2, v1, Landroid/os/Message;->arg1:I

    .line 137
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 138
    .end local v1    # "response":Landroid/os/Message;
    goto :goto_78

    .line 140
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :cond_52
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] while being destroyed. Ignoring."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLoge(Ljava/lang/String;)V

    .line 145
    :goto_78
    return-void

    .line 148
    :cond_79
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "MtkUiccCardApp"

    packed-switch v0, :pswitch_data_112

    .line 174
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown Event "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLoge(Ljava/lang/String;)V

    goto :goto_110

    .line 162
    :pswitch_9b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    const-string v2, "handleMessage (EVENT_CHANGE_NETWORK_LOCK)"

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLog(Ljava/lang/String;)V

    .line 163
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 164
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_c2

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error change network lock with exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :cond_c2
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    invoke-static {v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v1

    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    iput-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 170
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 171
    goto :goto_110

    .line 151
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_d6
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    const-string v2, "handleMessage (EVENT_QUERY_NETWORK_LOCK)"

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLog(Ljava/lang/String;)V

    .line 152
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 154
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_fd

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error query network lock with exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_fd
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 159
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 160
    nop

    .line 176
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :goto_110
    return-void

    nop

    :pswitch_data_112
    .packed-switch 0x65
        :pswitch_d6
        :pswitch_9b
    .end packed-switch
.end method
