.class final Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;
.super Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ArrayDecoder"
.end annotation


# instance fields
.field private final buffer:[B

.field private bufferSizeAfterLimit:I

.field private currentLimit:I

.field private final immutable:Z

.field private limit:I

.field private pos:I

.field private startPos:I


# direct methods
.method private constructor <init>([BIIZ)V
    .registers 6

    const/4 v0, 0x0

    .line 697
    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$1;)V

    const v0, 0x7fffffff

    .line 695
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    .line 698
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    add-int/2addr p3, p2

    .line 699
    iput p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    .line 700
    iput p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 701
    iput p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    .line 702
    iput-boolean p4, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->immutable:Z

    return-void
.end method

.method synthetic constructor <init>([BIIZLcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$1;)V
    .registers 6

    .line 684
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;-><init>([BIIZ)V

    return-void
.end method

.method private recomputeBufferSizeAfterLimit()V
    .registers 4

    .line 1269
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->bufferSizeAfterLimit:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    .line 1270
    iget v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    sub-int v1, v0, v1

    .line 1271
    iget v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    if-le v1, v2, :cond_16

    sub-int/2addr v1, v2

    .line 1273
    iput v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->bufferSizeAfterLimit:I

    sub-int/2addr v0, v1

    .line 1274
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    return-void

    :cond_16
    const/4 v0, 0x0

    .line 1276
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->bufferSizeAfterLimit:I

    return-void
.end method


# virtual methods
.method public getTotalBytesRead()I
    .registers 2

    .line 1302
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public pushLimit(I)I
    .registers 3

    if-ltz p1, :cond_1d

    .line 1252
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->getTotalBytesRead()I

    move-result v0

    add-int/2addr p1, v0

    if-ltz p1, :cond_18

    .line 1257
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    if-gt p1, v0, :cond_13

    .line 1261
    iput p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    .line 1263
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->recomputeBufferSizeAfterLimit()V

    return v0

    .line 1259
    :cond_13
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1255
    :cond_18
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1250
    :cond_1d
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method
