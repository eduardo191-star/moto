.class public Lcom/android/server/wifi/util/ByteArrayRingBuffer;
.super Ljava/lang/Object;
.source "ByteArrayRingBuffer.java"


# instance fields
.field private mArrayList:Ljava/util/ArrayList;

.field private mBytesUsed:I

.field private mMaxBytes:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_13

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mArrayList:Ljava/util/ArrayList;

    .line 39
    iput p1, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mMaxBytes:I

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mBytesUsed:I

    return-void

    .line 36
    :cond_13
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    throw p0
.end method

.method private pruneToSize(I)V
    .registers 6

    .line 90
    iget v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mBytesUsed:I

    const/4 v1, 0x0

    move v2, v1

    .line 92
    :goto_4
    iget-object v3, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1b

    if-le v0, p1, :cond_1b

    .line 93
    iget-object v3, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    sub-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 96
    :cond_1b
    iget-object p1, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {p1, v1, v2}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 97
    iput v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mBytesUsed:I

    return-void
.end method


# virtual methods
.method public appendBuffer([B)Z
    .registers 4

    .line 53
    iget v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mMaxBytes:I

    array-length v1, p1

    sub-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->pruneToSize(I)V

    .line 54
    iget v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mBytesUsed:I

    array-length v1, p1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mMaxBytes:I

    if-le v0, v1, :cond_11

    const/4 p0, 0x0

    return p0

    .line 58
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    iget v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mBytesUsed:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mBytesUsed:I

    const/4 p0, 0x1

    return p0
.end method

.method public getBuffer(I)[B
    .registers 2

    .line 69
    iget-object p0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public getNumBuffers()I
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public resize(I)V
    .registers 2

    .line 85
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->pruneToSize(I)V

    .line 86
    iput p1, p0, Lcom/android/server/wifi/util/ByteArrayRingBuffer;->mMaxBytes:I

    return-void
.end method
