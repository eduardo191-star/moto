.class Lcom/android/ranging/rtt/backend/RttRangingDevice$2;
.super Landroid/net/wifi/aware/DiscoverySessionCallback;
.source "RttRangingDevice.java"


# instance fields
.field final synthetic this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;


# direct methods
.method constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V
    .registers 2

    .line 328
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-direct {p0}, Landroid/net/wifi/aware/DiscoverySessionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageReceived(Landroid/net/wifi/aware/PeerHandle;[B)V
    .registers 6

    .line 340
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onMessageReceived from subscriber"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p2, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmPeerName(Lcom/android/ranging/rtt/backend/RttRangingDevice;Ljava/lang/String;)V

    .line 343
    iget-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {p2, p1, v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$mnotifyPeer(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PeerHandle;[B)V

    .line 345
    iget-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p2}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmPeerHandle(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/PeerHandle;

    move-result-object p2

    if-nez p2, :cond_2d

    .line 346
    iget-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p2, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmPeerHandle(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PeerHandle;)V

    .line 349
    :cond_2d
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttRangingParameters(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingParameters;

    move-result-object p1

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getIntervalMs(Lcom/android/ranging/rtt/backend/RttRangingParameters;)I

    .line 350
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingInitialized(Lcom/android/ranging/rtt/backend/RttDevice;)V

    return-void
.end method

.method public onPublishStarted(Landroid/net/wifi/aware/PublishDiscoverySession;)V
    .registers 5

    .line 331
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPublishStarted, PublishDiscoverySession= "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmCurrentPublishDiscoverySession(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PublishDiscoverySession;)V

    .line 333
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object p1

    if-eqz p1, :cond_31

    .line 334
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingInitialized(Lcom/android/ranging/rtt/backend/RttDevice;)V

    :cond_31
    return-void
.end method

.method public onServiceLost(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 6

    .line 369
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

    .line 370
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object p0

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    return-void
.end method

.method public onSessionTerminated()V
    .registers 4

    .line 361
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onSession Terminated. "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object v1

    const/4 v2, 0x4

    invoke-interface {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    .line 364
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;)V

    return-void
.end method
