.class public Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;
.super Ljava/lang/Object;
.source "L2capPacketForwarder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$TunWrapper;,
        Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;,
        Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;,
        Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;,
        Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;
    }
.end annotation


# static fields
.field public static final MTU:I = 0x5f8


# instance fields
.field private final mCallback:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;

.field private final mEgressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

.field private final mHandler:Landroid/os/Handler;

.field private final mIngressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

.field private final mL2capFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

.field private final mTunFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;)Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mCallback:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method constructor <init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;ZLandroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;)V
    .registers 13

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 255
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mHandler:Landroid/os/Handler;

    .line 256
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mTunFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    .line 257
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mL2capFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    .line 258
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mCallback:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;

    move-object p1, p0

    .line 260
    new-instance p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    move p5, p4

    const/4 p4, 0x1

    move-object v6, p3

    move-object p3, p2

    move-object p2, v6

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;-><init>(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;ZZ)V

    iput-object p0, p1, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mIngressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    .line 261
    new-instance v0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    const/4 v4, 0x0

    move-object v1, p1

    move-object v3, p2

    move-object v2, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;-><init>(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;ZZ)V

    iput-object v0, p1, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mEgressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    .line 263
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 264
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/os/ParcelFileDescriptor;Landroid/bluetooth/BluetoothSocket;ZLandroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;)V
    .registers 7

    move-object v0, p2

    .line 249
    new-instance p2, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$TunWrapper;

    invoke-direct {p2, v0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$TunWrapper;-><init>(Landroid/os/ParcelFileDescriptor;)V

    move-object v0, p3

    new-instance p3, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;

    invoke-direct {p3, v0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;-><init>(Landroid/bluetooth/BluetoothSocket;)V

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;ZLandroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;)V

    return-void
.end method


# virtual methods
.method public tearDown()V
    .registers 2

    .line 273
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mIngressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->requestStop()V

    .line 274
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mEgressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->requestStop()V

    .line 277
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mTunFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;->close()V

    .line 278
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mL2capFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;->close()V

    .line 281
    :try_start_14
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mIngressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_19} :catch_19

    .line 286
    :catch_19
    :try_start_19
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->mEgressThread:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;

    invoke-virtual {p0}, Ljava/lang/Thread;->join()V
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_1e} :catch_1e

    :catch_1e
    return-void
.end method
