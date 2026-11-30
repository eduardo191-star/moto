.class final Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;
.super Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;
.source "CodedInputStream.java"


# instance fields
.field private final buffer:[B

.field private bufferSize:I

.field private bufferSizeAfterLimit:I

.field private currentLimit:I

.field private final input:Ljava/io/InputStream;

.field private lastTag:I

.field private pos:I

.field private totalBytesRetired:I


# direct methods
.method private constructor <init>(Ljava/io/InputStream;I)V
    .registers 4

    const/4 v0, 0x0

    .line 2102
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;-><init>(Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$1;)V

    const v0, 0x7fffffff

    .line 2100
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2103
    const-string v0, "input"

    invoke-static {p1, v0}, Lcom/android/wifi/x/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2104
    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 2105
    new-array p1, p2, [B

    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    const/4 p1, 0x0

    .line 2106
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2107
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2108
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/InputStream;ILcom/android/wifi/x/com/google/protobuf/CodedInputStream$1;)V
    .registers 4

    .line 2080
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;-><init>(Ljava/io/InputStream;I)V

    return-void
.end method

.method private static available(Ljava/io/InputStream;)I
    .registers 1

    .line 2142
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result p0
    :try_end_4
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception p0

    .line 2144
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2145
    throw p0
.end method

.method private static read(Ljava/io/InputStream;[BII)I
    .registers 4

    .line 2124
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p0
    :try_end_4
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception p0

    .line 2126
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2127
    throw p0
.end method

.method private readBytesSlowPath(I)Lcom/android/wifi/x/com/google/protobuf/ByteString;
    .registers 6

    .line 3061
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    move-result-object v0

    if-eqz v0, :cond_b

    .line 3065
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/ByteString;->copyFrom([B)Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0

    .line 3068
    :cond_b
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3069
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v2, v1, v0

    .line 3072
    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    const/4 v1, 0x0

    .line 3073
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3074
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v3, p1, v2

    .line 3081
    invoke-direct {p0, v3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    move-result-object v3

    .line 3084
    new-array p1, p1, [B

    .line 3087
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {p0, v0, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3091
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 3092
    array-length v3, v0

    invoke-static {v0, v1, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3093
    array-length v0, v0

    add-int/2addr v2, v0

    goto :goto_2c

    .line 3096
    :cond_3f
    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/ByteString;->wrap([B)Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method private readRawBytesSlowPath(IZ)[B
    .registers 6

    .line 2926
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    move-result-object v0

    if-eqz v0, :cond_10

    if-eqz p2, :cond_f

    .line 2928
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0

    :cond_f
    return-object v0

    .line 2931
    :cond_10
    iget p2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2932
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v1, v0, p2

    .line 2935
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    const/4 v0, 0x0

    .line 2936
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2937
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v2, p1, v1

    .line 2944
    invoke-direct {p0, v2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    move-result-object v2

    .line 2947
    new-array p1, p1, [B

    .line 2950
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {p0, p2, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2954
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_31
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_44

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    .line 2955
    array-length v2, p2

    invoke-static {p2, v0, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2956
    array-length p2, p2

    add-int/2addr v1, p2

    goto :goto_31

    :cond_44
    return-object p1
.end method

.method private readRawBytesSlowPathOneChunk(I)[B
    .registers 7

    if-nez p1, :cond_5

    .line 2971
    sget-object p0, Lcom/android/wifi/x/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    :cond_5
    if-ltz p1, :cond_6a

    .line 2978
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int v2, v0, v1

    add-int/2addr v2, p1

    .line 2979
    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->sizeLimit:I

    sub-int v3, v2, v3

    if-gtz v3, :cond_65

    .line 2984
    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt v2, v3, :cond_5b

    .line 2990
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v0, v1

    sub-int v1, p1, v0

    const/16 v2, 0x1000

    if-lt v1, v2, :cond_2c

    .line 2994
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    invoke-static {v2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->available(Ljava/io/InputStream;)I

    move-result v2

    if-gt v1, v2, :cond_2a

    goto :goto_2c

    :cond_2a
    const/4 p0, 0x0

    return-object p0

    .line 2997
    :cond_2c
    :goto_2c
    new-array v1, p1, [B

    .line 3000
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3001
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3002
    iput v4, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3003
    iput v4, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    :goto_41
    if-ge v0, p1, :cond_5a

    .line 3008
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    sub-int v3, p1, v0

    invoke-static {v2, v1, v0, v3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->read(Ljava/io/InputStream;[BII)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_55

    .line 3012
    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v0, v2

    goto :goto_41

    .line 3010
    :cond_55
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_5a
    return-object v1

    :cond_5b
    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    .line 2986
    invoke-virtual {p0, v3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 2987
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2980
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2974
    :cond_6a
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;
    .registers 8

    .line 3035
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    if-lez p1, :cond_2e

    const/16 v1, 0x1000

    .line 3039
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_10
    if-ge v3, v1, :cond_29

    .line 3042
    iget-object v4, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    sub-int v5, v1, v3

    invoke-virtual {v4, v2, v3, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_24

    .line 3046
    iget v5, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v5, v4

    iput v5, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v3, v4

    goto :goto_10

    .line 3044
    :cond_24
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_29
    sub-int/2addr p1, v1

    .line 3050
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_2e
    return-object v0
.end method

.method private recomputeBufferSizeAfterLimit()V
    .registers 4

    .line 2765
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2766
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    .line 2767
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-le v1, v2, :cond_15

    sub-int/2addr v1, v2

    .line 2769
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    sub-int/2addr v0, v1

    .line 2770
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    return-void

    :cond_15
    const/4 v0, 0x0

    .line 2772
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    return-void
.end method

.method private refillBuffer(I)V
    .registers 4

    .line 2817
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 2820
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->sizeLimit:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v0, v1

    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, p0

    if-le p1, v0, :cond_15

    .line 2821
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2823
    :cond_15
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_1a
    return-void
.end method

.method private static skip(Ljava/io/InputStream;J)J
    .registers 3

    .line 2133
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p0
    :try_end_4
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return-wide p0

    :catch_5
    move-exception p0

    .line 2135
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2136
    throw p0
.end method

.method private skipRawBytesSlowPath(I)V
    .registers 9

    if-ltz p1, :cond_92

    .line 3118
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int v2, v0, v1

    add-int/2addr v2, p1

    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt v2, v3, :cond_88

    add-int/2addr v0, v1

    .line 3128
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3129
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 3130
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 3131
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    :goto_18
    if-ge v0, p1, :cond_62

    sub-int v1, p1, v0

    .line 3136
    :try_start_1c
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    int-to-long v3, v1

    invoke-static {v2, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skip(Ljava/io/InputStream;J)J

    move-result-wide v1

    const-wide/16 v5, 0x0

    cmp-long v5, v1, v5

    if-ltz v5, :cond_33

    cmp-long v3, v1, v3

    if-gtz v3, :cond_33

    if-nez v5, :cond_30

    goto :goto_62

    :cond_30
    long-to-int v1, v1

    add-int/2addr v0, v1

    goto :goto_18

    .line 3138
    :cond_33
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 3139
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "#skip returned invalid result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\nThe InputStream implementation is buggy."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_58
    .catchall {:try_start_1c .. :try_end_58} :catchall_58

    :catchall_58
    move-exception p1

    .line 3153
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3154
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 3155
    throw p1

    .line 3153
    :cond_62
    :goto_62
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3154
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    if-ge v0, p1, :cond_87

    .line 3159
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int v1, v0, v1

    .line 3160
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    const/4 v0, 0x1

    .line 3164
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    :goto_78
    sub-int v2, p1, v1

    .line 3165
    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-le v2, v3, :cond_85

    add-int/2addr v1, v3

    .line 3167
    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3168
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    goto :goto_78

    .line 3171
    :cond_85
    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    :cond_87
    return-void

    :cond_88
    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    .line 3120
    invoke-virtual {p0, v3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 3122
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 3115
    :cond_92
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private skipRawVarint()V
    .registers 3

    .line 2582
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    const/16 v1, 0xa

    if-lt v0, v1, :cond_d

    .line 2583
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarintFastPath()V

    return-void

    .line 2585
    :cond_d
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarintSlowPath()V

    return-void
.end method

.method private skipRawVarintFastPath()V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_15

    .line 2591
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    aget-byte v1, v1, v2

    if-ltz v1, :cond_12

    return-void

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2595
    :cond_15
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private skipRawVarintSlowPath()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_f

    .line 2600
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawByte()B

    move-result v1

    if-ltz v1, :cond_c

    return-void

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2604
    :cond_f
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private tryRefillBuffer(I)Z
    .registers 9

    .line 2837
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int v1, v0, p1

    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-le v1, v2, :cond_8d

    .line 2845
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->sizeLimit:I

    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v1, v3

    sub-int/2addr v1, v0

    const/4 v4, 0x0

    if-le p1, v1, :cond_12

    return v4

    :cond_12
    add-int/2addr v3, v0

    add-int/2addr v3, p1

    .line 2850
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-le v3, v1, :cond_19

    return v4

    :cond_19
    if-lez v0, :cond_2f

    if-le v2, v0, :cond_23

    .line 2862
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    sub-int/2addr v2, v0

    invoke-static {v1, v0, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2864
    :cond_23
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2865
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2866
    iput v4, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2870
    :cond_2f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    array-length v3, v1

    sub-int/2addr v3, v2

    iget v5, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->sizeLimit:I

    iget v6, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v5, v6

    sub-int/2addr v5, v2

    .line 2875
    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 2871
    invoke-static {v0, v1, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->read(Ljava/io/InputStream;[BII)I

    move-result v0

    if-eqz v0, :cond_68

    const/4 v1, -0x1

    if-lt v0, v1, :cond_68

    .line 2880
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    array-length v1, v1

    if-gt v0, v1, :cond_68

    if-lez v0, :cond_67

    .line 2888
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2889
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 2890
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ge v0, p1, :cond_65

    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result p0

    if-eqz p0, :cond_64

    goto :goto_65

    :cond_64
    return v4

    :cond_65
    :goto_65
    const/4 p0, 0x1

    return p0

    :cond_67
    return v4

    .line 2881
    :cond_68
    new-instance p1, Ljava/lang/IllegalStateException;

    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 2882
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 2881
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 2882
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "#read(byte[]) returned invalid result: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\nThe InputStream implementation is buggy."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2838
    :cond_8d
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refillBuffer() called when "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bytes were already available in buffer"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public checkLastTagWas(I)V
    .registers 2

    .line 2167
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    if-ne p0, p1, :cond_5

    return-void

    .line 2168
    :cond_5
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public getTotalBytesRead()I
    .registers 2

    .line 2799
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, p0

    return v0
.end method

.method public isAtEnd()Z
    .registers 3

    .line 2794
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result p0

    if-nez p0, :cond_e

    return v0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public popLimit(I)V
    .registers 2

    .line 2778
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2779
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    return-void
.end method

.method public pushLimit(I)I
    .registers 4

    if-ltz p1, :cond_1e

    .line 2748
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v1

    add-int/2addr p1, v0

    if-ltz p1, :cond_19

    .line 2753
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt p1, v0, :cond_14

    .line 2757
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2759
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    return v0

    .line 2755
    :cond_14
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2751
    :cond_19
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2746
    :cond_1e
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readBool()Z
    .registers 5

    .line 2321
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public readBytes()Lcom/android/wifi/x/com/google/protobuf/ByteString;
    .registers 4

    .line 2449
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2450
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_19

    if-lez v0, :cond_19

    .line 2453
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {v1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/ByteString;->copyFrom([BII)Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object v1

    .line 2454
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-object v1

    :cond_19
    if-nez v0, :cond_1e

    .line 2458
    sget-object p0, Lcom/android/wifi/x/com/google/protobuf/ByteString;->EMPTY:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    return-object p0

    :cond_1e
    if-ltz v0, :cond_25

    .line 2463
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readBytesSlowPath(I)Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0

    .line 2461
    :cond_25
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readDouble()D
    .registers 3

    .line 2286
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public readEnum()I
    .registers 1

    .line 2513
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    return p0
.end method

.method public readFixed32()I
    .registers 1

    .line 2316
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result p0

    return p0
.end method

.method public readFixed64()J
    .registers 3

    .line 2311
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readFloat()F
    .registers 1

    .line 2291
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public readInt32()I
    .registers 1

    .line 2306
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    return p0
.end method

.method public readInt64()J
    .registers 3

    .line 2301
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readRawByte()B
    .registers 4

    .line 2898
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    .line 2899
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2901
    :cond_a
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    aget-byte p0, v0, v1

    return p0
.end method

.method public readRawLittleEndian32()I
    .registers 4

    .line 2695
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2697
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    const/4 v2, 0x4

    if-ge v1, v2, :cond_d

    .line 2698
    invoke-direct {p0, v2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2699
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2702
    :cond_d
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v2, v0, 0x4

    .line 2703
    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2704
    aget-byte p0, v1, v0

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr p0, v2

    add-int/lit8 v2, v0, 0x2

    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr p0, v2

    add-int/lit8 v0, v0, 0x3

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method public readRawLittleEndian64()J
    .registers 10

    .line 2712
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2714
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_e

    .line 2715
    invoke-direct {p0, v2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2716
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2719
    :cond_e
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v3, v0, 0x8

    .line 2720
    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2721
    aget-byte p0, v1, v0

    int-to-long v3, p0

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    add-int/lit8 p0, v0, 0x1

    aget-byte p0, v1, p0

    int-to-long v7, p0

    and-long/2addr v7, v5

    shl-long/2addr v7, v2

    or-long v2, v3, v7

    add-int/lit8 p0, v0, 0x2

    aget-byte p0, v1, p0

    int-to-long v7, p0

    and-long/2addr v7, v5

    const/16 p0, 0x10

    shl-long/2addr v7, p0

    or-long/2addr v2, v7

    add-int/lit8 p0, v0, 0x3

    aget-byte p0, v1, p0

    int-to-long v7, p0

    and-long/2addr v7, v5

    const/16 p0, 0x18

    shl-long/2addr v7, p0

    or-long/2addr v2, v7

    add-int/lit8 p0, v0, 0x4

    aget-byte p0, v1, p0

    int-to-long v7, p0

    and-long/2addr v7, v5

    const/16 p0, 0x20

    shl-long/2addr v7, p0

    or-long/2addr v2, v7

    add-int/lit8 p0, v0, 0x5

    aget-byte p0, v1, p0

    int-to-long v7, p0

    and-long/2addr v7, v5

    const/16 p0, 0x28

    shl-long/2addr v7, p0

    or-long/2addr v2, v7

    add-int/lit8 p0, v0, 0x6

    aget-byte p0, v1, p0

    int-to-long v7, p0

    and-long/2addr v7, v5

    const/16 p0, 0x30

    shl-long/2addr v7, p0

    or-long/2addr v2, v7

    add-int/lit8 v0, v0, 0x7

    aget-byte p0, v1, v0

    int-to-long v0, p0

    and-long/2addr v0, v5

    const/16 p0, 0x38

    shl-long/2addr v0, p0

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public readRawVarint32()I
    .registers 8

    .line 2543
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2545
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v1, v0, :cond_7

    goto :goto_6b

    .line 2549
    :cond_7
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v3, v0, 0x1

    .line 2551
    aget-byte v4, v2, v0

    if-ltz v4, :cond_12

    .line 2552
    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return v4

    :cond_12
    sub-int/2addr v1, v3

    const/16 v5, 0x9

    if-ge v1, v5, :cond_18

    goto :goto_6b

    :cond_18
    add-int/lit8 v1, v0, 0x2

    .line 2556
    aget-byte v3, v2, v3

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v3, v4

    if-gez v3, :cond_24

    xor-int/lit8 v0, v3, -0x80

    goto :goto_79

    :cond_24
    add-int/lit8 v4, v0, 0x3

    .line 2558
    aget-byte v1, v2, v1

    shl-int/lit8 v1, v1, 0xe

    xor-int/2addr v1, v3

    if-ltz v1, :cond_31

    xor-int/lit16 v0, v1, 0x3f80

    :goto_2f
    move v1, v4

    goto :goto_79

    :cond_31
    add-int/lit8 v3, v0, 0x4

    .line 2560
    aget-byte v4, v2, v4

    shl-int/lit8 v4, v4, 0x15

    xor-int/2addr v1, v4

    if-gez v1, :cond_40

    const v0, -0x1fc080

    xor-int/2addr v0, v1

    :goto_3e
    move v1, v3

    goto :goto_79

    :cond_40
    add-int/lit8 v4, v0, 0x5

    .line 2563
    aget-byte v3, v2, v3

    shl-int/lit8 v5, v3, 0x1c

    xor-int/2addr v1, v5

    const v5, 0xfe03f80

    xor-int/2addr v1, v5

    if-gez v3, :cond_75

    add-int/lit8 v3, v0, 0x6

    .line 2566
    aget-byte v4, v2, v4

    if-gez v4, :cond_77

    add-int/lit8 v4, v0, 0x7

    aget-byte v3, v2, v3

    if-gez v3, :cond_75

    add-int/lit8 v3, v0, 0x8

    aget-byte v4, v2, v4

    if-gez v4, :cond_77

    add-int/lit8 v4, v0, 0x9

    aget-byte v3, v2, v3

    if-gez v3, :cond_75

    add-int/lit8 v0, v0, 0xa

    aget-byte v2, v2, v4

    if-gez v2, :cond_71

    .line 2578
    :goto_6b
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    long-to-int p0, v0

    return p0

    :cond_71
    move v6, v1

    move v1, v0

    move v0, v6

    goto :goto_79

    :cond_75
    move v0, v1

    goto :goto_2f

    :cond_77
    move v0, v1

    goto :goto_3e

    .line 2575
    :goto_79
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return v0
.end method

.method public readRawVarint64()J
    .registers 13

    .line 2622
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2624
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v1, v0, :cond_8

    goto/16 :goto_ba

    .line 2628
    :cond_8
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v3, v0, 0x1

    .line 2631
    aget-byte v4, v2, v0

    if-ltz v4, :cond_14

    .line 2632
    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    int-to-long v0, v4

    return-wide v0

    :cond_14
    sub-int/2addr v1, v3

    const/16 v5, 0x9

    if-ge v1, v5, :cond_1b

    goto/16 :goto_ba

    :cond_1b
    add-int/lit8 v1, v0, 0x2

    .line 2636
    aget-byte v3, v2, v3

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v3, v4

    if-gez v3, :cond_29

    xor-int/lit8 v0, v3, -0x80

    int-to-long v2, v0

    goto/16 :goto_c1

    :cond_29
    add-int/lit8 v4, v0, 0x3

    .line 2638
    aget-byte v1, v2, v1

    shl-int/lit8 v1, v1, 0xe

    xor-int/2addr v1, v3

    if-ltz v1, :cond_38

    xor-int/lit16 v0, v1, 0x3f80

    int-to-long v2, v0

    move v1, v4

    goto/16 :goto_c1

    :cond_38
    add-int/lit8 v3, v0, 0x4

    .line 2640
    aget-byte v4, v2, v4

    shl-int/lit8 v4, v4, 0x15

    xor-int/2addr v1, v4

    if-gez v1, :cond_4b

    const v0, -0x1fc080

    xor-int/2addr v0, v1

    int-to-long v0, v0

    move-wide v10, v0

    move v1, v3

    move-wide v2, v10

    goto/16 :goto_c1

    :cond_4b
    int-to-long v4, v1

    add-int/lit8 v1, v0, 0x5

    .line 2642
    aget-byte v3, v2, v3

    int-to-long v6, v3

    const/16 v3, 0x1c

    shl-long/2addr v6, v3

    xor-long v3, v4, v6

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_62

    const-wide/32 v5, 0xfe03f80

    :goto_5f
    xor-long v2, v3, v5

    goto :goto_c1

    :cond_62
    add-int/lit8 v7, v0, 0x6

    .line 2644
    aget-byte v1, v2, v1

    int-to-long v8, v1

    const/16 v1, 0x23

    shl-long/2addr v8, v1

    xor-long/2addr v3, v8

    cmp-long v1, v3, v5

    if-gez v1, :cond_78

    const-wide v0, -0x7f01fc080L

    :goto_74
    xor-long v2, v3, v0

    move v1, v7

    goto :goto_c1

    :cond_78
    add-int/lit8 v1, v0, 0x7

    .line 2646
    aget-byte v7, v2, v7

    int-to-long v7, v7

    const/16 v9, 0x2a

    shl-long/2addr v7, v9

    xor-long/2addr v3, v7

    cmp-long v7, v3, v5

    if-ltz v7, :cond_8b

    const-wide v5, 0x3f80fe03f80L

    goto :goto_5f

    :cond_8b
    add-int/lit8 v7, v0, 0x8

    .line 2648
    aget-byte v1, v2, v1

    int-to-long v8, v1

    const/16 v1, 0x31

    shl-long/2addr v8, v1

    xor-long/2addr v3, v8

    cmp-long v1, v3, v5

    if-gez v1, :cond_9e

    const-wide v0, -0x1fc07f01fc080L

    goto :goto_74

    :cond_9e
    add-int/lit8 v1, v0, 0x9

    .line 2658
    aget-byte v7, v2, v7

    int-to-long v7, v7

    const/16 v9, 0x38

    shl-long/2addr v7, v9

    xor-long/2addr v3, v7

    const-wide v7, 0xfe03f80fe03f80L

    xor-long/2addr v3, v7

    cmp-long v7, v3, v5

    if-gez v7, :cond_c0

    add-int/lit8 v0, v0, 0xa

    .line 2669
    aget-byte v1, v2, v1

    int-to-long v1, v1

    cmp-long v1, v1, v5

    if-gez v1, :cond_bf

    .line 2677
    :goto_ba
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    return-wide v0

    :cond_bf
    move v1, v0

    :cond_c0
    move-wide v2, v3

    .line 2674
    :goto_c1
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-wide v2
.end method

.method readRawVarint64SlowPath()J
    .registers 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 2684
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawByte()B

    move-result v3

    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_15

    return-wide v0

    :cond_15
    add-int/lit8 v2, v2, 0x7

    goto :goto_3

    .line 2690
    :cond_18
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readSFixed32()I
    .registers 1

    .line 2518
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result p0

    return p0
.end method

.method public readSFixed64()J
    .registers 3

    .line 2523
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readSInt32()I
    .registers 1

    .line 2528
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    invoke-static {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result p0

    return p0
.end method

.method public readSInt64()J
    .registers 3

    .line 2533
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public readString()Ljava/lang/String;
    .registers 6

    .line 2326
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    if-lez v0, :cond_1c

    .line 2327
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1c

    .line 2330
    new-instance v1, Ljava/lang/String;

    iget-object v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    sget-object v4, Lcom/android/wifi/x/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v2, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2331
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-object v1

    :cond_1c
    if-nez v0, :cond_21

    .line 2335
    const-string p0, ""

    return-object p0

    :cond_21
    if-ltz v0, :cond_48

    .line 2340
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-gt v0, v1, :cond_3b

    .line 2341
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2342
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sget-object v4, Lcom/android/wifi/x/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2343
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-object v1

    .line 2347
    :cond_3b
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object p0

    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1

    .line 2338
    :cond_48
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readStringRequireUtf8()Ljava/lang/String;
    .registers 5

    .line 2352
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2354
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2356
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v3, v2, v1

    if-gt v0, v3, :cond_15

    if-lez v0, :cond_15

    .line 2359
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int v3, v1, v0

    .line 2360
    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    goto :goto_2b

    :cond_15
    if-nez v0, :cond_1a

    .line 2363
    const-string p0, ""

    return-object p0

    :cond_1a
    if-ltz v0, :cond_30

    const/4 v1, 0x0

    if-gt v0, v2, :cond_27

    .line 2367
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2368
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2370
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    goto :goto_2b

    .line 2373
    :cond_27
    invoke-direct {p0, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object v2

    .line 2376
    :goto_2b
    invoke-static {v2, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/Utf8;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2365
    :cond_30
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readTag()I
    .registers 2

    .line 2151
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 2152
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    return v0

    .line 2156
    :cond_a
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    .line 2157
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_19

    .line 2162
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    return p0

    .line 2160
    :cond_19
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readUInt32()I
    .registers 1

    .line 2508
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    return p0
.end method

.method public readUInt64()J
    .registers 3

    .line 2296
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public skipField(I)Z
    .registers 6

    .line 2179
    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_40

    if-eq v0, v1, :cond_3a

    const/4 v2, 0x2

    if-eq v0, v2, :cond_32

    const/4 v2, 0x3

    const/4 v3, 0x4

    if-eq v0, v2, :cond_23

    if-eq v0, v3, :cond_1e

    const/4 p1, 0x5

    if-ne v0, p1, :cond_19

    .line 2198
    invoke-virtual {p0, v3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    return v1

    .line 2201
    :cond_19
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 2195
    :cond_1e
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->checkValidEndTag()V

    const/4 p0, 0x0

    return p0

    .line 2190
    :cond_23
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->skipMessage()V

    .line 2192
    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result p1

    invoke-static {p1, v3}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p1

    .line 2191
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    return v1

    .line 2187
    :cond_32
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    return v1

    :cond_3a
    const/16 p1, 0x8

    .line 2184
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    return v1

    .line 2181
    :cond_40
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarint()V

    return v1
.end method

.method public skipRawBytes(I)V
    .registers 4

    .line 3101
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_d

    if-ltz p1, :cond_d

    add-int/2addr v1, p1

    .line 3103
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-void

    .line 3105
    :cond_d
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytesSlowPath(I)V

    return-void
.end method
