.class public final Landroid/bluetooth/BluetoothSocket;
.super Ljava/lang/Object;
.source "BluetoothSocket.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothSocket$SocketState;
    }
.end annotation


# static fields
.field static final greylist-max-o BTSOCK_FLAG_NO_SDP:I = 0x4

.field private static final greylist-max-o DBG:Z

.field static final greylist-max-r EADDRINUSE:I = 0x62

.field static final greylist-max-o EBADFD:I = 0x4d

.field static final greylist-max-o MAX_L2CAP_PACKAGE_SIZE:I = 0xffff

.field public static final greylist-max-o MAX_RFCOMM_CHANNEL:I = 0x1e

.field static final greylist-max-o SEC_FLAG_AUTH:I = 0x2

.field static final greylist-max-o SEC_FLAG_AUTH_16_DIGIT:I = 0x10

.field static final greylist-max-o SEC_FLAG_AUTH_MITM:I = 0x8

.field static final greylist-max-o SEC_FLAG_ENCRYPT:I = 0x1

.field private static final greylist-max-o SOCK_SIGNAL_SIZE:I = 0x18

.field private static final greylist-max-o TAG:Ljava/lang/String; = "BluetoothSocket"

.field public static final whitelist TYPE_L2CAP:I = 0x3

.field public static final greylist-max-o TYPE_L2CAP_BREDR:I = 0x3

.field public static final greylist-max-o TYPE_L2CAP_LE:I = 0x4

.field public static final whitelist TYPE_RFCOMM:I = 0x1

.field public static final whitelist TYPE_SCO:I = 0x2

.field private static final greylist-max-o VDBG:Z


# instance fields
.field private greylist-max-o mAddress:Ljava/lang/String;

.field private final greylist-max-o mAuth:Z

.field private greylist-max-o mAuthMitm:Z

.field private greylist-max-o mDevice:Landroid/bluetooth/BluetoothDevice;

.field private final greylist-max-o mEncrypt:Z

.field private greylist-max-o mExcludeSdp:Z

.field private final greylist-max-o mInputStream:Landroid/bluetooth/BluetoothInputStream;

.field private greylist-max-o mL2capBuffer:Ljava/nio/ByteBuffer;

.field private blacklist mL2capLocalCid:I

.field private blacklist mL2capRemoteCid:I

.field private greylist-max-o mMaxRxPacketSize:I

.field private greylist-max-o mMaxTxPacketSize:I

.field private greylist-max-o mMin16DigitPin:Z

.field private final greylist-max-o mOutputStream:Landroid/bluetooth/BluetoothOutputStream;

.field private greylist mPfd:Landroid/os/ParcelFileDescriptor;

.field private greylist mPort:I

.field private greylist-max-o mServiceName:Ljava/lang/String;

.field private greylist mSocket:Landroid/net/LocalSocket;

.field private blacklist mSocketCreationLatencyNanos:J

.field private blacklist mSocketCreationTimeNanos:J

.field private greylist-max-o mSocketIS:Ljava/io/InputStream;

.field private greylist-max-o mSocketOS:Ljava/io/OutputStream;

.field private volatile greylist-max-o mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

.field private final greylist-max-o mType:I

.field private final greylist-max-o mUuid:Landroid/os/ParcelUuid;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 90
    const/4 v0, 0x3

    const-string v1, "BluetoothSocket"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    .line 91
    const/4 v0, 0x2

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    return-void
.end method

.method constructor blacklist <init>(IZZLandroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;)V
    .registers 16
    .param p1, "type"    # I
    .param p2, "auth"    # Z
    .param p3, "encrypt"    # Z
    .param p4, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p5, "port"    # I
    .param p6, "uuid"    # Landroid/os/ParcelUuid;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v8}, Landroid/bluetooth/BluetoothSocket;-><init>(IZZLandroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;ZZ)V

    .line 203
    return-void
.end method

