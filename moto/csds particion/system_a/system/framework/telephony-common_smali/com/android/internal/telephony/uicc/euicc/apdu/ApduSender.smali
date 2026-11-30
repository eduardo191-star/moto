.class public Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;
.super Ljava/lang/Object;
.source "ApduSender.java"


# instance fields
.field private final blacklist mAid:Ljava/lang/String;

.field private final blacklist mChannelKey:Ljava/lang/String;

.field private final blacklist mChannelLock:Ljava/lang/Object;

.field private blacklist mChannelOpened:Z

.field private final blacklist mChannelResponseKey:Ljava/lang/String;

.field private final blacklist mCloseChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/CloseLogicalChannelInvocation;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mOpenChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/OpenLogicalChannelInvocation;

.field private final blacklist mSupportExtendedApdu:Z

.field private final blacklist mTransmitApdu:Lcom/android/internal/telephony/uicc/euicc/apdu/TransmitApduLogicalChannelInvocation;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAid(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mAid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmChannelKey(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelKey:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmChannelLock(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmChannelResponseKey(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelResponseKey:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSupportExtendedApdu(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mSupportExtendedApdu:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmChannelOpened(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelOpened:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcloseAndReturn(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;I[BLjava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->closeAndReturn(I[BLjava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetCompleteResponse(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;ILcom/android/internal/telephony/uicc/IccIoResult;Ljava/io/ByteArrayOutputStream;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->getCompleteResponse(ILcom/android/internal/telephony/uicc/IccIoResult;Ljava/io/ByteArrayOutputStream;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msendCommand(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;Ljava/util/List;ILcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->sendCommand(Ljava/util/List;ILcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smlogv(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->logv(Ljava/lang/String;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;ILcom/android/internal/telephony/CommandsInterface;Ljava/lang/String;Z)V
    .registers 7

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelLock:Ljava/lang/Object;

    .line 91
    iput-object p4, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mAid:Ljava/lang/String;

    .line 92
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mContext:Landroid/content/Context;

    .line 93
    iput-boolean p5, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mSupportExtendedApdu:Z

    .line 94
    new-instance p1, Lcom/android/internal/telephony/uicc/euicc/apdu/OpenLogicalChannelInvocation;

    invoke-direct {p1, p3}, Lcom/android/internal/telephony/uicc/euicc/apdu/OpenLogicalChannelInvocation;-><init>(Lcom/android/internal/telephony/CommandsInterface;)V

    iput-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mOpenChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/OpenLogicalChannelInvocation;

    .line 95
    new-instance p1, Lcom/android/internal/telephony/uicc/euicc/apdu/CloseLogicalChannelInvocation;

    invoke-direct {p1, p3}, Lcom/android/internal/telephony/uicc/euicc/apdu/CloseLogicalChannelInvocation;-><init>(Lcom/android/internal/telephony/CommandsInterface;)V

    iput-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mCloseChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/CloseLogicalChannelInvocation;

    .line 96
    new-instance p1, Lcom/android/internal/telephony/uicc/euicc/apdu/TransmitApduLogicalChannelInvocation;

    invoke-direct {p1, p3}, Lcom/android/internal/telephony/uicc/euicc/apdu/TransmitApduLogicalChannelInvocation;-><init>(Lcom/android/internal/telephony/CommandsInterface;)V

    iput-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mTransmitApdu:Lcom/android/internal/telephony/uicc/euicc/apdu/TransmitApduLogicalChannelInvocation;

    .line 97
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "esim-channel_"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelKey:Ljava/lang/String;

    .line 98
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "esim-res-id_"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelResponseKey:Ljava/lang/String;

    .line 99
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->closeExistingChannelIfExists()V

    return-void
.end method

.method private blacklist closeAndReturn(I[BLjava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V
    .registers 8
    .param p2    # [B
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Throwable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 303
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mCloseChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/CloseLogicalChannelInvocation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$4;

    invoke-direct {v1, p0, p3, p4, p2}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$4;-><init>(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;Ljava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;[B)V

    invoke-virtual {v0, p1, v1, p5}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncMessageInvocation;->invoke(Ljava/lang/Object;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    return-void
.end method

.method private blacklist closeExistingChannelIfExists()V
    .registers 5

    .line 331
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mCloseChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/CloseLogicalChannelInvocation;

    if-eqz v0, :cond_4a

    .line 332
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelKey:Ljava/lang/String;

    const/4 v2, -0x1

    .line 333
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v2, :cond_4a

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Trying to clean up the opened channel : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->logv(Ljava/lang/String;)V

    .line 336
    iget-object v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    .line 337
    :try_start_2b
    iput-boolean v2, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelOpened:Z

    .line 338
    iget-object v2, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 339
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_47

    .line 340
    iget-object v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mCloseChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/CloseLogicalChannelInvocation;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$5;

    invoke-direct {v3, p0, v0}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$5;-><init>(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;I)V

    new-instance p0, Landroid/os/Handler;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    invoke-virtual {v1, v2, v3, p0}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncMessageInvocation;->invoke(Ljava/lang/Object;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    goto :goto_4a

    :catchall_47
    move-exception p0

    .line 339
    :try_start_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw p0

    :cond_4a
    :goto_4a
    return-void
.end method

.method private blacklist getCompleteResponse(ILcom/android/internal/telephony/uicc/IccIoResult;Ljava/io/ByteArrayOutputStream;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V
    .registers 23
    .param p3    # Ljava/io/ByteArrayOutputStream;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/android/internal/telephony/uicc/IccIoResult;",
            "Ljava/io/ByteArrayOutputStream;",
            "Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback<",
            "Lcom/android/internal/telephony/uicc/IccIoResult;",
            ">;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p2

    if-nez p3, :cond_b

    .line 263
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v5, v1

    goto :goto_d

    :cond_b
    move-object/from16 v5, p3

    .line 264
    :goto_d
    iget-object v1, v0, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    if-eqz v1, :cond_14

    .line 266
    :try_start_11
    invoke-virtual {v5, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_14} :catch_14

    .line 271
    :catch_14
    :cond_14
    iget v1, v0, Lcom/android/internal/telephony/uicc/IccIoResult;->sw1:I

    const/16 v2, 0x61

    if-eq v1, v2, :cond_26

    .line 272
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    iput-object v1, v0, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    move-object/from16 v1, p4

    .line 273
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;->onResult(Ljava/lang/Object;)V

    return-void

    :cond_26
    move-object/from16 v3, p0

    move-object/from16 v1, p4

    .line 277
    iget-object v8, v3, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mTransmitApdu:Lcom/android/internal/telephony/uicc/euicc/apdu/TransmitApduLogicalChannelInvocation;

    new-instance v7, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;

    iget v15, v0, Lcom/android/internal/telephony/uicc/IccIoResult;->sw2:I

    const-string v16, ""

    const/4 v11, 0x0

    const/16 v12, 0xc0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v9, v7

    move/from16 v10, p1

    invoke-direct/range {v9 .. v16}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;-><init>(IIIIIILjava/lang/String;)V

    new-instance v0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$3;

    move-object v2, v0

    move/from16 v4, p1

    move-object/from16 v6, p4

    move-object v1, v7

    move-object/from16 v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$3;-><init>(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;ILjava/io/ByteArrayOutputStream;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    move-object/from16 v2, p5

    invoke-virtual {v8, v1, v0, v2}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncMessageInvocation;->invoke(Ljava/lang/Object;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    return-void
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2

    .line 69
    const-string v0, "ApduSender"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist logv(Ljava/lang/String;)V
    .registers 2

    .line 65
    const-string v0, "ApduSender"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist sendCommand(Ljava/util/List;ILcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;",
            ">;I",
            "Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    .line 212
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;

    .line 213
    iget-object v8, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mTransmitApdu:Lcom/android/internal/telephony/uicc/euicc/apdu/TransmitApduLogicalChannelInvocation;

    new-instance v9, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    move-object v1, v9

    move-object v2, p0

    move-object v3, v0

    move-object v4, p3

    move-object v5, p4

    move v6, p2

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;-><init>(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;ILjava/util/List;)V

    invoke-virtual {v8, v0, v9, p4}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncMessageInvocation;->invoke(Ljava/lang/Object;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public blacklist send(Lcom/android/internal/telephony/uicc/euicc/apdu/RequestProvider;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V
    .registers 8

    .line 118
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelLock:Ljava/lang/Object;

    monitor-enter v0

    .line 119
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelOpened:Z

    if-eqz v1, :cond_40

    .line 120
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    .line 121
    const-string v1, "Logical channel has already been opened. Wait."

    invoke-static {v1}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->logd(Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_22

    .line 123
    :try_start_1a
    iget-object v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelLock:Ljava/lang/Object;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_21} :catch_24
    .catchall {:try_start_1a .. :try_end_21} :catchall_22

    goto :goto_24

    :catchall_22
    move-exception p0

    goto :goto_51

    .line 127
    :catch_24
    :goto_24
    :try_start_24
    iget-boolean v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelOpened:Z

    if-eqz v1, :cond_40

    .line 128
    new-instance p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduException;

    const-string p1, "The logical channel is still in use."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduException;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p2, p3}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultHelper;->throwException(Ljava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    .line 131
    monitor-exit v0

    return-void

    .line 134
    :cond_34
    new-instance p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduException;

    const-string p1, "The logical channel is in use."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduException;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p2, p3}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultHelper;->throwException(Ljava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    .line 137
    monitor-exit v0

    return-void

    :cond_40
    const/4 v1, 0x1

    .line 140
    iput-boolean v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mChannelOpened:Z

    .line 141
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_24 .. :try_end_44} :catchall_22

    .line 143
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mOpenChannel:Lcom/android/internal/telephony/uicc/euicc/apdu/OpenLogicalChannelInvocation;

    iget-object v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->mAid:Ljava/lang/String;

    new-instance v2, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$1;

    invoke-direct {v2, p0, p2, p1, p3}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$1;-><init>(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Lcom/android/internal/telephony/uicc/euicc/apdu/RequestProvider;Landroid/os/Handler;)V

    invoke-virtual {v0, v1, v2, p3}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncMessageInvocation;->invoke(Ljava/lang/Object;Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;Landroid/os/Handler;)V

    return-void

    .line 141
    :goto_51
    :try_start_51
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_22

    throw p0
.end method
