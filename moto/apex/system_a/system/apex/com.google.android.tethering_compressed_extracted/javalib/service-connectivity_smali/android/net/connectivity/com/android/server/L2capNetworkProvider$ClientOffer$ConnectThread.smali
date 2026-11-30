.class Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;
.super Ljava/lang/Thread;
.source "L2capNetworkProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConnectThread"
.end annotation


# instance fields
.field private final mSocket:Landroid/bluetooth/BluetoothSocket;

.field private final mSpecifier:Landroid/net/L2capNetworkSpecifier;

.field final synthetic this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;


# direct methods
.method public static synthetic $r8$lambda$HnP14Ik-PFfTyDHGX0SGJY6TZ74(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->lambda$run$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$Npok5hU-_2yT2_-i-U8HXtF7J8c(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->lambda$run$0()V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;Landroid/bluetooth/BluetoothSocket;)V
    .registers 4

    .line 414
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    .line 415
    const-string p1, "L2capNetworkProvider-ConnectThread"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 416
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSpecifier:Landroid/net/L2capNetworkSpecifier;

    .line 417
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSocket:Landroid/bluetooth/BluetoothSocket;

    return-void
.end method

.method private synthetic lambda$run$0()V
    .registers 4

    .line 425
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSpecifier:Landroid/net/L2capNetworkSpecifier;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->-$$Nest$mcreateClientNetwork(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;Landroid/bluetooth/BluetoothSocket;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 426
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$smcloseBluetoothSocket(Landroid/bluetooth/BluetoothSocket;)V

    :cond_11
    return-void
.end method

.method private synthetic lambda$run$1()V
    .registers 2

    .line 435
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSpecifier:Landroid/net/L2capNetworkSpecifier;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->-$$Nest$mdeclareAllNetworkRequestsUnfulfillable(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;)V

    return-void
.end method


# virtual methods
.method public abort()V
    .registers 3

    .line 441
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 445
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$smcloseBluetoothSocket(Landroid/bluetooth/BluetoothSocket;)V

    .line 447
    :try_start_10
    invoke-virtual {p0}, Ljava/lang/Thread;->join()V
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_13} :catch_14

    return-void

    :catch_14
    move-exception p0

    .line 449
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Interrupted while joining ConnectThread"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public run()V
    .registers 4

    .line 423
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->connect()V

    .line 424
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v0

    .line 429
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothSocket was closed or #connect failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 431
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$smcloseBluetoothSocket(Landroid/bluetooth/BluetoothSocket;)V

    .line 432
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
