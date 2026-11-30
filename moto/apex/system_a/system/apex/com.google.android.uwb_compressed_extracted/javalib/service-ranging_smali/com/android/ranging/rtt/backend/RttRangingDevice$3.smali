.class Lcom/android/ranging/rtt/backend/RttRangingDevice$3;
.super Landroid/net/wifi/aware/DiscoverySessionCallback;
.source "RttRangingDevice.java"


# instance fields
.field final synthetic this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;


# direct methods
.method constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V
    .registers 2

    .line 376
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-direct {p0}, Landroid/net/wifi/aware/DiscoverySessionCallback;-><init>()V

    return-void
.end method

.method private onPeerHandleReceived(Landroid/net/wifi/aware/PeerHandle;)V
    .registers 5

    .line 414
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmPeerHandle(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PeerHandle;)V

    .line 415
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$mnotifyPeer(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PeerHandle;[B)V

    .line 417
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    if-eqz v0, :cond_55

    .line 418
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttRangingParameters(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingParameters;

    move-result-object v0

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getIntervalMs(Lcom/android/ranging/rtt/backend/RttRangingParameters;)I

    move-result v0

    .line 419
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v1

    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v2}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingInitialized(Lcom/android/ranging/rtt/backend/RttDevice;)V

    .line 421
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttRangingParameters(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingParameters;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->isPeriodicRangingHwFeatureEnabled()Z

    move-result v1

    if-nez v1, :cond_54

    .line 422
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttRanger(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRanger;

    move-result-object v1

    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v2}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttRangingListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    move-result-object v2

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRangingRequestDelay(Lcom/android/ranging/rtt/backend/RttRangingDevice;)I

    move-result p0

    invoke-virtual {v1, p1, v2, v0, p0}, Lcom/android/ranging/rtt/backend/RttRanger;->startRanging(Landroid/net/wifi/aware/PeerHandle;Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;II)V

    :cond_54
    return-void

    .line 426
    :cond_55
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Rtt Listener is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onMessageReceived(Landroid/net/wifi/aware/PeerHandle;[B)V
    .registers 4

    .line 389
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onMessageReceived from publisher"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    new-instance p1, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p2, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmPeerName(Lcom/android/ranging/rtt/backend/RttRangingDevice;Ljava/lang/String;)V

    return-void
.end method

.method public onRangingResultsReceived(Ljava/util/List;)V
    .registers 5

    .line 432
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RTT ranging results: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttRangingListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;->onRangingResults(Ljava/util/List;)V

    return-void
.end method

.method public onServiceDiscovered(Landroid/net/wifi/aware/PeerHandle;[BLjava/util/List;)V
    .registers 5

    .line 408
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onServiceDiscovered, peerHandle= "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    invoke-direct {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->onPeerHandleReceived(Landroid/net/wifi/aware/PeerHandle;)V

    return-void
.end method

.method public onServiceDiscoveredWithinRange(Landroid/net/wifi/aware/PeerHandle;[BLjava/util/List;I)V
    .registers 6

    .line 399
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onServiceDiscoveredWithinRange, peerHandle= "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", initial distanceMm= "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    invoke-direct {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->onPeerHandleReceived(Landroid/net/wifi/aware/PeerHandle;)V

    return-void
.end method

.method public onServiceLost(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 6

    .line 446
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onServiceLost peerHandle "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " reason "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object p0

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    return-void
.end method

.method public onSessionTerminated()V
    .registers 4

    .line 438
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onSession Terminated. "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object v1

    const/4 v2, 0x4

    invoke-interface {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    .line 441
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;)V

    return-void
.end method

.method public onSubscribeStarted(Landroid/net/wifi/aware/SubscribeDiscoverySession;)V
    .registers 5

    .line 380
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSubscribeStarted, SubscribeDiscoverySession= "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmCurrentSubscribeDiscoverySession(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/SubscribeDiscoverySession;)V

    .line 382
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object p1

    if-eqz p1, :cond_31

    .line 383
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingInitialized(Lcom/android/ranging/rtt/backend/RttDevice;)V

    :cond_31
    return-void
.end method
