.class public abstract Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;
.super Ljava/lang/Object;
.source "FdEventsReader.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FdEventsReader"


# instance fields
.field private final mBuffer:Ljava/lang/Object;

.field private mFd:Ljava/io/FileDescriptor;

.field private final mHandler:Landroid/os/Handler;

.field private mPacketsReceived:J

.field private final mQueue:Landroid/os/MessageQueue;


# direct methods
.method public static synthetic $r8$lambda$nOpviJ36K9yTVIlKPXopclWm250(Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;Ljava/io/FileDescriptor;I)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->lambda$createAndRegisterFd$0(Ljava/io/FileDescriptor;I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method protected constructor <init>(Landroid/os/Handler;Ljava/lang/Object;)V
    .registers 3

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mHandler:Landroid/os/Handler;

    .line 95
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mQueue:Landroid/os/MessageQueue;

    .line 96
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mBuffer:Ljava/lang/Object;

    return-void
.end method

.method protected static closeFd(Ljava/io/FileDescriptor;)V
    .registers 1

    .line 88
    :try_start_0
    invoke-static {p0}, Landroid/net/util/SocketUtils;->closeSocket(Ljava/io/FileDescriptor;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method private createAndRegisterFd()Z
    .registers 6

    .line 214
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 217
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->createFd()Ljava/io/FileDescriptor;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_c} :catch_d

    goto :goto_1b

    :catch_d
    move-exception v0

    .line 219
    const-string v2, "Failed to create socket: "

    invoke-virtual {p0, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->logError(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 220
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->closeFd(Ljava/io/FileDescriptor;)V

    const/4 v0, 0x0

    .line 221
    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    .line 224
    :goto_1b
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    if-nez v0, :cond_21

    const/4 p0, 0x0

    return p0

    .line 226
    :cond_21
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->getMessageQueue()Landroid/os/MessageQueue;

    move-result-object v0

    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;)V

    const/4 v4, 0x5

    invoke-virtual {v0, v2, v4, v3}, Landroid/os/MessageQueue;->addOnFileDescriptorEventListener(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V

    .line 239
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->onStart()V

    return v1
.end method

.method private handleInput()Z
    .registers 6

    .line 249
    :cond_0
    :goto_0
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_68

    .line 253
    :try_start_6
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mBuffer:Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->readPacket(Ljava/io/FileDescriptor;Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_27

    .line 254
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->shouldProcessZeroLengthPacket()Z

    move-result v1

    if-nez v1, :cond_27

    .line 255
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_68

    const-string v0, "Socket closed, exiting"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->logError(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_68

    :catch_23
    move-exception v0

    goto :goto_42

    :catch_25
    move-exception v0

    goto :goto_4e

    .line 258
    :cond_27
    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mPacketsReceived:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mPacketsReceived:J
    :try_end_2e
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_2e} :catch_25
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_2e} :catch_23

    .line 277
    :try_start_2e
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mBuffer:Ljava/lang/Object;

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->handlePacket(Ljava/lang/Object;I)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_33} :catch_34

    goto :goto_0

    :catch_34
    move-exception v0

    .line 279
    const-string v1, "handlePacket error: "

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->logError(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 280
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->TAG:Ljava/lang/String;

    const-string v2, "Error handling packet"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 272
    :goto_42
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_68

    const-string v1, "readPacket error: "

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->logError(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_68

    .line 260
    :goto_4e
    iget v1, v0, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->EAGAIN:I

    if-ne v1, v2, :cond_56

    const/4 p0, 0x1

    return p0

    .line 263
    :cond_56
    sget v2, Landroid/system/OsConstants;->EINTR:I

    if-ne v1, v2, :cond_5b

    goto :goto_0

    .line 266
    :cond_5b
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->isRunning()Z

    move-result v1

    if-nez v1, :cond_62

    goto :goto_68

    .line 267
    :cond_62
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->handleReadError(Landroid/system/ErrnoException;)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_68
    :goto_68
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$createAndRegisterFd$0(Ljava/io/FileDescriptor;I)I
    .registers 3

    .line 233
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_f

    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->handleInput()Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x5

    return p0

    .line 234
    :cond_f
    :goto_f
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->unregisterAndDestroyFd()V

    const/4 p0, 0x0

    return p0
.end method

.method private onCorrectThread()Z
    .registers 2

    .line 297
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne p0, v0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private unregisterAndDestroyFd()V
    .registers 3

    .line 288
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    if-nez v0, :cond_5

    return-void

    .line 290
    :cond_5
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->getMessageQueue()Landroid/os/MessageQueue;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->removeOnFileDescriptorEventListener(Ljava/io/FileDescriptor;)V

    .line 291
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->closeFd(Ljava/io/FileDescriptor;)V

    const/4 v0, 0x0

    .line 292
    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    .line 293
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->onStop()V

    return-void
.end method


# virtual methods
.method protected abstract createFd()Ljava/io/FileDescriptor;
.end method

.method protected getFd()Ljava/io/FileDescriptor;
    .registers 2

    .line 146
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getMessageQueue()Landroid/os/MessageQueue;
    .registers 1

    .line 102
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mQueue:Landroid/os/MessageQueue;

    return-object p0
.end method

.method protected abstract handlePacket(Ljava/lang/Object;I)V
.end method

.method protected handleReadError(Landroid/system/ErrnoException;)Z
    .registers 3

    .line 183
    const-string v0, "readPacket error: "

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->logError(Ljava/lang/String;Ljava/lang/Exception;)V

    const/4 p0, 0x1

    return p0
.end method

.method protected isRunning()Z
    .registers 1

    .line 244
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->mFd:Ljava/io/FileDescriptor;

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->valid()Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method protected logError(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 3

    .line 0
    return-void
.end method

.method protected onStart()V
    .registers 1

    .line 0
    return-void
.end method

.method protected onStop()V
    .registers 1

    .line 0
    return-void
.end method

.method protected abstract readPacket(Ljava/io/FileDescriptor;Ljava/lang/Object;)I
.end method

.method protected shouldProcessZeroLengthPacket()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public start()Z
    .registers 2

    .line 107
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->onCorrectThread()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 111
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->createAndRegisterFd()Z

    move-result p0

    return p0

    .line 108
    :cond_b
    const-string p0, "start() called from off-thread"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public stop()V
    .registers 2

    .line 116
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->onCorrectThread()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 120
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->unregisterAndDestroyFd()V

    return-void

    .line 117
    :cond_a
    const-string p0, "stop() called from off-thread"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
