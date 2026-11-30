.class Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;
.super Ljava/lang/Object;
.source "UwbAdapter.java"

# interfaces
.implements Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/uwb/UwbAdapter;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V
    .registers 2

    .line 331
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/server/ranging/uwb/UwbAdapter-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V

    return-void
.end method

.method private static convertClosedReason(I)I
    .registers 2

    .line 0
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_10

    return v0

    :pswitch_5
    const/4 p0, 0x4

    return p0

    :pswitch_7
    const/4 p0, 0x5

    return p0

    :pswitch_9
    const/4 p0, 0x1

    return p0

    :pswitch_b
    const/4 p0, 0x2

    return p0

    :pswitch_d
    const/4 p0, 0x3

    return p0

    :pswitch_f
    return v0

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_f
        :pswitch_d
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private static convertDisconnectedReason(I)I
    .registers 3

    .line 0
    const/4 v0, 0x0

    if-eqz p0, :cond_12

    const/4 v1, 0x1

    if-eq p0, v1, :cond_11

    const/4 v1, 0x2

    if-eq p0, v1, :cond_f

    const/4 v1, 0x3

    if-eq p0, v1, :cond_d

    return v0

    :cond_d
    const/4 p0, 0x5

    return p0

    :cond_f
    const/4 p0, 0x4

    return p0

    :cond_11
    return v1

    :cond_12
    return v0
.end method

