.class public Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;
.super Landroid/net/wifi/IDppCallback$Stub;
.source "WifiShellCommand.java"


# instance fields
.field private final mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mPrintWriter:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V
    .registers 3

    .line 389
    invoke-direct {p0}, Landroid/net/wifi/IDppCallback$Stub;-><init>()V

    .line 390
    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    .line 391
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method private statusToString(II)Ljava/lang/String;
    .registers 4

    const/4 p0, 0x1

    if-eqz p1, :cond_53

    const/4 v0, 0x2

    if-eq p1, p0, :cond_3b

    if-eq p1, v0, :cond_b

    .line 484
    const-string p0, "Unknown status type"

    return-object p0

    :cond_b
    packed-switch p2, :pswitch_data_60

    .line 480
    const-string p0, "Unknown failure code"

    return-object p0

    .line 452
    :pswitch_11
    const-string p0, "INVALID_URI"

    return-object p0

    .line 454
    :pswitch_14
    const-string p0, "AUTHENTICATION"

    return-object p0

    .line 456
    :pswitch_17
    const-string p0, "NOT_COMPATIBLE"

    return-object p0

    .line 458
    :pswitch_1a
    const-string p0, "CONFIGURATION"

    return-object p0

    .line 460
    :pswitch_1d
    const-string p0, "BUSY"

    return-object p0

    .line 462
    :pswitch_20
    const-string p0, "TIMEOUT"

    return-object p0

    .line 464
    :pswitch_23
    const-string p0, "GENERIC"

    return-object p0

    .line 466
    :pswitch_26
    const-string p0, "NOT_SUPPORTED"

    return-object p0

    .line 468
    :pswitch_29
    const-string p0, "INVALID_NETWORK"

    return-object p0

    .line 470
    :pswitch_2c
    const-string p0, "CANNOT_FIND_NETWORK"

    return-object p0

    .line 472
    :pswitch_2f
    const-string p0, "ENROLLEE_AUTHENTICATION"

    return-object p0

    .line 474
    :pswitch_32
    const-string p0, "ENROLLEE_REJECTED_CONFIGURATION"

    return-object p0

    .line 476
    :pswitch_35
    const-string p0, "URI_GENERATION"

    return-object p0

    .line 478
    :pswitch_38
    const-string p0, "ENROLLEE_FAILED_TO_SCAN_NETWORK_CHANNEL"

    return-object p0

    :cond_3b
    if-eqz p2, :cond_50

    if-eq p2, p0, :cond_4d

    if-eq p2, v0, :cond_4a

    const/4 p0, 0x3

    if-eq p2, p0, :cond_47

    .line 446
    const-string p0, "Unknown progress code"

    return-object p0

    .line 444
    :cond_47
    const-string p0, "CONFIGURATION_ACCEPTED"

    return-object p0

    .line 442
    :cond_4a
    const-string p0, "CONFIGURATION_SENT_WAITING_RESPONSE"

    return-object p0

    .line 440
    :cond_4d
    const-string p0, "RESPONSE_PENDING"

    return-object p0

    .line 438
    :cond_50
    const-string p0, "AUTHENTICATION_SUCCESS"

    return-object p0

    :cond_53
    if-eqz p2, :cond_5d

    if-eq p2, p0, :cond_5a

    .line 432
    const-string p0, "Unknown success code"

    return-object p0

    .line 430
    :cond_5a
    const-string p0, "CONFIGURATION_APPLIED"

    return-object p0

    .line 428
    :cond_5d
    const-string p0, "CONFIGURATION_SENT"

    return-object p0

    :pswitch_data_60
    .packed-switch -0xe
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
    .end packed-switch
.end method


# virtual methods
.method public onBootstrapUriGenerated(Ljava/lang/String;)V
    .registers 4

    .line 420
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onBootstrapUriGenerated URI = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    .registers 7

    .line 408
    iget-object p4, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onFailure. status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x2

    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->statusToString(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ssid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "channelList="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 410
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onProgress(I)V
    .registers 5

    .line 415
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onProgress status="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->statusToString(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(I)V
    .registers 5

    .line 402
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSuccess status="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->statusToString(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 403
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSuccessConfigReceived(I)V
    .registers 5

    .line 396
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSuccessConfigReceived. netId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 397
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
