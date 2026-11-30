.class final Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StreamDecoder"
.end annotation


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

    .line 2014
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$1;)V

    const v0, 0x7fffffff

    .line 2012
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2015
    const-string v0, "input"

    invoke-static {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2016
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 2017
    new-array p1, p2, [B

    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    const/4 p1, 0x0

    .line 2018
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2019
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2020
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/InputStream;ILcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$1;)V
    .registers 4

    .line 1993
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;-><init>(Ljava/io/InputStream;I)V

    return-void
.end method

.method private static available(Ljava/io/InputStream;)I
    .registers 1

    .line 2054
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result p0
    :try_end_4
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception p0

    .line 2056
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2057
    throw p0
.end method

.method private static read(Ljava/io/InputStream;[BII)I
    .registers 4

    .line 2036
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p0
    :try_end_4
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception p0

    .line 2038
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2039
    throw p0
.end method

.method private readBytesSlowPath(I)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 6

    .line 2967
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    move-result-object v0

    if-eqz v0, :cond_b

    .line 2971
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFrom([B)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0

    .line 2974
    :cond_b
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2975
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v2, v1, v0

    .line 2978
    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    const/4 v1, 0x0

    .line 2979
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2980
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v3, p1, v2

    .line 2987
    invoke-direct {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    move-result-object v3

    .line 2990
    new-array p1, p1, [B

    .line 2993
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {p0, v0, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2997
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 2998
    array-length v3, v0

    invoke-static {v0, v1, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2999
    array-length v0, v0

    add-int/2addr v2, v0

    goto :goto_2c

    .line 3002
    :cond_3f
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->wrap([B)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method private readRawBytesSlowPath(IZ)[B
    .registers 6

    .line 2832
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    move-result-object v0

    if-eqz v0, :cond_10

    if-eqz p2, :cond_f

    .line 2834
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0

    :cond_f
    return-object v0

    .line 2837
    :cond_10
    iget p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2838
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v1, v0, p2

    .line 2841
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    const/4 v0, 0x0

    .line 2842
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2843
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v2, p1, v1

    .line 2850
    invoke-direct {p0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    move-result-object v2

    .line 2853
    new-array p1, p1, [B

    .line 2856
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {p0, p2, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2860
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_31
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_44

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    .line 2861
    array-length v2, p2

    invoke-static {p2, v0, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2862
    array-length p2, p2

    add-int/2addr v1, p2

    goto :goto_31

    :cond_44
    return-object p1
.end method

.method private readRawBytesSlowPathOneChunk(I)[B
    .registers 7

    if-nez p1, :cond_5

    .line 2877
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    :cond_5
    if-ltz p1, :cond_6a

    .line 2884
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int v2, v0, v1

    add-int/2addr v2, p1

    .line 2885
    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->sizeLimit:I

    sub-int v3, v2, v3

    if-gtz v3, :cond_65

    .line 2890
    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt v2, v3, :cond_5b

    .line 2896
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v0, v1

    sub-int v1, p1, v0

    const/16 v2, 0x1000

    if-lt v1, v2, :cond_2c

    .line 2900
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->available(Ljava/io/InputStream;)I

    move-result v2

    if-gt v1, v2, :cond_2a

    goto :goto_2c

    :cond_2a
    const/4 p0, 0x0

    return-object p0

    .line 2903
    :cond_2c
    :goto_2c
    new-array v1, p1, [B

    .line 2906
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2907
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2908
    iput v4, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2909
    iput v4, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    :goto_41
    if-ge v0, p1, :cond_5a

    .line 2914
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    sub-int v3, p1, v0

    invoke-static {v2, v1, v0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->read(Ljava/io/InputStream;[BII)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_55

    .line 2918
    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v0, v2

    goto :goto_41

    .line 2916
    :cond_55
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_5a
    return-object v1

    :cond_5b
    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    .line 2892
    invoke-virtual {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 2893
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2886
    :cond_65
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2880
    :cond_6a
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;
    .registers 8

    .line 2941
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    if-lez p1, :cond_2e

    const/16 v1, 0x1000

    .line 2945
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_10
    if-ge v3, v1, :cond_29

    .line 2948
    iget-object v4, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    sub-int v5, v1, v3

    invoke-virtual {v4, v2, v3, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_24

    .line 2952
    iget v5, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v5, v4

    iput v5, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v3, v4

    goto :goto_10

    .line 2950
    :cond_24
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_29
    sub-int/2addr p1, v1

    .line 2956
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_2e
    return-object v0
.end method

.method private recomputeBufferSizeAfterLimit()V
    .registers 4

    .line 2671
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2672
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    .line 2673
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-le v1, v2, :cond_15

    sub-int/2addr v1, v2

    .line 2675
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    sub-int/2addr v0, v1

    .line 2676
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    return-void

    :cond_15
    const/4 v0, 0x0

    .line 2678
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    return-void
.end method

.method private refillBuffer(I)V
    .registers 4

    .line 2723
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 2726
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->sizeLimit:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v0, v1

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, p0

    if-le p1, v0, :cond_15

    .line 2727
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2729
    :cond_15
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_1a
    return-void
.end method

.method private static skip(Ljava/io/InputStream;J)J
    .registers 3

    .line 2045
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p0
    :try_end_4
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return-wide p0

    :catch_5
    move-exception p0

    .line 2047
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2048
    throw p0
.end method

.method private skipRawBytesSlowPath(I)V
    .registers 9

    if-ltz p1, :cond_92

    .line 3024
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int v2, v0, v1

    add-int/2addr v2, p1

    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt v2, v3, :cond_88

    add-int/2addr v0, v1

    .line 3034
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3035
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 3036
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 3037
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    :goto_18
    if-ge v0, p1, :cond_62

    sub-int v1, p1, v0

    .line 3042
    :try_start_1c
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    int-to-long v3, v1

    invoke-static {v2, v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skip(Ljava/io/InputStream;J)J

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

    .line 3044
    :cond_33
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 3045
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

    .line 3059
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3060
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 3061
    throw p1

    .line 3059
    :cond_62
    :goto_62
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3060
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    if-ge v0, p1, :cond_87

    .line 3065
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int v1, v0, v1

    .line 3066
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    const/4 v0, 0x1

    .line 3070
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    :goto_78
    sub-int v2, p1, v1

    .line 3071
    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-le v2, v3, :cond_85

    add-int/2addr v1, v3

    .line 3073
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3074
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    goto :goto_78

    .line 3077
    :cond_85
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    :cond_87
    return-void

    :cond_88
    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    .line 3026
    invoke-virtual {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 3028
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 3021
    :cond_92
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private skipRawVarint()V
    .registers 3

    .line 2492
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    const/16 v1, 0xa

    if-lt v0, v1, :cond_d

    .line 2493
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarintFastPath()V

    return-void

    .line 2495
    :cond_d
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarintSlowPath()V

    return-void
.end method

.method private skipRawVarintFastPath()V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_15

    .line 2501
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    aget-byte v1, v1, v2

    if-ltz v1, :cond_12

    return-void

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2505
    :cond_15
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private skipRawVarintSlowPath()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_f

    .line 2510
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawByte()B

    move-result v1

    if-ltz v1, :cond_c

    return-void

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2514
    :cond_f
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private tryRefillBuffer(I)Z
    .registers 9

    .line 2743
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int v1, v0, p1

    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-le v1, v2, :cond_8a

    .line 2751
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->sizeLimit:I

    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v1, v3

    sub-int/2addr v1, v0

    const/4 v4, 0x0

    if-le p1, v1, :cond_12

    return v4

    :cond_12
    add-int/2addr v3, v0

    add-int/2addr v3, p1

    .line 2756
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-le v3, v1, :cond_19

    return v4

    :cond_19
    if-lez v0, :cond_2f

    if-le v2, v0, :cond_23

    .line 2768
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    sub-int/2addr v2, v0

    invoke-static {v1, v0, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2770
    :cond_23
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2771
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2772
    iput v4, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2776
    :cond_2f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    array-length v3, v1

    sub-int/2addr v3, v2

    iget v5, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->sizeLimit:I

    iget v6, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v5, v6

    sub-int/2addr v5, v2

    .line 2781
    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 2777
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->read(Ljava/io/InputStream;[BII)I

    move-result v0

    if-eqz v0, :cond_65

    const/4 v1, -0x1

    if-lt v0, v1, :cond_65

    .line 2786
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    array-length v1, v1

    if-gt v0, v1, :cond_65

    if-lez v0, :cond_64

    .line 2794
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2795
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 2796
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-lt v0, p1, :cond_5f

    const/4 p0, 0x1

    return p0

    :cond_5f
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result p0

    return p0

    :cond_64
    return v4

    .line 2787
    :cond_65
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 2788
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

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

    .line 2744
    :cond_8a
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refillBuffer() called when "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    .line 2079
    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    if-ne p0, p1, :cond_5

    return-void

    .line 2080
    :cond_5
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public getTotalBytesRead()I
    .registers 2

    .line 2705
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, p0

    return v0
.end method

.method public isAtEnd()Z
    .registers 3

    .line 2700
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result p0

    if-nez p0, :cond_e

    return v0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public popLimit(I)V
    .registers 2

    .line 2684
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2685
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    return-void
.end method

.method public pushLimit(I)I
    .registers 4

    if-ltz p1, :cond_17

    .line 2658
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v1

    add-int/2addr p1, v0

    .line 2659
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt p1, v0, :cond_12

    .line 2663
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2665
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    return v0

    .line 2661
    :cond_12
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 2656
    :cond_17
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readBool()Z
    .registers 5

    .line 2231
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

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

.method public readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 4

    .line 2359
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2360
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_19

    if-lez v0, :cond_19

    .line 2363
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {v1, v2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object v1

    .line 2364
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-object v1

    :cond_19
    if-nez v0, :cond_1e

    .line 2368
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    return-object p0

    :cond_1e
    if-ltz v0, :cond_25

    .line 2373
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readBytesSlowPath(I)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0

    .line 2371
    :cond_25
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readDouble()D
    .registers 3

    .line 2196
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public readEnum()I
    .registers 1

    .line 2423
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    return p0
.end method

.method public readFixed32()I
    .registers 1

    .line 2226
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result p0

    return p0
.end method

.method public readFixed64()J
    .registers 3

    .line 2221
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readFloat()F
    .registers 1

    .line 2201
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public readInt32()I
    .registers 1

    .line 2216
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    return p0
.end method

.method public readInt64()J
    .registers 3

    .line 2211
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readRawByte()B
    .registers 4

    .line 2804
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    .line 2805
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2807
    :cond_a
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    aget-byte p0, v0, v1

    return p0
.end method

.method public readRawLittleEndian32()I
    .registers 4

    .line 2605
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2607
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    const/4 v2, 0x4

    if-ge v1, v2, :cond_d

    .line 2608
    invoke-direct {p0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2609
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2612
    :cond_d
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v2, v0, 0x4

    .line 2613
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2614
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

    .line 2622
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2624
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_e

    .line 2625
    invoke-direct {p0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2626
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2629
    :cond_e
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v3, v0, 0x8

    .line 2630
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2631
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

    .line 2453
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2455
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v1, v0, :cond_7

    goto :goto_6b

    .line 2459
    :cond_7
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v3, v0, 0x1

    .line 2461
    aget-byte v4, v2, v0

    if-ltz v4, :cond_12

    .line 2462
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return v4

    :cond_12
    sub-int/2addr v1, v3

    const/16 v5, 0x9

    if-ge v1, v5, :cond_18

    goto :goto_6b

    :cond_18
    add-int/lit8 v1, v0, 0x2

    .line 2466
    aget-byte v3, v2, v3

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v3, v4

    if-gez v3, :cond_24

    xor-int/lit8 v0, v3, -0x80

    goto :goto_79

    :cond_24
    add-int/lit8 v4, v0, 0x3

    .line 2468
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

    .line 2470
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

    .line 2473
    aget-byte v3, v2, v3

    shl-int/lit8 v5, v3, 0x1c

    xor-int/2addr v1, v5

    const v5, 0xfe03f80

    xor-int/2addr v1, v5

    if-gez v3, :cond_75

    add-int/lit8 v3, v0, 0x6

    .line 2476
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

    .line 2488
    :goto_6b
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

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

    .line 2485
    :goto_79
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return v0
.end method

.method public readRawVarint64()J
    .registers 13

    .line 2532
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2534
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v1, v0, :cond_8

    goto/16 :goto_ba

    .line 2538
    :cond_8
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int/lit8 v3, v0, 0x1

    .line 2541
    aget-byte v4, v2, v0

    if-ltz v4, :cond_14

    .line 2542
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    int-to-long v0, v4

    return-wide v0

    :cond_14
    sub-int/2addr v1, v3

    const/16 v5, 0x9

    if-ge v1, v5, :cond_1b

    goto/16 :goto_ba

    :cond_1b
    add-int/lit8 v1, v0, 0x2

    .line 2546
    aget-byte v3, v2, v3

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v3, v4

    if-gez v3, :cond_29

    xor-int/lit8 v0, v3, -0x80

    int-to-long v2, v0

    goto/16 :goto_c1

    :cond_29
    add-int/lit8 v4, v0, 0x3

    .line 2548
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

    .line 2550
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

    .line 2552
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

    .line 2554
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

    .line 2556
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

    .line 2558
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

    .line 2568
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

    .line 2579
    aget-byte v1, v2, v1

    int-to-long v1, v1

    cmp-long v1, v1, v5

    if-gez v1, :cond_bf

    .line 2587
    :goto_ba
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    return-wide v0

    :cond_bf
    move v1, v0

    :cond_c0
    move-wide v2, v3

    .line 2584
    :goto_c1
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-wide v2
.end method

.method readRawVarint64SlowPath()J
    .registers 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 2594
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawByte()B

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

    .line 2600
    :cond_18
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readSFixed32()I
    .registers 1

    .line 2428
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result p0

    return p0
.end method

.method public readSFixed64()J
    .registers 3

    .line 2433
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readSInt32()I
    .registers 1

    .line 2438
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result p0

    return p0
.end method

.method public readSInt64()J
    .registers 3

    .line 2443
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public readString()Ljava/lang/String;
    .registers 6

    .line 2236
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    if-lez v0, :cond_1c

    .line 2237
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1c

    .line 2240
    new-instance v1, Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    sget-object v4, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v2, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2241
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-object v1

    :cond_1c
    if-nez v0, :cond_21

    .line 2245
    const-string p0, ""

    return-object p0

    :cond_21
    if-ltz v0, :cond_48

    .line 2250
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-gt v0, v1, :cond_3b

    .line 2251
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2252
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sget-object v4, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2253
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-object v1

    .line 2257
    :cond_3b
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object p0

    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1

    .line 2248
    :cond_48
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readStringRequireUtf8()Ljava/lang/String;
    .registers 5

    .line 2262
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2264
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2266
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int v3, v2, v1

    if-gt v0, v3, :cond_15

    if-lez v0, :cond_15

    .line 2269
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int v3, v1, v0

    .line 2270
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    goto :goto_2b

    :cond_15
    if-nez v0, :cond_1a

    .line 2273
    const-string p0, ""

    return-object p0

    :cond_1a
    if-ltz v0, :cond_30

    const/4 v1, 0x0

    if-gt v0, v2, :cond_27

    .line 2277
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2278
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2280
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    goto :goto_2b

    .line 2283
    :cond_27
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object v2

    .line 2286
    :goto_2b
    invoke-static {v2, v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2275
    :cond_30
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readTag()I
    .registers 2

    .line 2063
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 2064
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    return v0

    .line 2068
    :cond_a
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    .line 2069
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_19

    .line 2074
    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    return p0

    .line 2072
    :cond_19
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public readUInt32()I
    .registers 1

    .line 2418
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p0

    return p0
.end method

.method public readUInt64()J
    .registers 3

    .line 2206
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public skipField(I)Z
    .registers 6

    .line 2091
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3d

    if-eq v0, v1, :cond_37

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2f

    const/4 v2, 0x3

    const/4 v3, 0x4

    if-eq v0, v2, :cond_20

    if-eq v0, v3, :cond_1e

    const/4 p1, 0x5

    if-ne v0, p1, :cond_19

    .line 2109
    invoke-virtual {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    return v1

    .line 2112
    :cond_19
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    :cond_1e
    const/4 p0, 0x0

    return p0

    .line 2102
    :cond_20
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->skipMessage()V

    .line 2104
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result p1

    invoke-static {p1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p1

    .line 2103
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    return v1

    .line 2099
    :cond_2f
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    return v1

    :cond_37
    const/16 p1, 0x8

    .line 2096
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    return v1

    .line 2093
    :cond_3d
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarint()V

    return v1
.end method

.method public skipRawBytes(I)V
    .registers 4

    .line 3007
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_d

    if-ltz p1, :cond_d

    add-int/2addr v1, p1

    .line 3009
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return-void

    .line 3011
    :cond_d
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytesSlowPath(I)V

    return-void
.end method