.method constructor blacklist <init>(IZZLandroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;ZZ)V
    .registers 13
    .param p1, "type"    # I
    .param p2, "auth"    # Z
    .param p3, "encrypt"    # Z
    .param p4, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p5, "port"    # I
    .param p6, "uuid"    # Landroid/os/ParcelUuid;
    .param p7, "mitm"    # Z
    .param p8, "min16DigitPin"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mExcludeSdp:Z

    .line 145
    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mAuthMitm:Z

    .line 148
    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mMin16DigitPin:Z

    .line 161
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    .line 162
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    .line 163
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    .line 164
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capLocalCid:I

    .line 165
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capRemoteCid:I

    .line 167
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    .line 168
    iput-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    .line 228
    sget-boolean v2, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v2, :cond_37

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Creating new BluetoothSocket of type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BluetoothSocket"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    :cond_37
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iput-wide v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    .line 230
    const/4 v2, 0x1

    if-ne p1, v2, :cond_65

    if-nez p6, :cond_65

    const/4 v3, -0x2

    if-eq p5, v3, :cond_65

    .line 233
    if-lt p5, v2, :cond_4c

    const/16 v2, 0x1e

    if-gt p5, v2, :cond_4c

    goto :goto_65

    .line 234
    :cond_4c
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid RFCOMM channel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 237
    :cond_65
    :goto_65
    if-eqz p6, :cond_6a

    .line 238
    iput-object p6, p0, Landroid/bluetooth/BluetoothSocket;->mUuid:Landroid/os/ParcelUuid;

    goto :goto_76

    .line 240
    :cond_6a
    new-instance v2, Landroid/os/ParcelUuid;

    new-instance v3, Ljava/util/UUID;

    invoke-direct {v3, v0, v1, v0, v1}, Ljava/util/UUID;-><init>(JJ)V

    invoke-direct {v2, v3}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    iput-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mUuid:Landroid/os/ParcelUuid;

    .line 242
    :goto_76
    iput p1, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    .line 243
    iput-boolean p2, p0, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    .line 244
    iput-boolean p7, p0, Landroid/bluetooth/BluetoothSocket;->mAuthMitm:Z

    .line 245
    iput-boolean p8, p0, Landroid/bluetooth/BluetoothSocket;->mMin16DigitPin:Z

    .line 246
    iput-boolean p3, p0, Landroid/bluetooth/BluetoothSocket;->mEncrypt:Z

    .line 247
    iput-object p4, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    .line 248
    iput p5, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    .line 250
    sget-object v0, Landroid/bluetooth/BluetoothSocket$SocketState;->INIT:Landroid/bluetooth/BluetoothSocket$SocketState;

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    .line 252
    if-nez p4, :cond_95

    .line 254
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getAddress()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mAddress:Ljava/lang/String;

    goto :goto_9b

    .line 257
    :cond_95
    invoke-virtual {p4}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mAddress:Ljava/lang/String;

    .line 259
    :goto_9b
    new-instance v0, Landroid/bluetooth/BluetoothInputStream;

    invoke-direct {v0, p0}, Landroid/bluetooth/BluetoothInputStream;-><init>(Landroid/bluetooth/BluetoothSocket;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mInputStream:Landroid/bluetooth/BluetoothInputStream;

    .line 260
    new-instance v0, Landroid/bluetooth/BluetoothOutputStream;

    invoke-direct {v0, p0}, Landroid/bluetooth/BluetoothOutputStream;-><init>(Landroid/bluetooth/BluetoothSocket;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mOutputStream:Landroid/bluetooth/BluetoothOutputStream;

    .line 261
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    .line 262
    return-void
.end method

.method private constructor greylist-max-o <init>(Landroid/bluetooth/BluetoothSocket;)V
    .registers 4
    .param p1, "s"    # Landroid/bluetooth/BluetoothSocket;

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mExcludeSdp:Z

    .line 145
    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mAuthMitm:Z

    .line 148
    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mMin16DigitPin:Z

    .line 161
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    .line 162
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    .line 163
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    .line 164
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capLocalCid:I

    .line 165
    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capRemoteCid:I

    .line 167
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    .line 168
    iput-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    .line 292
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v0, :cond_39

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Creating new Private BluetoothSocket of type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/bluetooth/BluetoothSocket;->mType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothSocket"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_39
    iget-object v0, p1, Landroid/bluetooth/BluetoothSocket;->mUuid:Landroid/os/ParcelUuid;

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mUuid:Landroid/os/ParcelUuid;

    .line 294
    iget v0, p1, Landroid/bluetooth/BluetoothSocket;->mType:I

    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    .line 295
    iget-boolean v0, p1, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    .line 296
    iget-boolean v0, p1, Landroid/bluetooth/BluetoothSocket;->mEncrypt:Z

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mEncrypt:Z

    .line 297
    iget v0, p1, Landroid/bluetooth/BluetoothSocket;->mPort:I

    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    .line 298
    new-instance v0, Landroid/bluetooth/BluetoothInputStream;

    invoke-direct {v0, p0}, Landroid/bluetooth/BluetoothInputStream;-><init>(Landroid/bluetooth/BluetoothSocket;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mInputStream:Landroid/bluetooth/BluetoothInputStream;

    .line 299
    new-instance v0, Landroid/bluetooth/BluetoothOutputStream;

    invoke-direct {v0, p0}, Landroid/bluetooth/BluetoothOutputStream;-><init>(Landroid/bluetooth/BluetoothSocket;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mOutputStream:Landroid/bluetooth/BluetoothOutputStream;

    .line 300
    iget v0, p1, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    .line 301
    iget v0, p1, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    .line 302
    iget v0, p1, Landroid/bluetooth/BluetoothSocket;->mL2capLocalCid:I

    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capLocalCid:I

    .line 303
    iget v0, p1, Landroid/bluetooth/BluetoothSocket;->mL2capRemoteCid:I

    iput v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capRemoteCid:I

    .line 305
    iget-object v0, p1, Landroid/bluetooth/BluetoothSocket;->mServiceName:Ljava/lang/String;

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mServiceName:Ljava/lang/String;

    .line 306
    iget-boolean v0, p1, Landroid/bluetooth/BluetoothSocket;->mExcludeSdp:Z

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mExcludeSdp:Z

    .line 307
    iget-boolean v0, p1, Landroid/bluetooth/BluetoothSocket;->mAuthMitm:Z

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mAuthMitm:Z

    .line 308
    iget-boolean v0, p1, Landroid/bluetooth/BluetoothSocket;->mMin16DigitPin:Z

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mMin16DigitPin:Z

    .line 309
    iget-wide v0, p1, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    iput-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    .line 310
    iget-wide v0, p1, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    iput-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    .line 311
    return-void
.end method

.method private greylist-max-o acceptSocket(Ljava/lang/String;)Landroid/bluetooth/BluetoothSocket;
    .registers 7
    .param p1, "remoteAddr"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    new-instance v0, Landroid/bluetooth/BluetoothSocket;

    invoke-direct {v0, p0}, Landroid/bluetooth/BluetoothSocket;-><init>(Landroid/bluetooth/BluetoothSocket;)V

    .line 315
    .local v0, "as":Landroid/bluetooth/BluetoothSocket;
    sget-object v1, Landroid/bluetooth/BluetoothSocket$SocketState;->CONNECTED:Landroid/bluetooth/BluetoothSocket$SocketState;

    iput-object v1, v0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    .line 316
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->getAncillaryFileDescriptors()[Ljava/io/FileDescriptor;

    move-result-object v1

    .line 317
    .local v1, "fds":[Ljava/io/FileDescriptor;
    sget-boolean v2, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    const-string v3, "BluetoothSocket"

    if-eqz v2, :cond_2f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "acceptSocket: socket fd passed by stack fds:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    :cond_2f
    if-eqz v1, :cond_64

    array-length v2, v1

    const/4 v4, 0x1

    if-ne v2, v4, :cond_64

    .line 324
    const/4 v2, 0x0

    aget-object v3, v1, v2

    invoke-static {v3}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    iput-object v3, v0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    .line 325
    new-instance v3, Landroid/net/LocalSocket;

    aget-object v2, v1, v2

    invoke-direct {v3, v2}, Landroid/net/LocalSocket;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v3, v0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    .line 326
    iget-object v2, v0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v2}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    iput-object v2, v0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    .line 327
    iget-object v2, v0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v2}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    iput-object v2, v0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    .line 328
    iput-object p1, v0, Landroid/bluetooth/BluetoothSocket;->mAddress:Ljava/lang/String;

    .line 329
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v2

    iput-object v2, v0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    .line 330
    return-object v0

    .line 319
    :cond_64
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "socket fd passed from stack failed, fds: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->close()V

    .line 321
    new-instance v2, Ljava/io/IOException;

    const-string v3, "bt socket accept failed"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private greylist-max-o convertAddr([B)Ljava/lang/String;
    .registers 10
    .param p1, "addr"    # [B

    .line 934
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x0

    aget-byte v1, p1, v1

    .line 937
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v1, 0x1

    aget-byte v1, p1, v1

    .line 938
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    const/4 v1, 0x2

    aget-byte v1, p1, v1

    .line 939
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    const/4 v1, 0x3

    aget-byte v1, p1, v1

    .line 940
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    const/4 v1, 0x4

    aget-byte v1, p1, v1

    .line 941
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    const/4 v1, 0x5

    aget-byte v1, p1, v1

    .line 942
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v1

    .line 934
    const-string v2, "%02X:%02X:%02X:%02X:%02X:%02X"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private greylist-max-o createL2capRxBuffer()V
    .registers 4

    .line 994
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_a

    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_78

    .line 996
    :cond_a
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    const-string v1, "BluetoothSocket"

    if-eqz v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Creating mL2capBuffer: mMaxPacketSize: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    :cond_28
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    new-array v0, v0, [B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    .line 998
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v0, :cond_52

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mL2capBuffer.remaining()"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 999
    :cond_52
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 1000
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v0, :cond_78

    .line 1001
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mL2capBuffer.remaining() after limit(0):"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    :cond_78
    return-void
.end method

.method static blacklist createSocketFromOpenFd(Landroid/os/ParcelFileDescriptor;Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;)Landroid/bluetooth/BluetoothSocket;
    .registers 11
    .param p0, "pfd"    # Landroid/os/ParcelFileDescriptor;
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "uuid"    # Landroid/os/ParcelUuid;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    new-instance v7, Landroid/bluetooth/BluetoothSocket;

    const/4 v3, 0x1

    const/4 v5, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x1

    move-object v0, v7

    move-object v4, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Landroid/bluetooth/BluetoothSocket;-><init>(IZZLandroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;)V

    .line 282
    .local v0, "bluetoothSocket":Landroid/bluetooth/BluetoothSocket;
    iput-object p0, v0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    .line 283
    new-instance v1, Landroid/net/LocalSocket;

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/LocalSocket;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v1, v0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    .line 284
    iget-object v1, v0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, v0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    .line 285
    iget-object v1, v0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    iput-object v1, v0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    .line 286
    sget-object v1, Landroid/bluetooth/BluetoothSocket$SocketState;->CONNECTED:Landroid/bluetooth/BluetoothSocket$SocketState;

    iput-object v1, v0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    .line 288
    return-object v0
.end method

.method private greylist-max-o fillL2capRxBuffer()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1037
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 1038
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    .line 1039
    .local v0, "ret":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1b

    .line 1041
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 1042
    return v1

    .line 1044
    :cond_1b
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 1045
    return v0
.end method

.method private greylist-max-o getSecurityFlags()I
    .registers 3

    .line 345
    const/4 v0, 0x0

    .line 346
    .local v0, "flags":I
    iget-boolean v1, p0, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    if-eqz v1, :cond_7

    .line 347
    or-int/lit8 v0, v0, 0x2

    .line 349
    :cond_7
    iget-boolean v1, p0, Landroid/bluetooth/BluetoothSocket;->mEncrypt:Z

    if-eqz v1, :cond_d

    .line 350
    or-int/lit8 v0, v0, 0x1

    .line 352
    :cond_d
    iget-boolean v1, p0, Landroid/bluetooth/BluetoothSocket;->mExcludeSdp:Z

    if-eqz v1, :cond_13

    .line 353
    or-int/lit8 v0, v0, 0x4

    .line 355
    :cond_13
    iget-boolean v1, p0, Landroid/bluetooth/BluetoothSocket;->mAuthMitm:Z

    if-eqz v1, :cond_19

    .line 356
    or-int/lit8 v0, v0, 0x8

    .line 358
    :cond_19
    iget-boolean v1, p0, Landroid/bluetooth/BluetoothSocket;->mMin16DigitPin:Z

    if-eqz v1, :cond_1f

    .line 359
    or-int/lit8 v0, v0, 0x10

    .line 361
    :cond_1f
    return v0
.end method

.method private greylist-max-o readAll(Ljava/io/InputStream;[B)I
    .registers 8
    .param p1, "is"    # Ljava/io/InputStream;
    .param p2, "b"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1007
    array-length v0, p2

    .line 1008
    .local v0, "left":I
    :goto_1
    if-lez v0, :cond_4d

    .line 1009
    array-length v1, p2

    sub-int/2addr v1, v0

    invoke-virtual {p1, p2, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .line 1010
    .local v1, "ret":I
    if-lez v1, :cond_34

    .line 1014
    sub-int/2addr v0, v1

    .line 1015
    if-eqz v0, :cond_33

    .line 1016
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "readAll() looping, read partial size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p2

    sub-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", expect size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BluetoothSocket"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1023
    .end local v1    # "ret":I
    :cond_33
    goto :goto_1

    .line 1011
    .restart local v1    # "ret":I
    :cond_34
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "read failed, socket might closed or timeout, read ret: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1024
    .end local v1    # "ret":I
    :cond_4d
    array-length v1, p2

    return v1
.end method

.method private greylist-max-o readInt(Ljava/io/InputStream;)I
    .registers 6
    .param p1, "is"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1028
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 1029
    .local v0, "ibytes":[B
    invoke-direct {p0, p1, v0}, Landroid/bluetooth/BluetoothSocket;->readAll(Ljava/io/InputStream;[B)I

    move-result v1

    .line 1030
    .local v1, "ret":I
    sget-boolean v2, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v2, :cond_23

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "inputStream.read ret: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BluetoothSocket"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1031
    :cond_23
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 1032
    .local v2, "bb":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 1033
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    return v3
.end method

.method private greylist-max-o waitSocketSignal(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 14
    .param p1, "is"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 946
    const/16 v0, 0x18

    new-array v1, v0, [B

    .line 947
    .local v1, "sig":[B
    invoke-direct {p0, p1, v1}, Landroid/bluetooth/BluetoothSocket;->readAll(Ljava/io/InputStream;[B)I

    move-result v2

    .line 948
    .local v2, "ret":I
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    const-string v4, "BluetoothSocket"

    if-eqz v3, :cond_24

    .line 949
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "waitSocketSignal read 24 bytes signal ret: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    :cond_24
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 953
    .local v3, "bb":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 954
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    .line 955
    .local v5, "size":I
    if-ne v5, v0, :cond_104

    .line 958
    const/4 v0, 0x6

    new-array v0, v0, [B

    .line 959
    .local v0, "addr":[B
    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 960
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    .line 961
    .local v6, "channel":I
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    .line 962
    .local v7, "status":I
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    const v9, 0xffff

    and-int/2addr v8, v9

    iput v8, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    .line 963
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    and-int/2addr v8, v9

    iput v8, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    .line 964
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    and-int/2addr v8, v9

    iput v8, p0, Landroid/bluetooth/BluetoothSocket;->mL2capLocalCid:I

    .line 965
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    and-int/2addr v8, v9

    iput v8, p0, Landroid/bluetooth/BluetoothSocket;->mL2capRemoteCid:I

    .line 966
    invoke-direct {p0, v0}, Landroid/bluetooth/BluetoothSocket;->convertAddr([B)Ljava/lang/String;

    move-result-object v8

    .line 967
    .local v8, "RemoteAddr":Ljava/lang/String;
    sget-boolean v9, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v9, :cond_e8

    .line 968
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "waitSocketSignal: sig size: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", remote addr: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", channel: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", status: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " MaxRxPktSize: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " MaxTxPktSize: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " mL2capLocalCid: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, p0, Landroid/bluetooth/BluetoothSocket;->mL2capLocalCid:I

    .line 983
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "0x%04x"

    invoke-static {v11, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " mL2capRemoteCid: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, p0, Landroid/bluetooth/BluetoothSocket;->mL2capRemoteCid:I

    .line 985
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v11, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 968
    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 987
    :cond_e8
    if-nez v7, :cond_eb

    .line 990
    return-object v8

    .line 988
    :cond_eb
    new-instance v4, Ljava/io/IOException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Connection failure, status: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v4, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 956
    .end local v0    # "addr":[B
    .end local v6    # "channel":I
    .end local v7    # "status":I
    .end local v8    # "RemoteAddr":Ljava/lang/String;
    :cond_104
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Connection failure, wrong signal size: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method greylist-max-o accept(I)Landroid/bluetooth/BluetoothSocket;
    .registers 5
    .param p1, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 605
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v1, Landroid/bluetooth/BluetoothSocket$SocketState;->LISTENING:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v0, v1, :cond_4b

    .line 608
    const-string v0, "BluetoothSocket"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "accept(), timeout (ms):"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    if-lez p1, :cond_25

    .line 610
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0, p1}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 612
    :cond_25
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-direct {p0, v0}, Landroid/bluetooth/BluetoothSocket;->waitSocketSignal(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 613
    .local v0, "RemoteAddr":Ljava/lang/String;
    if-lez p1, :cond_33

    .line 614
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 616
    :cond_33
    monitor-enter p0

    .line 617
    :try_start_34
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v2, Landroid/bluetooth/BluetoothSocket$SocketState;->LISTENING:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v1, v2, :cond_40

    .line 620
    invoke-direct {p0, v0}, Landroid/bluetooth/BluetoothSocket;->acceptSocket(Ljava/lang/String;)Landroid/bluetooth/BluetoothSocket;

    move-result-object v1

    .line 622
    .local v1, "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    monitor-exit p0

    .line 623
    return-object v1

    .line 618
    .end local v1    # "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    :cond_40
    new-instance v1, Ljava/io/IOException;

    const-string v2, "bt socket is not in listen state"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "RemoteAddr":Ljava/lang/String;
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    .end local p1    # "timeout":I
    throw v1

    .line 622
    .restart local v0    # "RemoteAddr":Ljava/lang/String;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    .restart local p1    # "timeout":I
    :catchall_48
    move-exception v1

    monitor-exit p0
    :try_end_4a
    .catchall {:try_start_34 .. :try_end_4a} :catchall_48

    throw v1

    .line 606
    .end local v0    # "RemoteAddr":Ljava/lang/String;
    :cond_4b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bt socket is not in listen state"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 627
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "available: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothSocket"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    :cond_1e
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method greylist-max-o bindListen()I
    .registers 11

    .line 535
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v1, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    const/16 v2, 0x4d

    if-ne v0, v1, :cond_9

    return v2

    .line 536
    :cond_9
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothService()Landroid/bluetooth/IBluetooth;

    move-result-object v0

    .line 537
    .local v0, "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    const/4 v1, -0x1

    if-nez v0, :cond_1c

    .line 538
    const-string v2, "BluetoothSocket"

    const-string v3, "bindListen fail, reason: bluetooth is off"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    return v1

    .line 542
    :cond_1c
    :try_start_1c
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v3, :cond_46

    const-string v3, "BluetoothSocket"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bindListen(): mPort="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mType="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    :cond_46
    invoke-interface {v0}, Landroid/bluetooth/IBluetooth;->getSocketManager()Landroid/bluetooth/IBluetoothSocketManager;

    move-result-object v3

    .line 544
    .local v3, "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    if-nez v3, :cond_54

    .line 545
    const-string v2, "BluetoothSocket"

    const-string v4, "bindListen() bt get socket manager failed"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    return v1

    .line 548
    :cond_54
    iget v5, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    iget-object v6, p0, Landroid/bluetooth/BluetoothSocket;->mServiceName:Ljava/lang/String;

    iget-object v7, p0, Landroid/bluetooth/BluetoothSocket;->mUuid:Landroid/os/ParcelUuid;

    iget v8, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    .line 550
    invoke-direct {p0}, Landroid/bluetooth/BluetoothSocket;->getSecurityFlags()I

    move-result v9

    .line 549
    move-object v4, v3

    invoke-interface/range {v4 .. v9}, Landroid/bluetooth/IBluetoothSocketManager;->createSocketChannel(ILjava/lang/String;Landroid/os/ParcelUuid;II)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    iput-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_67} :catch_187

    .line 554
    .end local v3    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    nop

    .line 558
    :try_start_68
    monitor-enter p0
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_69} :catch_147

    .line 559
    :try_start_69
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v3, :cond_93

    .line 560
    const-string v3, "BluetoothSocket"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bindListen(), SocketState: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mPfd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    :cond_93
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v4, Landroid/bluetooth/BluetoothSocket$SocketState;->INIT:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-eq v3, v4, :cond_9b

    monitor-exit p0

    return v2

    .line 563
    :cond_9b
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    if-nez v2, :cond_a1

    monitor-exit p0

    return v1

    .line 564
    :cond_a1
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    .line 565
    .local v2, "fd":Ljava/io/FileDescriptor;
    if-nez v2, :cond_b2

    .line 566
    const-string v3, "BluetoothSocket"

    const-string v4, "bindListen(), null file descriptor"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    monitor-exit p0

    return v1

    .line 570
    :cond_b2
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v3, :cond_bd

    const-string v3, "BluetoothSocket"

    const-string v4, "bindListen(), Create LocalSocket"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    :cond_bd
    new-instance v3, Landroid/net/LocalSocket;

    invoke-direct {v3, v2}, Landroid/net/LocalSocket;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    .line 572
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v3, :cond_cf

    const-string v3, "BluetoothSocket"

    const-string v4, "bindListen(), new LocalSocket.getInputStream()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    :cond_cf
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v3}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    iput-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    .line 574
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    iput-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    .line 575
    .end local v2    # "fd":Ljava/io/FileDescriptor;
    monitor-exit p0
    :try_end_e0
    .catchall {:try_start_69 .. :try_end_e0} :catchall_144

    .line 576
    :try_start_e0
    sget-boolean v2, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v2, :cond_fe

    const-string v2, "BluetoothSocket"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bindListen(), readInt mSocketIS: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    :cond_fe
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-direct {p0, v2}, Landroid/bluetooth/BluetoothSocket;->readInt(Ljava/io/InputStream;)I

    move-result v2

    .line 578
    .local v2, "channel":I
    monitor-enter p0
    :try_end_105
    .catch Ljava/io/IOException; {:try_start_e0 .. :try_end_105} :catch_147

    .line 579
    :try_start_105
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v4, Landroid/bluetooth/BluetoothSocket$SocketState;->INIT:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v3, v4, :cond_10f

    .line 580
    sget-object v3, Landroid/bluetooth/BluetoothSocket$SocketState;->LISTENING:Landroid/bluetooth/BluetoothSocket$SocketState;

    iput-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    .line 582
    :cond_10f
    monitor-exit p0
    :try_end_110
    .catchall {:try_start_105 .. :try_end_110} :catchall_141

    .line 583
    :try_start_110
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v3, :cond_138

    const-string v3, "BluetoothSocket"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bindListen(): channel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mPort="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    :cond_138
    iget v3, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    if-gt v3, v1, :cond_13e

    .line 585
    iput v2, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I
    :try_end_13e
    .catch Ljava/io/IOException; {:try_start_110 .. :try_end_13e} :catch_147

    .line 587
    :cond_13e
    const/4 v1, 0x0

    .line 599
    .end local v2    # "channel":I
    .local v1, "ret":I
    nop

    .line 600
    return v1

    .line 582
    .end local v1    # "ret":I
    .restart local v2    # "channel":I
    :catchall_141
    move-exception v3

    :try_start_142
    monitor-exit p0
    :try_end_143
    .catchall {:try_start_142 .. :try_end_143} :catchall_141

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :try_start_143
    throw v3
    :try_end_144
    .catch Ljava/io/IOException; {:try_start_143 .. :try_end_144} :catch_147

    .line 575
    .end local v2    # "channel":I
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catchall_144
    move-exception v2

    :try_start_145
    monitor-exit p0
    :try_end_146
    .catchall {:try_start_145 .. :try_end_146} :catchall_144

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :try_start_146
    throw v2
    :try_end_147
    .catch Ljava/io/IOException; {:try_start_146 .. :try_end_147} :catch_147

    .line 588
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catch_147
    move-exception v2

    .line 589
    .local v2, "e":Ljava/io/IOException;
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v3, :cond_16e

    .line 591
    :try_start_14c
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_151
    .catch Ljava/io/IOException; {:try_start_14c .. :try_end_151} :catch_152

    .line 594
    goto :goto_16b

    .line 592
    :catch_152
    move-exception v3

    .line 593
    .local v3, "e1":Ljava/io/IOException;
    const-string v4, "BluetoothSocket"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bindListen, close mPfd: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    .end local v3    # "e1":Ljava/io/IOException;
    :goto_16b
    const/4 v3, 0x0

    iput-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    .line 597
    :cond_16e
    const-string v3, "BluetoothSocket"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bindListen, fail to get port number, exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 598
    return v1

    .line 551
    .end local v2    # "e":Ljava/io/IOException;
    :catch_187
    move-exception v2

    .line 552
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "BluetoothSocket"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v5}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    return v1
.end method

.method public whitelist test-api close()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 713
    const-string v0, "BluetoothSocket"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close() this: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", channel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mSocketIS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mSocketOS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mSocket: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mSocketState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v1, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v0, v1, :cond_5b

    .line 728
    return-void

    .line 730
    :cond_5b
    monitor-enter p0

    .line 731
    :try_start_5c
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v1, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v0, v1, :cond_64

    .line 732
    monitor-exit p0

    return-void

    .line 734
    :cond_64
    sget-object v0, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    iput-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    .line 735
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    const/4 v1, 0x0

    if-eqz v0, :cond_9c

    .line 736
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v0, :cond_8b

    const-string v0, "BluetoothSocket"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Closing mSocket: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 737
    :cond_8b
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->shutdownInput()V

    .line 738
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->shutdownOutput()V

    .line 739
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V

    .line 740
    iput-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    .line 742
    :cond_9c
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_a7

    .line 743
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 744
    iput-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    .line 746
    :cond_a7
    monitor-exit p0

    .line 748
    return-void

    .line 746
    :catchall_a9
    move-exception v0

    monitor-exit p0
    :try_end_ab
    .catchall {:try_start_5c .. :try_end_ab} :catchall_a9

    throw v0
.end method

.method public whitelist connect()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 441
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothService()Landroid/bluetooth/IBluetooth;

    move-result-object v0

    .line 442
    .local v0, "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    .line 443
    .local v12, "socketConnectionTimeNanos":J
    if-eqz v0, :cond_179

    .line 447
    :try_start_e
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v1, :cond_fd

    .line 450
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v2, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    const/16 v3, 0x11

    if-eq v1, v2, :cond_f7

    .line 454
    invoke-interface {v0}, Landroid/bluetooth/IBluetooth;->getSocketManager()Landroid/bluetooth/IBluetoothSocketManager;

    move-result-object v1

    .line 455
    .local v1, "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    if-eqz v1, :cond_ef

    .line 458
    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    iget v6, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    iget-object v7, p0, Landroid/bluetooth/BluetoothSocket;->mUuid:Landroid/os/ParcelUuid;

    iget v8, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    invoke-direct {p0}, Landroid/bluetooth/BluetoothSocket;->getSecurityFlags()I

    move-result v9

    move-object v4, v1

    invoke-interface/range {v4 .. v9}, Landroid/bluetooth/IBluetoothSocketManager;->connectSocket(Landroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;II)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    iput-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    .line 459
    monitor-enter p0
    :try_end_34
    .catch Landroid/bluetooth/BluetoothSocketException; {:try_start_e .. :try_end_34} :catch_161
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_34} :catch_105

    .line 460
    :try_start_34
    sget-boolean v2, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v2, :cond_5e

    const-string v2, "BluetoothSocket"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "connect(), SocketState: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mPfd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    :cond_5e
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v4, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-eq v2, v4, :cond_e6

    .line 465
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v2, :cond_de

    .line 469
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    .line 470
    .local v2, "fd":Ljava/io/FileDescriptor;
    new-instance v4, Landroid/net/LocalSocket;

    invoke-direct {v4, v2}, Landroid/net/LocalSocket;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    .line 471
    iget-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v4}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    iput-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    .line 472
    iget-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v4}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    iput-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    .line 473
    .end local v2    # "fd":Ljava/io/FileDescriptor;
    monitor-exit p0
    :try_end_86
    .catchall {:try_start_34 .. :try_end_86} :catchall_ec

    .line 474
    :try_start_86
    iget-object v2, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-direct {p0, v2}, Landroid/bluetooth/BluetoothSocket;->readInt(Ljava/io/InputStream;)I

    move-result v2

    .line 475
    .local v2, "channel":I
    if-eqz v2, :cond_d2

    .line 479
    if-ltz v2, :cond_ca

    .line 483
    iput v2, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    .line 484
    iget-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-direct {p0, v4}, Landroid/bluetooth/BluetoothSocket;->waitSocketSignal(Ljava/io/InputStream;)Ljava/lang/String;

    .line 485
    monitor-enter p0
    :try_end_98
    .catch Landroid/bluetooth/BluetoothSocketException; {:try_start_86 .. :try_end_98} :catch_161
    .catch Landroid/os/RemoteException; {:try_start_86 .. :try_end_98} :catch_105

    .line 486
    :try_start_98
    iget-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v5, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-eq v4, v5, :cond_c1

    .line 489
    sget-object v3, Landroid/bluetooth/BluetoothSocket$SocketState;->CONNECTED:Landroid/bluetooth/BluetoothSocket$SocketState;

    iput-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    .line 490
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v3, :cond_ad

    const-string v3, "BluetoothSocket"

    const-string v4, "connect(), socket connected"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    :cond_ad
    monitor-exit p0
    :try_end_ae
    .catchall {:try_start_98 .. :try_end_ae} :catchall_c7

    .line 516
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .end local v2    # "channel":I
    nop

    .line 517
    iget v4, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    iget v6, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    iget-boolean v7, p0, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    iget-wide v8, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    iget-wide v10, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    const/4 v1, -0x1

    move-wide v2, v12

    invoke-static/range {v1 .. v11}, Landroid/bluetooth/SocketMetrics;->logSocketConnect(IJILandroid/bluetooth/BluetoothDevice;IZJJ)V

    .line 526
    return-void

    .line 487
    .restart local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local v2    # "channel":I
    :cond_c1
    :try_start_c1
    new-instance v4, Landroid/bluetooth/BluetoothSocketException;

    invoke-direct {v4, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .end local v2    # "channel":I
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v4

    .line 491
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local v2    # "channel":I
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catchall_c7
    move-exception v3

    monitor-exit p0
    :try_end_c9
    .catchall {:try_start_c1 .. :try_end_c9} :catchall_c7

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :try_start_c9
    throw v3

    .line 480
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_ca
    new-instance v3, Landroid/bluetooth/BluetoothSocketException;

    const/16 v4, 0x12

    invoke-direct {v3, v4}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v3

    .line 476
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_d2
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v3

    .line 477
    .local v3, "errCode":I
    new-instance v4, Landroid/bluetooth/BluetoothSocketException;

    invoke-direct {v4, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v4
    :try_end_de
    .catch Landroid/bluetooth/BluetoothSocketException; {:try_start_c9 .. :try_end_de} :catch_161
    .catch Landroid/os/RemoteException; {:try_start_c9 .. :try_end_de} :catch_105

    .line 466
    .end local v2    # "channel":I
    .end local v3    # "errCode":I
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_de
    :try_start_de
    new-instance v2, Landroid/bluetooth/BluetoothSocketException;

    const/16 v3, 0x15

    invoke-direct {v2, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2

    .line 462
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_e6
    new-instance v2, Landroid/bluetooth/BluetoothSocketException;

    invoke-direct {v2, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2

    .line 473
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catchall_ec
    move-exception v2

    monitor-exit p0
    :try_end_ee
    .catchall {:try_start_de .. :try_end_ee} :catchall_ec

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :try_start_ee
    throw v2

    .line 456
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_ef
    new-instance v2, Landroid/bluetooth/BluetoothSocketException;

    const/16 v3, 0x10

    invoke-direct {v2, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2

    .line 451
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_f7
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    invoke-direct {v1, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v1

    .line 448
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_fd
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/16 v2, 0x13

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v12    # "socketConnectionTimeNanos":J
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v1
    :try_end_105
    .catch Landroid/bluetooth/BluetoothSocketException; {:try_start_ee .. :try_end_105} :catch_161
    .catch Landroid/os/RemoteException; {:try_start_ee .. :try_end_105} :catch_105

    .line 503
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v12    # "socketConnectionTimeNanos":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catch_105
    move-exception v1

    move-object v14, v1

    .line 504
    .local v14, "e":Landroid/os/RemoteException;
    const-string v1, "BluetoothSocket"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    iget v4, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    iget v6, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    iget-boolean v7, p0, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    iget-wide v8, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    iget-wide v10, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    const/16 v1, 0x14

    move-wide v2, v12

    invoke-static/range {v1 .. v11}, Landroid/bluetooth/SocketMetrics;->logSocketConnect(IJILandroid/bluetooth/BluetoothDevice;IZJJ)V

    .line 514
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unable to send RPC: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 515
    invoke-virtual {v14}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x14

    invoke-direct {v1, v3, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 492
    .end local v14    # "e":Landroid/os/RemoteException;
    :catch_161
    move-exception v1

    move-object v14, v1

    .line 493
    .local v14, "e":Landroid/bluetooth/BluetoothSocketException;
    nop

    .line 494
    invoke-virtual {v14}, Landroid/bluetooth/BluetoothSocketException;->getErrorCode()I

    move-result v1

    iget v4, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    iget v6, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    iget-boolean v7, p0, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    iget-wide v8, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    iget-wide v10, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationLatencyNanos:J

    .line 493
    move-wide v2, v12

    invoke-static/range {v1 .. v11}, Landroid/bluetooth/SocketMetrics;->logSocketConnect(IJILandroid/bluetooth/BluetoothDevice;IZJJ)V

    .line 502
    throw v14

    .line 444
    .end local v14    # "e":Landroid/bluetooth/BluetoothSocketException;
    :cond_179
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    throw v1
.end method

.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 338
    :try_start_0
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_8

    .line 340
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 341
    nop

    .line 342
    return-void

    .line 340
    :catchall_8
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 341
    throw v0
.end method

.method public whitelist getConnectionType()I
    .registers 3

    .line 790
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_7

    .line 792
    const/4 v0, 0x3

    return v0

    .line 794
    :cond_7
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    return v0
.end method

.method public whitelist getInputStream()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mInputStream:Landroid/bluetooth/BluetoothInputStream;

    return-object v0
.end method

.method public blacklist getL2capLocalChannelId()I
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 859
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothService()Landroid/bluetooth/IBluetooth;

    move-result-object v0

    .line 860
    .local v0, "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    if-eqz v0, :cond_90

    .line 864
    :try_start_a
    invoke-interface {v0}, Landroid/bluetooth/IBluetooth;->getSocketManager()Landroid/bluetooth/IBluetoothSocketManager;

    move-result-object v1

    .line 865
    .local v1, "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    if-eqz v1, :cond_41

    .line 868
    nop

    .line 869
    invoke-static {}, Landroid/content/AttributionSource;->myAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    .line 868
    invoke-interface {v1, v2}, Landroid/bluetooth/IBluetoothSocketManager;->checkPermissionForL2capChannelInfo(Landroid/content/AttributionSource;)Z

    move-result v2
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_19} :catch_49

    if-eqz v2, :cond_39

    .line 876
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    nop

    .line 877
    iget v1, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_32

    .line 880
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v2, Landroid/bluetooth/BluetoothSocket$SocketState;->CONNECTED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v1, v2, :cond_2a

    .line 883
    iget v1, p0, Landroid/bluetooth/BluetoothSocket;->mL2capLocalCid:I

    return v1

    .line 881
    :cond_2a
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    throw v1

    .line 878
    :cond_32
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    throw v1

    .line 870
    .restart local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    :cond_39
    :try_start_39
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Need BLUETOOTH_CONNECT and BLUETOOTH_PRIVILEGED Permission"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2

    .line 866
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_41
    new-instance v2, Landroid/bluetooth/BluetoothSocketException;

    const/16 v3, 0x10

    invoke-direct {v2, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_49} :catch_49

    .line 873
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catch_49
    move-exception v1

    .line 874
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BluetoothSocket"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 875
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unable to send RPC: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 861
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_90
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    throw v1
.end method

.method public blacklist getL2capRemoteChannelId()I
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 901
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothService()Landroid/bluetooth/IBluetooth;

    move-result-object v0

    .line 902
    .local v0, "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    if-eqz v0, :cond_90

    .line 906
    :try_start_a
    invoke-interface {v0}, Landroid/bluetooth/IBluetooth;->getSocketManager()Landroid/bluetooth/IBluetoothSocketManager;

    move-result-object v1

    .line 907
    .local v1, "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    if-eqz v1, :cond_41

    .line 910
    nop

    .line 911
    invoke-static {}, Landroid/content/AttributionSource;->myAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    .line 910
    invoke-interface {v1, v2}, Landroid/bluetooth/IBluetoothSocketManager;->checkPermissionForL2capChannelInfo(Landroid/content/AttributionSource;)Z

    move-result v2
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_19} :catch_49

    if-eqz v2, :cond_39

    .line 918
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    nop

    .line 919
    iget v1, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_32

    .line 922
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v2, Landroid/bluetooth/BluetoothSocket$SocketState;->CONNECTED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v1, v2, :cond_2a

    .line 925
    iget v1, p0, Landroid/bluetooth/BluetoothSocket;->mL2capRemoteCid:I

    return v1

    .line 923
    :cond_2a
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    throw v1

    .line 920
    :cond_32
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    throw v1

    .line 912
    .restart local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    :cond_39
    :try_start_39
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Need BLUETOOTH_CONNECT and BLUETOOTH_PRIVILEGED Permission"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2

    .line 908
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_41
    new-instance v2, Landroid/bluetooth/BluetoothSocketException;

    const/16 v3, 0x10

    invoke-direct {v2, v3}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    .end local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_49} :catch_49

    .line 915
    .end local v1    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local v0    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catch_49
    move-exception v1

    .line 916
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BluetoothSocket"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 917
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unable to send RPC: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 903
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_90
    new-instance v1, Landroid/bluetooth/BluetoothSocketException;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Landroid/bluetooth/BluetoothSocketException;-><init>(I)V

    throw v1
.end method

.method public whitelist getMaxReceivePacketSize()I
    .registers 2

    .line 780
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxRxPacketSize:I

    return v0
.end method

.method public whitelist getMaxTransmitPacketSize()I
    .registers 2

    .line 768
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    return v0
.end method

.method public whitelist getOutputStream()Ljava/io/OutputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mOutputStream:Landroid/bluetooth/BluetoothOutputStream;

    return-object v0
.end method

.method public blacklist getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;
    .registers 2

    .line 930
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mPfd:Landroid/os/ParcelFileDescriptor;

    return-object v0
.end method

.method greylist-max-o getPort()I
    .registers 2

    .line 753
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mPort:I

    return v0
.end method

.method public whitelist getRemoteDevice()Landroid/bluetooth/BluetoothDevice;
    .registers 2

    .line 371
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    return-object v0
.end method

.method blacklist getSocketCreationTime()J
    .registers 3

    .line 757
    iget-wide v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketCreationTimeNanos:J

    return-wide v0
.end method

.method blacklist isAuth()Z
    .registers 2

    .line 416
    iget-boolean v0, p0, Landroid/bluetooth/BluetoothSocket;->mAuth:Z

    return v0
.end method

.method public whitelist isConnected()Z
    .registers 3

    .line 408
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v1, Landroid/bluetooth/BluetoothSocket$SocketState;->CONNECTED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method greylist-max-o read([BII)I
    .registers 10
    .param p1, "b"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 632
    const/4 v0, 0x0

    .line 633
    .local v0, "ret":I
    sget-boolean v1, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    const-string v2, "BluetoothSocket"

    if-eqz v1, :cond_29

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "read in:  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " len: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    :cond_29
    iget v1, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v3, 0x3

    const-string v4, " length:"

    if-eq v1, v3, :cond_60

    iget v1, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v3, 0x4

    if-ne v1, v3, :cond_36

    goto :goto_60

    .line 664
    :cond_36
    sget-boolean v1, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v1, :cond_58

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "default: read(): offset: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    :cond_58
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    goto/16 :goto_e8

    .line 635
    :cond_60
    :goto_60
    move v1, p3

    .line 636
    .local v1, "bytesToRead":I
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v3, :cond_8f

    .line 637
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "l2cap: read(): offset: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "mL2capBuffer= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    :cond_8f
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    if-nez v3, :cond_96

    .line 647
    invoke-direct {p0}, Landroid/bluetooth/BluetoothSocket;->createL2capRxBuffer()V

    .line 649
    :cond_96
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-nez v3, :cond_af

    .line 650
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v3, :cond_a7

    const-string v3, "l2cap buffer empty, refilling..."

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 651
    :cond_a7
    invoke-direct {p0}, Landroid/bluetooth/BluetoothSocket;->fillL2capRxBuffer()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_af

    .line 652
    return v4

    .line 655
    :cond_af
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-le v1, v3, :cond_bd

    .line 656
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 658
    :cond_bd
    sget-boolean v3, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v3, :cond_e1

    .line 659
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get(): offset: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bytesToRead: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    :cond_e1
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mL2capBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1, p2, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 662
    move v0, v1

    .line 663
    .end local v1    # "bytesToRead":I
    nop

    .line 667
    :goto_e8
    if-ltz v0, :cond_111

    .line 670
    sget-boolean v1, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v1, :cond_110

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "read out:  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketIS:Ljava/io/InputStream;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ret: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    :cond_110
    return v0

    .line 668
    :cond_111
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bt socket closed, read return: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method greylist-max-o removeChannel()V
    .registers 1

    .line 750
    return-void
.end method

.method public greylist-max-o requestMaximumTxDataLength()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 821
    const-string v0, "BluetoothSocket"

    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v1, :cond_89

    .line 826
    :try_start_6
    iget-object v1, p0, Landroid/bluetooth/BluetoothSocket;->mSocketState:Landroid/bluetooth/BluetoothSocket$SocketState;

    sget-object v2, Landroid/bluetooth/BluetoothSocket$SocketState;->CLOSED:Landroid/bluetooth/BluetoothSocket$SocketState;

    if-eq v1, v2, :cond_3c

    .line 829
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothService()Landroid/bluetooth/IBluetooth;

    move-result-object v1

    .line 830
    .local v1, "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    if-eqz v1, :cond_34

    .line 834
    sget-boolean v2, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v2, :cond_1f

    const-string v2, "requestMaximumTxDataLength"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    :cond_1f
    invoke-interface {v1}, Landroid/bluetooth/IBluetooth;->getSocketManager()Landroid/bluetooth/IBluetoothSocketManager;

    move-result-object v2

    .line 836
    .local v2, "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    if-eqz v2, :cond_2c

    .line 837
    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-interface {v2, v3}, Landroid/bluetooth/IBluetoothSocketManager;->requestMaximumTxDataLength(Landroid/bluetooth/BluetoothDevice;)V

    .line 841
    .end local v1    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .end local v2    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    nop

    .line 842
    return-void

    .line 836
    .restart local v1    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local v2    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    :cond_2c
    new-instance v3, Ljava/io/IOException;

    const-string v4, "bt get socket manager failed"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v3

    .line 831
    .end local v2    # "socketManager":Landroid/bluetooth/IBluetoothSocketManager;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_34
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Bluetooth is off"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v2

    .line 827
    .end local v1    # "bluetoothProxy":Landroid/bluetooth/IBluetooth;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :cond_3c
    new-instance v1, Ljava/io/IOException;

    const-string v2, "socket closed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    throw v1
    :try_end_44
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_44} :catch_44

    .line 838
    .restart local p0    # "this":Landroid/bluetooth/BluetoothSocket;
    :catch_44
    move-exception v1

    .line 839
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unable to send RPC: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 822
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_89
    new-instance v0, Ljava/io/IOException;

    const-string v1, "requestMaximumTxDataLength is called on null device"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o setExcludeSdp(Z)V
    .registers 2
    .param p1, "excludeSdp"    # Z

    .line 808
    iput-boolean p1, p0, Landroid/bluetooth/BluetoothSocket;->mExcludeSdp:Z

    .line 809
    return-void
.end method

.method greylist-max-o setServiceName(Ljava/lang/String;)V
    .registers 2
    .param p1, "name"    # Ljava/lang/String;

    .line 412
    iput-object p1, p0, Landroid/bluetooth/BluetoothSocket;->mServiceName:Ljava/lang/String;

    .line 413
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 1050
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/bluetooth/BluetoothUtils;->toAnonymizedAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method greylist-max-o write([BII)I
    .registers 10
    .param p1, "b"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 681
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    const-string v1, " length: "

    const-string v2, "BluetoothSocket"

    if-eqz v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "write: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 682
    :cond_28
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v3, 0x3

    if-eq v0, v3, :cond_39

    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mType:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_33

    goto :goto_39

    .line 704
    :cond_33
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_74

    .line 683
    :cond_39
    :goto_39
    iget v0, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    if-gt p3, v0, :cond_43

    .line 684
    iget-object v0, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_74

    .line 686
    :cond_43
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->DBG:Z

    if-eqz v0, :cond_5f

    .line 687
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WARNING: Write buffer larger than L2CAP packet size!\nPacket will be divided into SDU packets of size "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    :cond_5f
    move v0, p2

    .line 694
    .local v0, "tmpOffset":I
    move v3, p3

    .line 695
    .local v3, "bytesToWrite":I
    :goto_61
    if-lez v3, :cond_73

    .line 697
    iget v4, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    if-le v3, v4, :cond_6a

    iget v4, p0, Landroid/bluetooth/BluetoothSocket;->mMaxTxPacketSize:I

    goto :goto_6b

    :cond_6a
    move v4, v3

    .line 698
    .local v4, "tmpLength":I
    :goto_6b
    iget-object v5, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    invoke-virtual {v5, p1, v0, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 699
    add-int/2addr v0, v4

    .line 700
    sub-int/2addr v3, v4

    .line 701
    .end local v4    # "tmpLength":I
    goto :goto_61

    .line 702
    .end local v0    # "tmpOffset":I
    .end local v3    # "bytesToWrite":I
    :cond_73
    nop

    .line 707
    :goto_74
    sget-boolean v0, Landroid/bluetooth/BluetoothSocket;->VDBG:Z

    if-eqz v0, :cond_98

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "write out: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Landroid/bluetooth/BluetoothSocket;->mSocketOS:Ljava/io/OutputStream;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    :cond_98
    return p3
.end method