.method private static convertMeasurement(Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;)Landroid/ranging/RangingMeasurement;
    .registers 4

    .line 492
    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 493
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->getValue()F

    move-result v1

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 494
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->getConfidence()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->convertConfidence(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/ranging/RangingMeasurement$Builder;->setConfidence(I)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object p0

    .line 495
    invoke-virtual {p0}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object p0

    return-object p0
.end method

.method private convertPeerDevice(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)Landroid/ranging/RangingDevice;
    .registers 4

    .line 474
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmIsDlTdoaSession(Lcom/android/server/ranging/uwb/UwbAdapter;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 476
    new-instance p0, Landroid/ranging/RangingDevice$Builder;

    invoke-direct {p0}, Landroid/ranging/RangingDevice$Builder;-><init>()V

    invoke-virtual {p0}, Landroid/ranging/RangingDevice$Builder;->build()Landroid/ranging/RangingDevice;

    move-result-object p0

    return-object p0

    .line 478
    :cond_12
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object p0

    .line 479
    invoke-interface {p0}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->inverse()Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object p0

    .line 480
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->getAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object v0

    invoke-static {v0}, Landroid/ranging/uwb/UwbAddress;->fromBytes([B)Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/ranging/RangingDevice;

    if-nez p0, :cond_4e

    .line 482
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attempted lookup of unknown peer with UWB address "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 483
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->getAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toHexString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 482
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :cond_4e
    return-object p0
.end method


# virtual methods
.method public onDlTdoaRangingResult(Lcom/android/ranging/uwb/backend/internal/UwbDevice;Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;)V
    .registers 6

    .line 415
    new-instance v0, Landroid/ranging/DlTdoaMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/DlTdoaMeasurement$Builder;-><init>()V

    .line 417
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getMessageType()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setMessageType(I)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 418
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getMessageControl()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setMessageControl(I)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 419
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getBlockIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setBlockIndex(I)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 420
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getRoundIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setRoundIndex(I)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 422
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getTxTimestamp()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/DlTdoaMeasurement$Builder;->setTxTimestamp(J)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 423
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getRxTimestamp()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/DlTdoaMeasurement$Builder;->setRxTimestamp(J)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 424
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getAnchorCfo()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setAnchorCfo(F)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 425
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getCfo()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setCfo(F)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 426
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getInitiatorReplyTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/DlTdoaMeasurement$Builder;->setInitiatorReplyTime(J)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 427
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getResponderReplyTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/DlTdoaMeasurement$Builder;->setResponderReplyTime(J)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 428
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getInitiatorResponderTof()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setInitiatorResponderTof(I)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 429
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getAnchorLocation()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/DlTdoaMeasurement$Builder;->setAnchorLocationData([B)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object v0

    .line 432
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->getActiveRangingRounds()[B

    move-result-object p2

    .line 431
    invoke-static {p2}, Lcom/android/server/ranging/common/RangingUtils;->byteArrayToIntegerList([B)Ljava/util/List;

    move-result-object p2

    .line 430
    invoke-virtual {v0, p2}, Landroid/ranging/DlTdoaMeasurement$Builder;->setActiveRangingRoundIndexes(Ljava/util/List;)Landroid/ranging/DlTdoaMeasurement$Builder;

    move-result-object p2

    .line 434
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 435
    :try_start_78
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STARTED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    if-ne v1, v2, :cond_9c

    .line 436
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertPeerDevice(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)Landroid/ranging/RangingDevice;

    move-result-object p1

    if-eqz p1, :cond_9c

    .line 438
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object p0

    invoke-virtual {p2}, Landroid/ranging/DlTdoaMeasurement$Builder;->build()Landroid/ranging/DlTdoaMeasurement;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/android/server/ranging/RangingAdapter$Callback;->onDlTdoaRangingResult(Landroid/ranging/RangingDevice;Landroid/ranging/DlTdoaMeasurement;)V

    goto :goto_9c

    :catchall_9a
    move-exception p0

    goto :goto_9e

    .line 441
    :cond_9c
    :goto_9c
    monitor-exit v0

    return-void

    :goto_9e
    monitor-exit v0
    :try_end_9f
    .catchall {:try_start_78 .. :try_end_9f} :catchall_9a

    throw p0
.end method

.method public onPeerConnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
    .registers 2

    .line 406
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertPeerDevice(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)Landroid/ranging/RangingDevice;

    move-result-object p1

    if-eqz p1, :cond_13

    .line 408
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object p0

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    :cond_13
    return-void
.end method

.method public onPeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V
    .registers 7

    .line 393
    const-string v0, "onPeerDisconnected: "

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 394
    :try_start_9
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->getAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertPeerDevice(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)Landroid/ranging/RangingDevice;

    move-result-object p1

    if-eqz p1, :cond_4b

    .line 397
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object p0

    .line 399
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1

    invoke-static {p2}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertDisconnectedReason(I)I

    move-result p2

    .line 398
    invoke-interface {p0, p1, p2}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V

    goto :goto_4b

    :catchall_49
    move-exception p0

    goto :goto_4d

    .line 401
    :cond_4b
    :goto_4b
    monitor-exit v1

    return-void

    :goto_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_9 .. :try_end_4e} :catchall_49

    throw p0
.end method

.method public onRangingInitialized(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
    .registers 4

    .line 335
    iget-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 336
    :try_start_7
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRangingInitialized"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STARTED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    if-ne v0, v1, :cond_57

    .line 338
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmIsDlTdoaSession(Lcom/android/server/ranging/uwb/UwbAdapter;)Z

    move-result v0
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_34

    .line 340
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    if-eqz v0, :cond_36

    .line 339
    :try_start_28
    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object p0

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    goto :goto_57

    :catchall_34
    move-exception p0

    goto :goto_59

    .line 340
    :cond_36
    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_57

    .line 341
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    .line 344
    :cond_57
    :goto_57
    monitor-exit p1

    return-void

    :goto_59
    monitor-exit p1
    :try_end_5a
    .catchall {:try_start_28 .. :try_end_5a} :catchall_34

    throw p0
.end method

.method public onRangingResult(Lcom/android/ranging/uwb/backend/internal/UwbDevice;Lcom/android/ranging/uwb/backend/internal/RangingPosition;)V
    .registers 6

    .line 349
    new-instance v0, Landroid/ranging/RangingData$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingData$Builder;-><init>()V

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    .line 350
    invoke-virtual {v1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setRangingTechnology(I)Landroid/ranging/RangingData$Builder;

    move-result-object v0

    .line 351
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getDistance()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertMeasurement(Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;)Landroid/ranging/RangingMeasurement;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setDistance(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    move-result-object v0

    .line 353
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getElapsedRealtimeNanos()J

    move-result-wide v1

    .line 352
    invoke-static {v1, v2}, Lcom/android/server/ranging/common/RangingUtils;->convertNanosToMillis(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingData$Builder;->setTimestampMillis(J)Landroid/ranging/RangingData$Builder;

    move-result-object v0

    .line 355
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getAzimuth()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v1

    if-eqz v1, :cond_38

    .line 356
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getAzimuth()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertMeasurement(Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;)Landroid/ranging/RangingMeasurement;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setAzimuth(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    .line 358
    :cond_38
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getElevation()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v1

    if-eqz v1, :cond_49

    .line 359
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getElevation()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertMeasurement(Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;)Landroid/ranging/RangingMeasurement;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setElevation(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    .line 361
    :cond_49
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getRssiDbm()I

    move-result v1

    const/16 v2, -0x80

    if-eq v1, v2, :cond_58

    .line 362
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getRssiDbm()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setRssi(I)Landroid/ranging/RangingData$Builder;

    .line 364
    :cond_58
    new-instance v1, Landroid/ranging/RangingDataExtras$Builder;

    invoke-direct {v1}, Landroid/ranging/RangingDataExtras$Builder;-><init>()V

    new-instance v2, Landroid/ranging/uwb/UwbSpecificData$Builder;

    invoke-direct {v2}, Landroid/ranging/uwb/UwbSpecificData$Builder;-><init>()V

    .line 367
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getNlos()I

    move-result p2

    invoke-virtual {v2, p2}, Landroid/ranging/uwb/UwbSpecificData$Builder;->setNonLineOfSight(I)Landroid/ranging/uwb/UwbSpecificData$Builder;

    move-result-object p2

    .line 368
    invoke-virtual {p2}, Landroid/ranging/uwb/UwbSpecificData$Builder;->build()Landroid/ranging/uwb/UwbSpecificData;

    move-result-object p2

    .line 365
    invoke-virtual {v1, p2}, Landroid/ranging/RangingDataExtras$Builder;->setUwbSpecificData(Landroid/ranging/uwb/UwbSpecificData;)Landroid/ranging/RangingDataExtras$Builder;

    move-result-object p2

    .line 369
    invoke-virtual {p2}, Landroid/ranging/RangingDataExtras$Builder;->build()Landroid/ranging/RangingDataExtras;

    move-result-object p2

    .line 364
    invoke-virtual {v0, p2}, Landroid/ranging/RangingData$Builder;->setRangingDataExtras(Landroid/ranging/RangingDataExtras;)Landroid/ranging/RangingData$Builder;

    .line 372
    iget-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 373
    :try_start_80
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/uwb/UwbAdapter$State;->STARTED:Lcom/android/server/ranging/uwb/UwbAdapter$State;

    if-ne v1, v2, :cond_a4

    .line 374
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertPeerDevice(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)Landroid/ranging/RangingDevice;

    move-result-object p1

    if-eqz p1, :cond_a4

    .line 376
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object p0

    invoke-virtual {v0}, Landroid/ranging/RangingData$Builder;->build()Landroid/ranging/RangingData;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Lcom/android/server/ranging/RangingAdapter$Callback;->onRangingData(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    goto :goto_a4

    :catchall_a2
    move-exception p0

    goto :goto_a6

    .line 379
    :cond_a4
    :goto_a4
    monitor-exit p2

    return-void

    :goto_a6
    monitor-exit p2
    :try_end_a7
    .catchall {:try_start_80 .. :try_end_a7} :catchall_a2

    throw p0
.end method

.method public onRangingSuspended(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V
    .registers 5

    .line 384
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRangingSuspended: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    iget-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmUwbClient(Lcom/android/server/ranging/uwb/UwbAdapter;)Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isHwTurnOffEnabled()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 386
    iget-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmContext(Lcom/android/server/ranging/uwb/UwbAdapter;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$fgetmAttributionSource(Lcom/android/server/ranging/uwb/UwbAdapter;)Landroid/content/AttributionSource;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->disable(Landroid/content/Context;Landroid/content/AttributionSource;)Z

    .line 388
    :cond_30
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/uwb/UwbAdapter$UwbListener;->convertClosedReason(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/uwb/UwbAdapter;I)V

    return-void
.end method
