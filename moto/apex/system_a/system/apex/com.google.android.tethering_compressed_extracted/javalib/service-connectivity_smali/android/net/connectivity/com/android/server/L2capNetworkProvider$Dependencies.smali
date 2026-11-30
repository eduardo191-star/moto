.class public Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;
.super Ljava/lang/Object;
.source "L2capNetworkProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/L2capNetworkProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 591
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createL2capIpClient(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;
    .registers 4

    .line 632
    new-instance p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;

    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    return-object p0
.end method

.method public createL2capPacketForwarder(Landroid/os/Handler;Landroid/os/ParcelFileDescriptor;Landroid/bluetooth/BluetoothSocket;ZLandroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;
    .registers 6

    .line 627
    new-instance p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;-><init>(Landroid/os/Handler;Landroid/os/ParcelFileDescriptor;Landroid/bluetooth/BluetoothSocket;ZLandroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;)V

    return-object p0
.end method

.method public createTunInterface(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 5

    const/4 p0, 0x1

    .line 604
    :try_start_1
    invoke-static {p0, p0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;->createTunTap(ZZZLjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    .line 609
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;->bringUpInterface(Ljava/lang/String;)V

    .line 612
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    sget v0, Landroid/system/OsConstants;->F_GETFL:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/system/Os;->fcntlInt(Ljava/io/FileDescriptor;II)I

    move-result p1

    .line 613
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    sget v1, Landroid/system/OsConstants;->F_SETFL:I

    sget v2, Landroid/system/OsConstants;->O_NONBLOCK:I

    not-int v2, v2

    and-int/2addr p1, v2

    invoke-static {v0, v1, p1}, Landroid/system/Os;->fcntlInt(Ljava/io/FileDescriptor;II)I
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_24} :catch_25

    return-object p0

    :catch_25
    move-exception p0

    .line 617
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Failed to create tun interface"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHandlerThread()Landroid/os/HandlerThread;
    .registers 2

    .line 594
    new-instance p0, Landroid/os/HandlerThread;

    const-string v0, "L2capNetworkProviderThread"

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 595
    invoke-virtual {p0}, Landroid/os/HandlerThread;->start()V

    return-object p0
.end method
