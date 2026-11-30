.class public Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;
.super Lcom/android/internal/telephony/RIL$RilHandler;
.source "MtkRIL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkRIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MtkRilHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkRIL;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 325
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/RIL$RilHandler;-><init>(Lcom/android/internal/telephony/RIL;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 328
    iget v0, p1, Landroid/os/Message;->what:I

    const-wide/16 v1, 0x3e8

    const/4 v3, 0x0

    .line 381
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 328
    sparse-switch v0, :sswitch_data_1f2

    .line 400
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RIL$RilHandler;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_1f0

    .line 377
    :sswitch_11
    sget-boolean v0, Lcom/android/internal/telephony/util/TelephonyUtils;->IS_USER:Z

    if-nez v0, :cond_1f0

    .line 378
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$900(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    const/16 v1, 0x3f1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RIL$RilHandler;->removeMessages(I)V

    .line 379
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getRadioState()I

    move-result v0

    .line 380
    .local v0, "radioState":I
    const/4 v1, 0x2

    if-ne v0, v1, :cond_87

    .line 381
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mHalVersion:Ljava/util/Map;
    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->access$1000(Lcom/mediatek/internal/telephony/MtkRIL;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/HalVersion;

    sget-object v2, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_2_0:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v1

    if-eqz v1, :cond_65

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 382
    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$misRildReady(Lcom/mediatek/internal/telephony/MtkRIL;)Z

    move-result v1

    if-eqz v1, :cond_65

    .line 383
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "Radio unavailable 2 mins after reset. reset proxy."

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLoge(Ljava/lang/String;)V

    .line 384
    const/4 v1, 0x0

    .local v1, "service":I
    :goto_4d
    const/4 v2, 0x7

    if-gt v1, v2, :cond_58

    .line 386
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->resetProxyAndRequestList(I)V

    .line 385
    add-int/lit8 v1, v1, 0x1

    goto :goto_4d

    .line 388
    .end local v1    # "service":I
    :cond_58
    const/4 v1, 0x0

    .line 389
    .restart local v1    # "service":I
    :goto_59
    const/4 v2, 0x6

    if-gt v1, v2, :cond_64

    .line 390
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->resetMtkProxyAndRequestList(I)V

    .line 389
    add-int/lit8 v1, v1, 0x1

    goto :goto_59

    .end local v1    # "service":I
    :cond_64
    goto :goto_87

    .line 393
    :cond_65
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isRildReady() == false or HIDL version: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 394
    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mHalVersion:Ljava/util/Map;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->access$1100(Lcom/mediatek/internal/telephony/MtkRIL;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 393
    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLoge(Ljava/lang/String;)V

    .line 397
    .end local v0    # "radioState":I
    :cond_87
    :goto_87
    goto/16 :goto_1f0

    .line 366
    :sswitch_89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v3, "handleMessage: EVENT_MTKRADIO_RETRY_GET_SERVICE"

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLogi(Ljava/lang/String;)V

    .line 367
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$600(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    const/16 v3, 0x3f0

    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/RIL$RilHandler;->removeMessages(I)V

    .line 368
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$misRildReady(Lcom/mediatek/internal/telephony/MtkRIL;)Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 369
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$mgetAllRadioServices(Lcom/mediatek/internal/telephony/MtkRIL;)V

    goto/16 :goto_1f0

    .line 371
    :cond_aa
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$800(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 372
    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkRIL;->access$700(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/android/internal/telephony/RIL$RilHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 371
    invoke-virtual {v0, v3, v1, v2}, Lcom/android/internal/telephony/RIL$RilHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 375
    goto/16 :goto_1f0

    .line 356
    :sswitch_bf
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 357
    .local v0, "mtkAidlService":I
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/atomic/AtomicLong;

    .line 358
    .local v1, "obj":Ljava/util/concurrent/atomic/AtomicLong;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleMessage: EVENT_MTKRADIOEX_AIDL_PROXY_DEAD cookie = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", service = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 359
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$smmtkServiceToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", cookie = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v4

    .line 360
    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 358
    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLogi(Ljava/lang/String;)V

    .line 361
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1f0

    .line 362
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->resetMtkProxyAndRequestList(I)V

    goto/16 :goto_1f0

    .line 340
    .end local v0    # "mtkAidlService":I
    .end local v1    # "obj":Ljava/util/concurrent/atomic/AtomicLong;
    :sswitch_120
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleMessage: EVENT_MTKRADIOEX_PROXY_DEAD cookie = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mMtkServiceCookies = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v5

    .line 341
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 340
    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLogi(Ljava/lang/String;)V

    .line 342
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-nez v0, :cond_1f0

    .line 343
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRadioProxy:Landroid/hardware/radio/V1_0/IRadio;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$200(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/hardware/radio/V1_0/IRadio;

    move-result-object v0

    if-nez v0, :cond_1ac

    .line 344
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v4, "handleMessage: wait for getting mRadioProxy"

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLogi(Ljava/lang/String;)V

    .line 345
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$300(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    const/16 v4, 0x3ee

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/RIL$RilHandler;->removeMessages(I)V

    .line 346
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$500(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 347
    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkRIL;->access$400(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v6

    .line 348
    invoke-virtual {v6, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 347
    invoke-virtual {v5, v4, v3}, Lcom/android/internal/telephony/RIL$RilHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 346
    invoke-virtual {v0, v3, v1, v2}, Lcom/android/internal/telephony/RIL$RilHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1f0

    .line 351
    :cond_1ac
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->resetMtkProxyAndRequestList(I)V

    goto :goto_1f0

    .line 330
    :sswitch_1b2
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 331
    .local v0, "aidlService":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mHalVersion:Ljava/util/Map;
    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->access$000(Lcom/mediatek/internal/telephony/MtkRIL;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/HalVersion;

    sget-object v2, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_2_0:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v1

    if-eqz v1, :cond_1ec

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 332
    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mHalVersion:Ljava/util/Map;
    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->access$100(Lcom/mediatek/internal/telephony/MtkRIL;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/HalVersion;

    sget-object v2, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/HalVersion;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ec

    .line 334
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRilHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "Ignore EVENT_AIDL_PROXY_DEAD for HIDL version."

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLogi(Ljava/lang/String;)V

    goto :goto_1f0

    .line 336
    :cond_1ec
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RIL$RilHandler;->handleMessage(Landroid/os/Message;)V

    .line 338
    nop

    .line 403
    .end local v0    # "aidlService":I
    :cond_1f0
    :goto_1f0
    return-void

    nop

    :sswitch_data_1f2
    .sparse-switch
        0x7 -> :sswitch_1b2
        0x3ee -> :sswitch_120
        0x3ef -> :sswitch_bf
        0x3f0 -> :sswitch_89
        0x3f1 -> :sswitch_11
    .end sparse-switch
.end method
