.class final Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StreamDecoder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$RefillCallback;,
        Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$SkippedDataSink;
    }
.end annotation


# instance fields
.field private final blacklist buffer:[B

.field private blacklist bufferSize:I

.field private blacklist bufferSizeAfterLimit:I

.field private blacklist currentLimit:I

.field private final blacklist input:Ljava/io/InputStream;

.field private blacklist lastTag:I

.field private blacklist pos:I

.field private blacklist refillCallback:Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$RefillCallback;

.field private blacklist totalBytesRetired:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetbuffer(Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetpos(Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;)I
    .registers 1

    iget p0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    return p0
.end method

.method private constructor blacklist <init>(Ljava/io/InputStream;I)V
    .registers 5
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "bufferSize"    # I

    .line 2035
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    .line 2033
    const v1, 0x7fffffff

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2739
    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillCallback:Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$RefillCallback;

    .line 2036
    const-string v0, "input"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2037
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 2038
    new-array v0, p2, [B

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2039
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2040
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2041
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2042
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/io/InputStream;ILandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;-><init>(Ljava/io/InputStream;I)V

    return-void
.end method

.method private static blacklist available(Ljava/io/InputStream;)I
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2075
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v0
    :try_end_4
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    .line 2076
    :catch_5
    move-exception v0

    .line 2077
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2078
    throw v0
.end method

.method private static blacklist read(Ljava/io/InputStream;[BII)I
    .registers 5
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2057
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_4
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    .line 2058
    :catch_5
    move-exception v0

    .line 2059
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2060
    throw v0
.end method

.method private blacklist readBytesSlowPath(I)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 13
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2994
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    move-result-object v0

    .line 2995
    .local v0, "result":[B
    if-eqz v0, :cond_b

    .line 2998
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1

    .line 3001
    :cond_b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3002
    .local v1, "originalBufferPos":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v2, v3

    .line 3005
    .local v2, "bufferedBytes":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v3, v4

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3006
    const/4 v3, 0x0

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3007
    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 3010
    sub-int v4, p1, v2

    .line 3014
    .local v4, "sizeLeft":I
    invoke-direct {p0, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    move-result-object v5

    .line 3017
    .local v5, "chunks":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-array v6, p1, [B

    .line 3020
    .local v6, "bytes":[B
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {v7, v1, v6, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3023
    move v7, v2

    .line 3024
    .local v7, "tempPos":I
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_30
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_43

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 3025
    .local v9, "chunk":[B
    array-length v10, v9

    invoke-static {v9, v3, v6, v7, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3026
    array-length v10, v9

    add-int/2addr v7, v10

    .line 3027
    .end local v9    # "chunk":[B
    goto :goto_30

    .line 3029
    :cond_43
    invoke-static {v6}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v3

    return-object v3
.end method

.method private blacklist readRawBytesSlowPath(IZ)[B
    .registers 14
    .param p1, "size"    # I
    .param p2, "ensureNoLeakedReferences"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2859
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    move-result-object v0

    .line 2860
    .local v0, "result":[B
    if-eqz v0, :cond_11

    .line 2861
    if-eqz p2, :cond_f

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_10

    :cond_f
    move-object v1, v0

    :goto_10
    return-object v1

    .line 2864
    :cond_11
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2865
    .local v1, "originalBufferPos":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v2, v3

    .line 2868
    .local v2, "bufferedBytes":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v3, v4

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2869
    const/4 v3, 0x0

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2870
    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2873
    sub-int v4, p1, v2

    .line 2877
    .local v4, "sizeLeft":I
    invoke-direct {p0, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    move-result-object v5

    .line 2880
    .local v5, "chunks":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-array v6, p1, [B

    .line 2883
    .local v6, "bytes":[B
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    invoke-static {v7, v1, v6, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2886
    move v7, v2

    .line 2887
    .local v7, "tempPos":I
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_36
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_49

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 2888
    .local v9, "chunk":[B
    array-length v10, v9

    invoke-static {v9, v3, v6, v7, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2889
    array-length v10, v9

    add-int/2addr v7, v10

    .line 2890
    .end local v9    # "chunk":[B
    goto :goto_36

    .line 2893
    :cond_49
    return-object v6
.end method

.method private blacklist readRawBytesSlowPathOneChunk(I)[B
    .registers 9
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2903
    if-nez p1, :cond_5

    .line 2904
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 2906
    :cond_5
    if-ltz p1, :cond_73

    .line 2911
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    .line 2912
    .local v0, "currentMessageSize":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->sizeLimit:I

    sub-int v1, v0, v1

    if-gtz v1, :cond_6e

    .line 2917
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt v0, v1, :cond_5e

    .line 2923
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    .line 2925
    .local v1, "bufferedBytes":I
    sub-int v2, p1, v1

    .line 2927
    .local v2, "sizeLeft":I
    const/16 v3, 0x1000

    if-lt v2, v3, :cond_2d

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->available(Ljava/io/InputStream;)I

    move-result v3

    if-gt v2, v3, :cond_2b

    goto :goto_2d

    .line 2952
    :cond_2b
    const/4 v3, 0x0

    return-object v3

    .line 2930
    :cond_2d
    :goto_2d
    new-array v3, p1, [B

    .line 2933
    .local v3, "bytes":[B
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2934
    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v4, v5

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2935
    iput v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2936
    iput v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2939
    move v4, v1

    .line 2940
    .local v4, "tempPos":I
    :goto_43
    array-length v5, v3

    if-ge v4, v5, :cond_5d

    .line 2941
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    sub-int v6, p1, v4

    invoke-static {v5, v3, v4, v6}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->read(Ljava/io/InputStream;[BII)I

    move-result v5

    .line 2942
    .local v5, "n":I
    const/4 v6, -0x1

    if-eq v5, v6, :cond_58

    .line 2945
    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v6, v5

    iput v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2946
    add-int/2addr v4, v5

    .line 2947
    .end local v5    # "n":I
    goto :goto_43

    .line 2943
    .restart local v5    # "n":I
    :cond_58
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v6

    throw v6

    .line 2949
    .end local v5    # "n":I
    :cond_5d
    return-object v3

    .line 2919
    .end local v1    # "bufferedBytes":I
    .end local v2    # "sizeLeft":I
    .end local v3    # "bytes":[B
    .end local v4    # "tempPos":I
    :cond_5e
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v1, v2

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 2920
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 2913
    :cond_6e
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 2907
    .end local v0    # "currentMessageSize":I
    :cond_73
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;
    .registers 7
    .param p1, "sizeLeft"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2968
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2970
    .local v0, "chunks":Ljava/util/List;, "Ljava/util/List<[B>;"
    :goto_5
    if-lez p1, :cond_30

    .line 2972
    const/16 v1, 0x1000

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-array v1, v1, [B

    .line 2973
    .local v1, "chunk":[B
    const/4 v2, 0x0

    .line 2974
    .local v2, "tempPos":I
    :goto_10
    array-length v3, v1

    if-ge v2, v3, :cond_2a

    .line 2975
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    array-length v4, v1

    sub-int/2addr v4, v2

    invoke-virtual {v3, v1, v2, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    .line 2976
    .local v3, "n":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_25

    .line 2979
    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v4, v3

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2980
    add-int/2addr v2, v3

    .line 2981
    .end local v3    # "n":I
    goto :goto_10

    .line 2977
    .restart local v3    # "n":I
    :cond_25
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    throw v4

    .line 2982
    .end local v3    # "n":I
    :cond_2a
    array-length v3, v1

    sub-int/2addr p1, v3

    .line 2983
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2984
    .end local v1    # "chunk":[B
    .end local v2    # "tempPos":I
    goto :goto_5

    .line 2986
    :cond_30
    return-object v0
.end method

.method private blacklist recomputeBufferSizeAfterLimit()V
    .registers 4

    .line 2698
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2699
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v0, v1

    .line 2700
    .local v0, "bufferEnd":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-le v0, v1, :cond_1e

    .line 2702
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    sub-int v1, v0, v1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    .line 2703
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    sub-int/2addr v1, v2

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    goto :goto_21

    .line 2705
    :cond_1e
    const/4 v1, 0x0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    .line 2707
    :goto_21
    return-void
.end method

.method private blacklist refillBuffer(I)V
    .registers 4
    .param p1, "n"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2750
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 2753
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->sizeLimit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    if-le p1, v0, :cond_15

    .line 2754
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 2756
    :cond_15
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 2759
    :cond_1a
    return-void
.end method

.method private static blacklist skip(Ljava/io/InputStream;J)J
    .registers 5
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "length"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2066
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0
    :try_end_4
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_4} :catch_5

    return-wide v0

    .line 2067
    :catch_5
    move-exception v0

    .line 2068
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 2069
    throw v0
.end method

.method private blacklist skipRawBytesSlowPath(I)V
    .registers 10
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3047
    if-ltz p1, :cond_b2

    .line 3051
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-gt v0, v1, :cond_a2

    .line 3058
    const/4 v0, 0x0

    .line 3059
    .local v0, "totalSkipped":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillCallback:Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$RefillCallback;

    if-nez v1, :cond_7d

    .line 3061
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v1, v2

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3062
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    .line 3063
    .end local v0    # "totalSkipped":I
    .local v1, "totalSkipped":I
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 3064
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    move v0, v1

    .line 3067
    .end local v1    # "totalSkipped":I
    .restart local v0    # "totalSkipped":I
    :goto_23
    if-ge v0, p1, :cond_74

    .line 3068
    sub-int v1, p1, v0

    .line 3069
    .local v1, "toSkip":I
    :try_start_27
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    int-to-long v3, v1

    invoke-static {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skip(Ljava/io/InputStream;J)J

    move-result-wide v2

    .line 3070
    .local v2, "skipped":J
    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-ltz v6, :cond_41

    int-to-long v6, v1

    cmp-long v6, v2, v6

    if-gtz v6, :cond_41

    .line 3076
    cmp-long v4, v2, v4

    if-nez v4, :cond_3e

    .line 3081
    goto :goto_74

    .line 3083
    :cond_3e
    long-to-int v4, v2

    add-int/2addr v0, v4

    .line 3084
    .end local v1    # "toSkip":I
    .end local v2    # "skipped":J
    goto :goto_23

    .line 3071
    .restart local v1    # "toSkip":I
    .restart local v2    # "skipped":J
    :cond_41
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 3072
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "#skip returned invalid result: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\nThe InputStream implementation is buggy."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "totalSkipped":I
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;
    .end local p1    # "size":I
    throw v4
    :try_end_6a
    .catchall {:try_start_27 .. :try_end_6a} :catchall_6a

    .line 3086
    .end local v1    # "toSkip":I
    .end local v2    # "skipped":J
    .restart local v0    # "totalSkipped":I
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;
    .restart local p1    # "size":I
    :catchall_6a
    move-exception v1

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3087
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 3088
    throw v1

    .line 3086
    :cond_74
    :goto_74
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 3087
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 3088
    nop

    .line 3090
    :cond_7d
    if-ge v0, p1, :cond_a1

    .line 3092
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    .line 3093
    .local v1, "tempPos":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3097
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 3098
    :goto_8c
    sub-int v3, p1, v1

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-le v3, v4, :cond_9d

    .line 3099
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v1, v3

    .line 3100
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3101
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    goto :goto_8c

    .line 3104
    :cond_9d
    sub-int v2, p1, v1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 3106
    .end local v1    # "tempPos":I
    :cond_a1
    return-void

    .line 3053
    .end local v0    # "totalSkipped":I
    :cond_a2
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 3055
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 3048
    :cond_b2
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist skipRawVarint()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2515
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    const/16 v1, 0xa

    if-lt v0, v1, :cond_d

    .line 2516
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarintFastPath()V

    goto :goto_10

    .line 2518
    :cond_d
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarintSlowPath()V

    .line 2520
    :goto_10
    return-void
.end method

.method private blacklist skipRawVarintFastPath()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2523
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_15

    .line 2524
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    aget-byte v1, v1, v2

    if-ltz v1, :cond_12

    .line 2525
    return-void

    .line 2523
    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2528
    .end local v0    # "i":I
    :cond_15
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist skipRawVarintSlowPath()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2532
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_f

    .line 2533
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawByte()B

    move-result v1

    if-ltz v1, :cond_c

    .line 2534
    return-void

    .line 2532
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2537
    .end local v0    # "i":I
    :cond_f
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist tryRefillBuffer(I)Z
    .registers 10
    .param p1, "n"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2770
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, p1

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-le v0, v1, :cond_ab

    .line 2778
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->sizeLimit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    if-le p1, v0, :cond_13

    .line 2779
    return v1

    .line 2783
    :cond_13
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v2

    add-int/2addr v0, p1

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    if-le v0, v2, :cond_1e

    .line 2785
    return v1

    .line 2788
    :cond_1e
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillCallback:Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$RefillCallback;

    if-eqz v0, :cond_27

    .line 2789
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillCallback:Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$RefillCallback;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder$RefillCallback;->onRefill()V

    .line 2792
    :cond_27
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2793
    .local v0, "tempPos":I
    if-lez v0, :cond_45

    .line 2794
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-le v2, v0, :cond_39

    .line 2795
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v4, v0

    invoke-static {v2, v0, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2797
    :cond_39
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2798
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2799
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2803
    :cond_45
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    array-length v5, v5

    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v5, v6

    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->sizeLimit:I

    iget v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    sub-int/2addr v6, v7

    iget v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v6, v7

    .line 2808
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 2804
    invoke-static {v2, v3, v4, v5}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->read(Ljava/io/InputStream;[BII)I

    move-result v2

    .line 2813
    .local v2, "bytesRead":I
    if-eqz v2, :cond_82

    const/4 v3, -0x1

    if-lt v2, v3, :cond_82

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    array-length v3, v3

    if-gt v2, v3, :cond_82

    .line 2820
    if-lez v2, :cond_81

    .line 2821
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    add-int/2addr v3, v2

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2822
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 2823
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ge v3, p1, :cond_7f

    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result v3

    if-eqz v3, :cond_80

    :cond_7f
    const/4 v1, 0x1

    :cond_80
    return v1

    .line 2826
    :cond_81
    return v1

    .line 2814
    :cond_82
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 2815
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "#read(byte[]) returned invalid result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nThe InputStream implementation is buggy."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2771
    .end local v0    # "tempPos":I
    .end local v2    # "bytesRead":I
    :cond_ab
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refillBuffer() called when "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes were already available in buffer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist checkLastTagWas(I)V
    .registers 3
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 2100
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    if-ne v0, p1, :cond_5

    .line 2103
    return-void

    .line 2101
    :cond_5
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist enableAliasing(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 2669
    return-void
.end method

.method public blacklist getBytesUntilLimit()I
    .registers 3

    .line 2717
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_9

    .line 2718
    const/4 v0, -0x1

    return v0

    .line 2721
    :cond_9
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v1

    .line 2722
    .local v0, "currentAbsolutePosition":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    sub-int/2addr v1, v0

    return v1
.end method

.method public blacklist getLastTag()I
    .registers 2

    .line 2107
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    return v0
.end method

.method public blacklist getTotalBytesRead()I
    .registers 3

    .line 2732
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v1

    return v0
.end method

.method public blacklist isAtEnd()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2727
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public blacklist popLimit(I)V
    .registers 2
    .param p1, "oldLimit"    # I

    .line 2711
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2712
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 2713
    return-void
.end method

.method public blacklist pushLimit(I)I
    .registers 4
    .param p1, "byteLimit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 2678
    if-ltz p1, :cond_1e

    .line 2681
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, v1

    add-int/2addr p1, v0

    .line 2682
    if-ltz p1, :cond_19

    .line 2686
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2687
    .local v0, "oldLimit":I
    if-gt p1, v0, :cond_14

    .line 2690
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2692
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit()V

    .line 2694
    return v0

    .line 2688
    :cond_14
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 2684
    .end local v0    # "oldLimit":I
    :cond_19
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 2679
    :cond_1e
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readBool()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2254
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public blacklist readByteArray()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2401
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2402
    .local v0, "size":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1e

    if-lez v0, :cond_1e

    .line 2405
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v3, v0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 2406
    .local v1, "result":[B
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2407
    return-object v1

    .line 2408
    .end local v1    # "result":[B
    :cond_1e
    if-ltz v0, :cond_26

    .line 2413
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object v1

    return-object v1

    .line 2409
    :cond_26
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readByteBuffer()Ljava/nio/ByteBuffer;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2419
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2420
    .local v0, "size":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_22

    if-lez v0, :cond_22

    .line 2422
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v3, v0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 2423
    .local v1, "result":Ljava/nio/ByteBuffer;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2424
    return-object v1

    .line 2426
    .end local v1    # "result":Ljava/nio/ByteBuffer;
    :cond_22
    if-nez v0, :cond_27

    .line 2427
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    return-object v1

    .line 2429
    :cond_27
    if-ltz v0, :cond_33

    .line 2436
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    return-object v1

    .line 2430
    :cond_33
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2382
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2383
    .local v0, "size":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1b

    if-lez v0, :cond_1b

    .line 2386
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    .line 2387
    .local v1, "result":Landroid/net/http/internal/com/google/protobuf/ByteString;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2388
    return-object v1

    .line 2390
    .end local v1    # "result":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :cond_1b
    if-nez v0, :cond_20

    .line 2391
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v1

    .line 2393
    :cond_20
    if-ltz v0, :cond_27

    .line 2396
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readBytesSlowPath(I)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1

    .line 2394
    :cond_27
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readDouble()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2219
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readEnum()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2446
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readFixed32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2249
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result v0

    return v0
.end method

.method public blacklist readFixed64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2244
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readFloat()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2224
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public blacklist readGroup(ILandroid/net/http/internal/com/google/protobuf/Parser;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2331
    .local p2, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkRecursionLimit()V

    .line 2332
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    .line 2333
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 2334
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v1, 0x4

    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 2335
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    .line 2336
    return-object v0
.end method

.method public blacklist readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "builder"    # Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2318
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkRecursionLimit()V

    .line 2319
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    .line 2320
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 2321
    const/4 v0, 0x4

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 2322
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->groupDepth:I

    .line 2323
    return-void
.end method

.method public blacklist readInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2239
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2234
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readMessage(Landroid/net/http/internal/com/google/protobuf/Parser;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 7
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2366
    .local p1, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2367
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkRecursionLimit()V

    .line 2368
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pushLimit(I)I

    move-result v1

    .line 2369
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    .line 2370
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 2371
    .local v2, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 2372
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    .line 2373
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->getBytesUntilLimit()I

    move-result v3

    if-nez v3, :cond_2b

    .line 2376
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->popLimit(I)V

    .line 2377
    return-object v2

    .line 2374
    :cond_2b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method public blacklist readMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 6
    .param p1, "builder"    # Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2350
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2351
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkRecursionLimit()V

    .line 2352
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pushLimit(I)I

    move-result v1

    .line 2353
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    .line 2354
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 2355
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 2356
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->messageDepth:I

    .line 2357
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->getBytesUntilLimit()I

    move-result v2

    if-nez v2, :cond_28

    .line 2360
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->popLimit(I)V

    .line 2361
    return-void

    .line 2358
    :cond_28
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readRawByte()B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2831
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v0, v1, :cond_a

    .line 2832
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2834
    :cond_a
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    aget-byte v0, v0, v1

    return v0
.end method

.method public blacklist readRawBytes(I)[B
    .registers 5
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2839
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2840
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    if-gt p1, v1, :cond_16

    if-lez p1, :cond_16

    .line 2841
    add-int v1, v0, p1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2842
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    add-int v2, v0, p1

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    return-object v1

    .line 2845
    :cond_16
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object v1

    return-object v1
.end method

.method public blacklist readRawLittleEndian32()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2628
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2630
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    const/4 v2, 0x4

    if-ge v1, v2, :cond_d

    .line 2631
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2632
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2635
    :cond_d
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2636
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x4

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2637
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x3

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v2, v3

    return v2
.end method

.method public blacklist readRawLittleEndian64()J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2645
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2647
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v1, v0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_e

    .line 2648
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2649
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2652
    :cond_e
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2653
    .local v1, "buffer":[B
    add-int/lit8 v3, v0, 0x8

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2654
    aget-byte v3, v1, v0

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    add-int/lit8 v7, v0, 0x1

    aget-byte v7, v1, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    shl-long/2addr v7, v2

    or-long v2, v3, v7

    add-int/lit8 v4, v0, 0x2

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x10

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x3

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x18

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x4

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x20

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x5

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x28

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x6

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x30

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x7

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long v4, v7, v5

    const/16 v6, 0x38

    shl-long/2addr v4, v6

    or-long/2addr v2, v4

    return-wide v2
.end method

.method public blacklist readRawVarint32()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2476
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2478
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v1, v0, :cond_8

    .line 2479
    goto/16 :goto_74

    .line 2482
    :cond_8
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2484
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    move v3, v0

    .local v3, "x":I
    if-ltz v0, :cond_14

    .line 2485
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2486
    return v3

    .line 2487
    :cond_14
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v0, v2

    const/16 v4, 0x9

    if-ge v0, v4, :cond_1c

    .line 2488
    goto :goto_74

    .line 2489
    :cond_1c
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x7

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_29

    .line 2490
    xor-int/lit8 v2, v3, -0x80

    .end local v3    # "x":I
    .local v2, "x":I
    goto :goto_7f

    .line 2491
    .end local v2    # "x":I
    .restart local v3    # "x":I
    :cond_29
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v3

    move v3, v0

    if-ltz v0, :cond_39

    .line 2492
    xor-int/lit16 v0, v3, 0x3f80

    move v5, v2

    move v2, v0

    move v0, v5

    .end local v3    # "x":I
    .local v0, "x":I
    goto :goto_7f

    .line 2493
    .end local v0    # "x":I
    .restart local v3    # "x":I
    :cond_39
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .local v0, "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x15

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_48

    .line 2494
    const v2, -0x1fc080

    xor-int/2addr v2, v3

    .end local v3    # "x":I
    .local v2, "x":I
    goto :goto_7f

    .line 2496
    .end local v2    # "x":I
    .restart local v3    # "x":I
    :cond_48
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    .line 2497
    .local v0, "y":I
    shl-int/lit8 v4, v0, 0x1c

    xor-int/2addr v3, v4

    .line 2498
    const v4, 0xfe03f80

    xor-int/2addr v3, v4

    .line 2499
    if-gez v0, :cond_7d

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "tempPos":I
    .local v4, "tempPos":I
    aget-byte v2, v1, v2

    if-gez v2, :cond_7a

    add-int/lit8 v2, v4, 0x1

    .end local v4    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v4, v1, v4

    if-gez v4, :cond_7d

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v4    # "tempPos":I
    aget-byte v2, v1, v2

    if-gez v2, :cond_7a

    add-int/lit8 v2, v4, 0x1

    .end local v4    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v4, v1, v4

    if-gez v4, :cond_7d

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v4    # "tempPos":I
    aget-byte v2, v1, v2

    if-gez v2, :cond_7a

    .line 2505
    nop

    .line 2511
    .end local v0    # "y":I
    .end local v1    # "buffer":[B
    .end local v3    # "x":I
    .end local v4    # "tempPos":I
    :goto_74
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 2499
    .restart local v0    # "y":I
    .restart local v1    # "buffer":[B
    .restart local v3    # "x":I
    .restart local v4    # "tempPos":I
    :cond_7a
    move v2, v3

    move v0, v4

    goto :goto_7f

    .end local v4    # "tempPos":I
    .restart local v2    # "tempPos":I
    :cond_7d
    move v0, v2

    move v2, v3

    .line 2508
    .end local v3    # "x":I
    .local v0, "tempPos":I
    .local v2, "x":I
    :goto_7f
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2509
    return v2
.end method

.method public blacklist readRawVarint64()J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2555
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2557
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-ne v1, v0, :cond_8

    .line 2558
    goto/16 :goto_c2

    .line 2561
    :cond_8
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2564
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    move v3, v0

    .local v3, "y":I
    if-ltz v0, :cond_15

    .line 2565
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2566
    int-to-long v4, v3

    return-wide v4

    .line 2567
    :cond_15
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v0, v2

    const/16 v4, 0x9

    if-ge v0, v4, :cond_1e

    .line 2568
    goto/16 :goto_c2

    .line 2569
    :cond_1e
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x7

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_2d

    .line 2570
    xor-int/lit8 v2, v3, -0x80

    int-to-long v4, v2

    .local v4, "x":J
    goto/16 :goto_c8

    .line 2571
    .end local v4    # "x":J
    :cond_2d
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v3

    move v3, v0

    if-ltz v0, :cond_3d

    .line 2572
    xor-int/lit16 v0, v3, 0x3f80

    int-to-long v4, v0

    move v0, v2

    .restart local v4    # "x":J
    goto/16 :goto_c8

    .line 2573
    .end local v4    # "x":J
    :cond_3d
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x15

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_4e

    .line 2574
    const v2, -0x1fc080

    xor-int/2addr v2, v3

    int-to-long v4, v2

    .restart local v4    # "x":J
    goto/16 :goto_c8

    .line 2575
    .end local v4    # "x":J
    :cond_4e
    int-to-long v4, v3

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    int-to-long v6, v0

    const/16 v0, 0x1c

    shl-long/2addr v6, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    .local v6, "x":J
    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-ltz v0, :cond_65

    .line 2576
    const-wide/32 v4, 0xfe03f80

    xor-long/2addr v4, v6

    move v0, v2

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 2577
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_65
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    int-to-long v4, v2

    const/16 v2, 0x23

    shl-long/2addr v4, v2

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v2, v4, v8

    if-gez v2, :cond_7a

    .line 2578
    const-wide v4, -0x7f01fc080L

    xor-long/2addr v4, v6

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 2579
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_7a
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    int-to-long v4, v0

    const/16 v0, 0x2a

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v0, v4, v8

    if-ltz v0, :cond_90

    .line 2580
    const-wide v4, 0x3f80fe03f80L

    xor-long/2addr v4, v6

    move v0, v2

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 2581
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_90
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    int-to-long v4, v2

    const/16 v2, 0x31

    shl-long/2addr v4, v2

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v2, v4, v8

    if-gez v2, :cond_a5

    .line 2582
    const-wide v4, -0x1fc07f01fc080L

    xor-long/2addr v4, v6

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 2591
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_a5
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    int-to-long v4, v0

    const/16 v0, 0x38

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    .line 2592
    .end local v6    # "x":J
    .restart local v4    # "x":J
    const-wide v6, 0xfe03f80fe03f80L

    xor-long/2addr v4, v6

    .line 2601
    cmp-long v0, v4, v8

    if-gez v0, :cond_c7

    .line 2602
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    int-to-long v6, v2

    cmp-long v2, v6, v8

    if-gez v2, :cond_c8

    .line 2603
    nop

    .line 2610
    .end local v0    # "tempPos":I
    .end local v1    # "buffer":[B
    .end local v3    # "y":I
    .end local v4    # "x":J
    :goto_c2
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    return-wide v0

    .line 2601
    .restart local v1    # "buffer":[B
    .restart local v2    # "tempPos":I
    .restart local v3    # "y":I
    .restart local v4    # "x":J
    :cond_c7
    move v0, v2

    .line 2607
    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    :cond_c8
    :goto_c8
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2608
    return-wide v4
.end method

.method blacklist readRawVarint64SlowPath()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2615
    const-wide/16 v0, 0x0

    .line 2616
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "shift":I
    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 2617
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawByte()B

    move-result v3

    .line 2618
    .local v3, "b":B
    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    .line 2619
    and-int/lit16 v4, v3, 0x80

    if-nez v4, :cond_15

    .line 2620
    return-wide v0

    .line 2616
    .end local v3    # "b":B
    :cond_15
    add-int/lit8 v2, v2, 0x7

    goto :goto_3

    .line 2623
    .end local v2    # "shift":I
    :cond_18
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readSFixed32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2451
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result v0

    return v0
.end method

.method public blacklist readSFixed64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2456
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readSInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2461
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->decodeZigZag32(I)I

    move-result v0

    return v0
.end method

.method public blacklist readSInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2466
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->decodeZigZag64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readString()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2259
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2260
    .local v0, "size":I
    if-lez v0, :cond_1e

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1e

    .line 2263
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2264
    .local v1, "result":Ljava/lang/String;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2265
    return-object v1

    .line 2267
    .end local v1    # "result":Ljava/lang/String;
    :cond_1e
    if-nez v0, :cond_23

    .line 2268
    const-string v1, ""

    return-object v1

    .line 2270
    :cond_23
    if-ltz v0, :cond_4a

    .line 2273
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-gt v0, v1, :cond_3d

    .line 2274
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2275
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2276
    .restart local v1    # "result":Ljava/lang/String;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2277
    return-object v1

    .line 2280
    .end local v1    # "result":Ljava/lang/String;
    :cond_3d
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object v2

    sget-object v3, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1

    .line 2271
    :cond_4a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readStringRequireUtf8()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2285
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    .line 2287
    .local v0, "size":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2289
    .local v1, "oldPos":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    sub-int/2addr v2, v1

    if-gt v0, v2, :cond_15

    if-lez v0, :cond_15

    .line 2292
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2293
    .local v2, "bytes":[B
    add-int v3, v1, v0

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2294
    move v3, v1

    .local v3, "tempPos":I
    goto :goto_31

    .line 2295
    .end local v2    # "bytes":[B
    .end local v3    # "tempPos":I
    :cond_15
    if-nez v0, :cond_1a

    .line 2296
    const-string v2, ""

    return-object v2

    .line 2297
    :cond_1a
    if-ltz v0, :cond_36

    .line 2299
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    if-gt v0, v2, :cond_2b

    .line 2300
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 2301
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2302
    .restart local v2    # "bytes":[B
    const/4 v3, 0x0

    .line 2303
    .restart local v3    # "tempPos":I
    add-int v4, v3, v0

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    goto :goto_31

    .line 2306
    .end local v2    # "bytes":[B
    .end local v3    # "tempPos":I
    :cond_2b
    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(IZ)[B

    move-result-object v2

    .line 2307
    .restart local v2    # "bytes":[B
    const/4 v3, 0x0

    .line 2309
    .restart local v3    # "tempPos":I
    :goto_31
    invoke-static {v2, v3, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 2298
    .end local v2    # "bytes":[B
    .end local v3    # "tempPos":I
    :cond_36
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readTag()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2084
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2085
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    .line 2086
    return v0

    .line 2089
    :cond_a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    .line 2090
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_1b

    .line 2095
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    return v0

    .line 2093
    :cond_1b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readUInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2441
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readUInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2229
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readUnknownGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "builder"    # Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2343
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 2344
    return-void
.end method

.method public blacklist resetSizeCounter()V
    .registers 2

    .line 2673
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    neg-int v0, v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2674
    return-void
.end method

.method public blacklist skipField(I)Z
    .registers 5
    .param p1, "tag"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2112
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_3a

    .line 2134
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 2131
    :pswitch_e
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 2132
    return v2

    .line 2128
    :pswitch_12
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkValidEndTag()V

    .line 2129
    const/4 v0, 0x0

    return v0

    .line 2123
    :pswitch_17
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipMessage()V

    .line 2124
    nop

    .line 2125
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 2124
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 2126
    return v2

    .line 2120
    :pswitch_27
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 2121
    return v2

    .line 2117
    :pswitch_2f
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 2118
    return v2

    .line 2114
    :pswitch_35
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawVarint()V

    .line 2115
    return v2

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_35
        :pswitch_2f
        :pswitch_27
        :pswitch_17
        :pswitch_12
        :pswitch_e
    .end packed-switch
.end method

.method public blacklist skipField(ILandroid/net/http/internal/com/google/protobuf/CodedOutputStream;)Z
    .registers 7
    .param p1, "tag"    # I
    .param p2, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2140
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_56

    .line 2186
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 2180
    :pswitch_d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    move-result v0

    .line 2181
    .local v0, "value":I
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 2182
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 2183
    return v1

    .line 2175
    .end local v0    # "value":I
    :pswitch_18
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkValidEndTag()V

    .line 2176
    const/4 v0, 0x0

    return v0

    .line 2164
    :pswitch_1d
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 2165
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipMessage(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 2166
    nop

    .line 2168
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    .line 2167
    const/4 v2, 0x4

    invoke-static {v0, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 2169
    .local v0, "endtag":I
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 2170
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 2171
    return v1

    .line 2157
    .end local v0    # "endtag":I
    :pswitch_34
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    .line 2158
    .local v0, "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 2159
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 2160
    return v1

    .line 2150
    .end local v0    # "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :pswitch_3f
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    move-result-wide v2

    .line 2151
    .local v2, "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 2152
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 2153
    return v1

    .line 2143
    .end local v2    # "value":J
    :pswitch_4a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->readInt64()J

    move-result-wide v2

    .line 2144
    .restart local v2    # "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 2145
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 2146
    return v1

    nop

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_4a
        :pswitch_3f
        :pswitch_34
        :pswitch_1d
        :pswitch_18
        :pswitch_d
    .end packed-switch
.end method

.method public blacklist skipRawBytes(I)V
    .registers 4
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3034
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_f

    if-ltz p1, :cond_f

    .line 3036
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    add-int/2addr v0, p1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->pos:I

    goto :goto_12

    .line 3038
    :cond_f
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;->skipRawBytesSlowPath(I)V

    .line 3040
    :goto_12
    return-void
.end method
