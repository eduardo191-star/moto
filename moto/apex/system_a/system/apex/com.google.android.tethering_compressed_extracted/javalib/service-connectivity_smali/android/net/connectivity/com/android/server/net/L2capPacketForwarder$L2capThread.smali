.class Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;
.super Ljava/lang/Thread;
.source "L2capPacketForwarder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "L2capThread"
.end annotation


# instance fields
.field private final mBuffer:[B

.field private final mCompressHeaders:Z

.field private final mIsIngress:Z

.field private volatile mIsRunning:Z

.field private final mLogTag:Ljava/lang/String;

.field private final mReadFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

.field private final mWriteFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;


# direct methods
.method public static synthetic $r8$lambda$d_IzniSyNMSwvI1zLot6vKuERdo(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->lambda$postOnError$0()V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;ZZ)V
    .registers 6

    .line 188
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->this$0:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

    .line 189
    const-string p1, "L2capNetworkProvider-ForwarderThread"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x5f9

    .line 178
    new-array p1, p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mBuffer:[B

    const/4 p1, 0x1

    .line 179
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mIsRunning:Z

    if-eqz p4, :cond_15

    .line 190
    const-string p1, "L2capForwarderThread-Ingress"

    goto :goto_17

    :cond_15
    const-string p1, "L2capForwarderThread-Egress"

    :goto_17
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mLogTag:Ljava/lang/String;

    .line 191
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mReadFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    .line 192
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mWriteFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    .line 193
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mIsIngress:Z

    .line 194
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mCompressHeaders:Z

    return-void
.end method

.method private synthetic lambda$postOnError$0()V
    .registers 1

    .line 200
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->this$0:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;)Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;

    move-result-object p0

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;->onError()V

    return-void
.end method

.method private postOnError()V
    .registers 3

    .line 198
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->this$0:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public requestStop()V
    .registers 2

    const/4 v0, 0x0

    .line 243
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mIsRunning:Z

    return-void
.end method

.method public run()V
    .registers 6

    .line 206
    :cond_0
    :goto_0
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mIsRunning:Z

    if-eqz v0, :cond_58

    const/4 v0, 0x0

    .line 208
    :try_start_5
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mReadFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mBuffer:[B

    array-length v3, v2

    invoke-interface {v1, v2, v0, v3}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;->read([BII)I

    move-result v1

    if-gtz v1, :cond_29

    .line 211
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mLogTag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Zero-byte read encountered: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_27
    move-exception v1

    goto :goto_4b

    .line 215
    :cond_29
    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mCompressHeaders:Z

    if-eqz v2, :cond_3c

    .line 216
    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mIsIngress:Z
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_2f} :catch_27
    .catch Ljava/nio/BufferUnderflowException; {:try_start_5 .. :try_end_2f} :catch_27

    .line 219
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mBuffer:[B

    if-eqz v2, :cond_38

    .line 217
    :try_start_33
    invoke-static {v3, v1}, Landroid/net/connectivity/com/android/server/net/HeaderCompressionUtils;->decompress6lowpan([BI)I

    move-result v1

    goto :goto_3c

    .line 219
    :cond_38
    invoke-static {v3, v1}, Landroid/net/connectivity/com/android/server/net/HeaderCompressionUtils;->compress6lowpan([BI)I

    move-result v1

    :cond_3c
    :goto_3c
    if-lez v1, :cond_0

    const/16 v2, 0x5f8

    if-le v1, v2, :cond_43

    goto :goto_0

    .line 228
    :cond_43
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mWriteFd:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mBuffer:[B

    invoke-interface {v2, v3, v0, v1}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;->write([BII)V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_4a} :catch_27
    .catch Ljava/nio/BufferUnderflowException; {:try_start_33 .. :try_end_4a} :catch_27

    goto :goto_0

    .line 233
    :goto_4b
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mLogTag:Ljava/lang/String;

    const-string v3, "L2capThread exception"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->mIsRunning:Z

    .line 237
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$L2capThread;->postOnError()V

    goto :goto_0

    :cond_58
    return-void
.end method
