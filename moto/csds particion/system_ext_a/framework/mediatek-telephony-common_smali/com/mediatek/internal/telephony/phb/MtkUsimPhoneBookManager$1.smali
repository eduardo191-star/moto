.class Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;
.super Landroid/os/Handler;
.source "MtkUsimPhoneBookManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 176
    iput-object p1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method private blacklist notifyPending(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;Ljava/lang/Object;)V
    .registers 5
    .param p1, "request"    # Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;
    .param p2, "result"    # Ljava/lang/Object;

    .line 209
    if-eqz p1, :cond_13

    .line 210
    monitor-enter p1

    .line 211
    :try_start_3
    iput-object p2, p1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;->mResult:Ljava/lang/Object;

    .line 212
    iget-object v0, p1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;->mStatus:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 213
    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 214
    monitor-exit p1

    goto :goto_13

    :catchall_10
    move-exception v0

    monitor-exit p1
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v0

    .line 216
    :cond_13
    :goto_13
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 179
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 180
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;

    .line 181
    .local v1, "request":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_a6

    goto/16 :goto_a5

    .line 183
    :pswitch_f
    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 185
    .local v2, "efid":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_GET_RECORDS_SIZE_DONE done, recNum:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->-$$Nest$fgetmReadEFLinerRecordSizeNum(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", ef_id:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->-$$Nest$mlogi(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;Ljava/lang/String;)V

    .line 188
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const-string v4, "MtkUsimPhoneBookManager"

    if-nez v3, :cond_7c

    .line 189
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [I

    .line 190
    .local v3, "recordSize":[I
    array-length v5, v3

    const/4 v6, 0x3

    if-ne v5, v6, :cond_63

    .line 191
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->-$$Nest$fgetmRecordSize(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)Landroid/util/SparseArray;

    move-result-object v4

    if-nez v4, :cond_59

    .line 192
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    new-instance v5, Landroid/util/SparseArray;

    invoke-direct {v5}, Landroid/util/SparseArray;-><init>()V

    invoke-static {v4, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->-$$Nest$fputmRecordSize(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;Landroid/util/SparseArray;)V

    .line 194
    :cond_59
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->-$$Nest$fgetmRecordSize(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)Landroid/util/SparseArray;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_7b

    .line 196
    :cond_63
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "get wrong record size format"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    .end local v3    # "recordSize":[I
    :goto_7b
    goto :goto_94

    .line 199
    :cond_7c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "get EF record size failed"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    :goto_94
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->-$$Nest$fgetmReadEFLinerRecordSizeNum(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)I

    move-result v3

    if-lez v3, :cond_a5

    .line 202
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->-$$Nest$fgetmRecordSize(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-direct {p0, v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;->notifyPending(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;Ljava/lang/Object;)V

    .line 206
    .end local v2    # "efid":I
    :cond_a5
    :goto_a5
    return-void

    :pswitch_data_a6
    .packed-switch 0x3e8
        :pswitch_f
    .end packed-switch
.end method
