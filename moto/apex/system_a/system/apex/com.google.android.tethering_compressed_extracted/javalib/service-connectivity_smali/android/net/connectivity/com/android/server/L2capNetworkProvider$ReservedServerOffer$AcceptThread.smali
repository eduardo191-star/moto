.class Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;
.super Ljava/lang/Thread;
.source "L2capNetworkProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AcceptThread"
.end annotation


# instance fields
.field private final mServerSocket:Landroid/bluetooth/BluetoothServerSocket;

.field final synthetic this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;


# direct methods
.method public static synthetic $r8$lambda$C-1R7tHGyBzWQYGgnp0SBzcw2HQ(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->lambda$postDestroyAndUnregisterReservedOffer$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$Tnn_ExziBGEgMFXh4JbM4FIkMTw(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;Landroid/bluetooth/BluetoothSocket;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->lambda$postCreateServerNetwork$1(Landroid/bluetooth/BluetoothSocket;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;Landroid/bluetooth/BluetoothServerSocket;)V
    .registers 3

    .line 256
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    .line 257
    const-string p1, "L2capNetworkProvider-AcceptThread"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 258
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->mServerSocket:Landroid/bluetooth/BluetoothServerSocket;

    return-void
.end method

.method private synthetic lambda$postCreateServerNetwork$1(Landroid/bluetooth/BluetoothSocket;)V
    .registers 2

    .line 271
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->-$$Nest$mcreateServerNetwork(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;Landroid/bluetooth/BluetoothSocket;)Z

    move-result p0

    if-nez p0, :cond_b

    .line 272
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$smcloseBluetoothSocket(Landroid/bluetooth/BluetoothSocket;)V

    :cond_b
    return-void
.end method

.method private synthetic lambda$postDestroyAndUnregisterReservedOffer$0()V
    .registers 2

    .line 264
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$mdestroyAndUnregisterReservedOffer(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;)V

    return-void
.end method

.method private postCreateServerNetwork(Landroid/bluetooth/BluetoothSocket;)V
    .registers 4

    .line 270
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;Landroid/bluetooth/BluetoothSocket;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private postDestroyAndUnregisterReservedOffer()V
    .registers 3

    .line 263
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 281
    :goto_0
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->mServerSocket:Landroid/bluetooth/BluetoothServerSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothServerSocket;->accept()Landroid/bluetooth/BluetoothSocket;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_a

    .line 292
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->postCreateServerNetwork(Landroid/bluetooth/BluetoothSocket;)V

    goto :goto_0

    :catch_a
    move-exception v0

    .line 288
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothServerSocket closed or #accept failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 289
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->postDestroyAndUnregisterReservedOffer()V

    return-void
.end method

.method public tearDown()V
    .registers 4

    .line 297
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->this$1:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 300
    :try_start_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->mServerSocket:Landroid/bluetooth/BluetoothServerSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothServerSocket;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_1b

    :catch_11
    move-exception v0

    .line 302
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Failed to close BluetoothServerSocket"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    :goto_1b
    :try_start_1b
    invoke-virtual {p0}, Ljava/lang/Thread;->join()V
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1e} :catch_1e

    :catch_1e
    return-void
.end method
