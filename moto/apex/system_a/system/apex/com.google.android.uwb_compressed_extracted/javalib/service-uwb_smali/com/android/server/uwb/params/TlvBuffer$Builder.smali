.class public final Lcom/android/server/uwb/params/TlvBuffer$Builder;
.super Ljava/lang/Object;
.source "TlvBuffer.java"


# instance fields
.field mBuffer:Ljava/nio/ByteBuffer;

.field mNoOfParams:I

.field mOrder:Ljava/nio/ByteOrder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x200

    .line 49
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    .line 51
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mOrder:Ljava/nio/ByteOrder;

    return-void
.end method

.method private addHeader(II)V
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lcom/android/server/uwb/config/ConfigParam;->getTagBytes(I)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 119
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    int-to-byte p1, p2

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/uwb/params/TlvBuffer;
    .registers 4

    .line 113
    new-instance v0, Lcom/android/server/uwb/params/TlvBuffer;

    iget-object v1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    iget p0, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    invoke-direct {v0, v1, p0}, Lcom/android/server/uwb/params/TlvBuffer;-><init>([BI)V

    return-object v0
.end method

.method public putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 4

    const/4 v0, 0x1

    .line 59
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->addHeader(II)V

    .line 60
    iget-object p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 61
    iget p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    return-object p0
.end method

.method public putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 4

    .line 71
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->addHeader(II)V

    .line 72
    iget-object p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 73
    iget p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    return-object p0
.end method

.method public putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 4

    if-nez p2, :cond_3

    return-object p0

    .line 67
    :cond_3
    array-length v0, p2

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    return-object p0
.end method

.method public putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 4

    const/4 v0, 0x4

    .line 99
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->addHeader(II)V

    .line 100
    iget-object p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-static {p2}, Lcom/android/server/uwb/params/TlvUtil;->getLeBytes(I)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 101
    iget p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    return-object p0
.end method

.method public putLong(IJ)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 5

    const/16 v0, 0x8

    .line 106
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->addHeader(II)V

    .line 107
    iget-object p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-static {p2, p3}, Lcom/android/server/uwb/params/TlvUtil;->getLeBytes(J)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 108
    iget p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    return-object p0
.end method

.method public putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 4

    const/4 v0, 0x2

    .line 78
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->addHeader(II)V

    .line 79
    iget-object p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-static {p2}, Lcom/android/server/uwb/params/TlvUtil;->getLeBytes(S)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 80
    iget p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    return-object p0
.end method

.method public putShortArray(II[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 6

    mul-int/lit8 v0, p2, 0x2

    .line 90
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->addHeader(II)V

    const/4 p1, 0x0

    :goto_6
    if-ge p1, p2, :cond_16

    .line 92
    iget-object v0, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    aget-short v1, p3, p1

    invoke-static {v1}, Lcom/android/server/uwb/params/TlvUtil;->getLeBytes(S)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    .line 94
    :cond_16
    iget p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;->mNoOfParams:I

    return-object p0
.end method

.method public putShortArray(I[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;
    .registers 4

    if-nez p2, :cond_3

    return-object p0

    .line 86
    :cond_3
    array-length v0, p2

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShortArray(II[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    return-object p0
.end method
