.class public final Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
.super Ljava/lang/Object;
.source "UnknownFieldSetLite.java"


# static fields
.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

.field private static final blacklist MIN_CAPACITY:I = 0x8


# instance fields
.field private blacklist count:I

.field private blacklist isMutable:Z

.field private blacklist memoizedSerializedSize:I

.field private blacklist objects:[Ljava/lang/Object;

.field private blacklist tags:[I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 29
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    const/4 v1, 0x0

    new-array v2, v1, [I

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2, v3, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 5

    .line 76
    const/16 v0, 0x8

    new-array v1, v0, [I

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v3, v1, v0, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

    .line 77
    return-void
.end method

.method private constructor blacklist <init>(I[I[Ljava/lang/Object;Z)V
    .registers 6
    .param p1, "count"    # I
    .param p2, "tags"    # [I
    .param p3, "objects"    # [Ljava/lang/Object;
    .param p4, "isMutable"    # Z

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 81
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    .line 82
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    .line 83
    iput-object p3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 84
    iput-boolean p4, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 85
    return-void
.end method

.method private blacklist ensureCapacity(I)V
    .registers 4
    .param p1, "minCapacity"    # I

    .line 380
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    array-length v0, v0

    if-le p1, v0, :cond_25

    .line 382
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 385
    .local v0, "newCapacity":I
    if-ge v0, p1, :cond_f

    .line 386
    move v0, p1

    .line 390
    :cond_f
    const/16 v1, 0x8

    if-ge v0, v1, :cond_15

    .line 391
    const/16 v0, 0x8

    .line 394
    :cond_15
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    .line 395
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 397
    .end local v0    # "newCapacity":I
    :cond_25
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 1

    .line 38
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    return-object v0
.end method

.method private static blacklist hashCode([II)I
    .registers 6
    .param p0, "tags"    # [I
    .param p1, "count"    # I

    .line 327
    const/16 v0, 0x11

    .line 328
    .local v0, "hashCode":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    if-ge v1, p1, :cond_e

    .line 329
    mul-int/lit8 v2, v0, 0x1f

    aget v3, p0, v1

    add-int v0, v2, v3

    .line 328
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 331
    .end local v1    # "i":I
    :cond_e
    return v0
.end method

.method private static blacklist hashCode([Ljava/lang/Object;I)I
    .registers 6
    .param p0, "objects"    # [Ljava/lang/Object;
    .param p1, "count"    # I

    .line 335
    const/16 v0, 0x11

    .line 336
    .local v0, "hashCode":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    if-ge v1, p1, :cond_12

    .line 337
    mul-int/lit8 v2, v0, 0x1f

    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int v0, v2, v3

    .line 336
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 339
    .end local v1    # "i":I
    :cond_12
    return v0
.end method

.method private blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 4
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 474
    nop

    :goto_1
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 475
    .local v0, "tag":I
    if-eqz v0, :cond_f

    invoke-virtual {p0, v0, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->mergeFieldFrom(ILandroid/net/http/internal/com/google/protobuf/CodedInputStream;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 476
    goto :goto_f

    .line 478
    .end local v0    # "tag":I
    :cond_e
    goto :goto_1

    .line 479
    :cond_f
    :goto_f
    return-object p0
.end method

.method static blacklist mutableCopyOf(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 9
    .param p0, "first"    # Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .param p1, "second"    # Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 51
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v1, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    add-int/2addr v0, v1

    .line 52
    .local v0, "count":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    .line 53
    .local v1, "tags":[I
    iget-object v2, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v4, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    const/4 v5, 0x0

    invoke-static {v2, v5, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 54
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    .line 55
    .local v2, "objects":[Ljava/lang/Object;
    iget-object v3, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v6, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    invoke-static {v3, v5, v2, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 56
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    const/4 v4, 0x1

    invoke-direct {v3, v0, v1, v2, v4}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

    return-object v3
.end method

.method static blacklist newInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 1

    .line 43
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;-><init>()V

    return-object v0
.end method

.method private static blacklist objectsEquals([Ljava/lang/Object;[Ljava/lang/Object;I)Z
    .registers 6
    .param p0, "objects1"    # [Ljava/lang/Object;
    .param p1, "objects2"    # [Ljava/lang/Object;
    .param p2, "count"    # I

    .line 293
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-ge v0, p2, :cond_12

    .line 294
    aget-object v1, p0, v0

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 295
    const/4 v1, 0x0

    return v1

    .line 293
    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 298
    .end local v0    # "i":I
    :cond_12
    const/4 v0, 0x1

    return v0
.end method

.method private static blacklist tagsEquals([I[II)Z
    .registers 6
    .param p0, "tags1"    # [I
    .param p1, "tags2"    # [I
    .param p2, "count"    # I

    .line 284
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-ge v0, p2, :cond_e

    .line 285
    aget v1, p0, v0

    aget v2, p1, v0

    if-eq v1, v2, :cond_b

    .line 286
    const/4 v1, 0x0

    return v1

    .line 284
    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 289
    .end local v0    # "i":I
    :cond_e
    const/4 v0, 0x1

    return v0
.end method

.method private static blacklist writeField(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 6
    .param p0, "tag"    # I
    .param p1, "object"    # Ljava/lang/Object;
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    .line 187
    .local v0, "fieldNumber":I
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_60

    .line 213
    :pswitch_b
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 192
    :pswitch_15
    move-object v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {p2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    .line 193
    goto :goto_5f

    .line 201
    :pswitch_20
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->fieldOrder()Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    move-result-object v1

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;->ASCENDING:Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    if-ne v1, v2, :cond_35

    .line 202
    invoke-interface {p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeStartGroup(I)V

    .line 203
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {v1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 204
    invoke-interface {p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEndGroup(I)V

    goto :goto_5f

    .line 206
    :cond_35
    invoke-interface {p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEndGroup(I)V

    .line 207
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {v1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 208
    invoke-interface {p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeStartGroup(I)V

    .line 210
    goto :goto_5f

    .line 198
    :pswitch_42
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {p2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 199
    goto :goto_5f

    .line 195
    :pswitch_49
    move-object v1, p1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-interface {p2, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    .line 196
    goto :goto_5f

    .line 189
    :pswitch_54
    move-object v1, p1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-interface {p2, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    .line 190
    nop

    .line 215
    :goto_5f
    return-void

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_54
        :pswitch_49
        :pswitch_42
        :pswitch_20
        :pswitch_b
        :pswitch_15
    .end packed-switch
.end method


# virtual methods
.method blacklist checkMutable()V
    .registers 2

    .line 100
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->isMutable:Z

    if-eqz v0, :cond_5

    .line 103
    return-void

    .line 101
    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "obj"    # Ljava/lang/Object;

    .line 304
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 305
    return v0

    .line 308
    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    .line 309
    return v1

    .line 312
    :cond_8
    instance-of v2, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    if-nez v2, :cond_d

    .line 313
    return v1

    .line 316
    :cond_d
    move-object v2, p1

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 317
    .local v2, "other":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v4, v2, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ne v3, v4, :cond_30

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    iget-object v4, v2, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    .line 318
    invoke-static {v3, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tagsEquals([I[II)Z

    move-result v3

    if-eqz v3, :cond_30

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget-object v4, v2, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    .line 319
    invoke-static {v3, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objectsEquals([Ljava/lang/Object;[Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_2f

    goto :goto_30

    .line 323
    :cond_2f
    return v0

    .line 320
    :cond_30
    :goto_30
    return v1
.end method

.method public blacklist getSerializedSize()I
    .registers 7

    .line 246
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 247
    .local v0, "size":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    .line 248
    return v0

    .line 251
    :cond_6
    const/4 v0, 0x0

    .line 252
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ge v1, v2, :cond_78

    .line 253
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v2, v2, v1

    .line 254
    .local v2, "tag":I
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v3

    .line 255
    .local v3, "fieldNumber":I
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v4

    packed-switch v4, :pswitch_data_7c

    .line 274
    :pswitch_1b
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v4

    .line 260
    :pswitch_25
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v4, v4, v1

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v4

    add-int/2addr v0, v4

    .line 261
    goto :goto_75

    .line 269
    :pswitch_35
    nop

    .line 270
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v5, v5, v1

    check-cast v5, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 271
    invoke-virtual {v5}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->getSerializedSize()I

    move-result v5

    add-int/2addr v4, v5

    add-int/2addr v0, v4

    .line 272
    goto :goto_75

    .line 266
    :pswitch_49
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v4, v4, v1

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v4

    add-int/2addr v0, v4

    .line 267
    goto :goto_75

    .line 263
    :pswitch_55
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v4, v4, v1

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v4

    add-int/2addr v0, v4

    .line 264
    goto :goto_75

    .line 257
    :pswitch_65
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v4, v4, v1

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v4

    add-int/2addr v0, v4

    .line 258
    nop

    .line 252
    .end local v2    # "tag":I
    .end local v3    # "fieldNumber":I
    :goto_75
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 278
    .end local v1    # "i":I
    :cond_78
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 280
    return v0

    nop

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_65
        :pswitch_55
        :pswitch_49
        :pswitch_35
        :pswitch_1b
        :pswitch_25
    .end packed-switch
.end method

.method public blacklist getSerializedSizeAsMessageSet()I
    .registers 6

    .line 222
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 223
    .local v0, "size":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    .line 224
    return v0

    .line 227
    :cond_6
    const/4 v0, 0x0

    .line 228
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ge v1, v2, :cond_22

    .line 229
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v2, v2, v1

    .line 230
    .local v2, "tag":I
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v3

    .line 231
    .local v3, "fieldNumber":I
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v4, v4, v1

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 232
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeRawMessageSetExtensionSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v4

    add-int/2addr v0, v4

    .line 228
    .end local v2    # "tag":I
    .end local v3    # "fieldNumber":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 235
    .end local v1    # "i":I
    :cond_22
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 237
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 344
    const/16 v0, 0x11

    .line 346
    .local v0, "hashCode":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    add-int/2addr v1, v2

    .line 347
    .end local v0    # "hashCode":I
    .local v1, "hashCode":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->hashCode([II)I

    move-result v2

    add-int/2addr v0, v2

    .line 348
    .end local v1    # "hashCode":I
    .restart local v0    # "hashCode":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->hashCode([Ljava/lang/Object;I)I

    move-result v2

    add-int/2addr v1, v2

    .line 350
    .end local v0    # "hashCode":I
    .restart local v1    # "hashCode":I
    return v1
.end method

.method public blacklist makeImmutable()V
    .registers 2

    .line 93
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->isMutable:Z

    if-eqz v0, :cond_7

    .line 94
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 96
    :cond_7
    return-void
.end method

.method blacklist mergeFieldFrom(ILandroid/net/http/internal/com/google/protobuf/CodedInputStream;)Z
    .registers 8
    .param p1, "tag"    # I
    .param p2, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->checkMutable()V

    .line 409
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    .line 410
    .local v0, "fieldNumber":I
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_5a

    .line 433
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 415
    :pswitch_14
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 416
    return v2

    .line 430
    :pswitch_20
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkValidEndTag()V

    .line 431
    const/4 v1, 0x0

    return v1

    .line 424
    :pswitch_25
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-direct {v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;-><init>()V

    .line 425
    .local v1, "subFieldSet":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    invoke-direct {v1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 426
    const/4 v3, 0x4

    invoke-static {v0, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 427
    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 428
    return v2

    .line 421
    .end local v1    # "subFieldSet":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    :pswitch_39
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 422
    return v2

    .line 418
    :pswitch_41
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 419
    return v2

    .line 412
    :pswitch_4d
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 413
    return v2

    nop

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_4d
        :pswitch_41
        :pswitch_39
        :pswitch_25
        :pswitch_20
        :pswitch_14
    .end packed-switch
.end method

.method blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 8
    .param p1, "other"    # Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 484
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 485
    return-object p0

    .line 488
    :cond_b
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->checkMutable()V

    .line 489
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v1, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    add-int/2addr v0, v1

    .line 490
    .local v0, "newCount":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->ensureCapacity(I)V

    .line 491
    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v4, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    const/4 v5, 0x0

    invoke-static {v1, v5, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 492
    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    iget v4, p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    invoke-static {v1, v5, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 493
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    .line 494
    return-object p0
.end method

.method blacklist mergeLengthDelimitedField(ILandroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 460
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->checkMutable()V

    .line 461
    if-eqz p1, :cond_e

    .line 465
    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 467
    return-object p0

    .line 462
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Zero is not a valid field number."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist mergeVarintField(II)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I

    .line 444
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->checkMutable()V

    .line 445
    if-eqz p1, :cond_13

    .line 449
    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    int-to-long v1, p2

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 451
    return-object p0

    .line 446
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Zero is not a valid field number."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final blacklist printWithIndent(Ljava/lang/StringBuilder;I)V
    .registers 7
    .param p1, "buffer"    # Ljava/lang/StringBuilder;
    .param p2, "indent"    # I

    .line 362
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ge v0, v1, :cond_1b

    .line 363
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    .line 364
    .local v1, "fieldNumber":I
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v3, v3, v0

    invoke-static {p1, p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/MessageLiteToString;->printField(Ljava/lang/StringBuilder;ILjava/lang/String;Ljava/lang/Object;)V

    .line 362
    .end local v1    # "fieldNumber":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 366
    .end local v0    # "i":I
    :cond_1b
    return-void
.end method

.method blacklist storeField(ILjava/lang/Object;)V
    .registers 5
    .param p1, "tag"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 370
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->checkMutable()V

    .line 371
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->ensureCapacity(I)V

    .line 373
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    aput p1, v0, v1

    .line 374
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    aput-object p2, v0, v1

    .line 375
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    .line 376
    return-void
.end method

.method public blacklist writeAsMessageSetTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 5
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ge v0, v1, :cond_19

    .line 145
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    .line 146
    .local v1, "fieldNumber":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v2, v2, v0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeRawMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 144
    .end local v1    # "fieldNumber":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 148
    .end local v0    # "i":I
    :cond_19
    return-void
.end method

.method blacklist writeAsMessageSetTo(Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 5
    .param p1, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->fieldOrder()Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;->DESCENDING:Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    if-ne v0, v1, :cond_21

    .line 154
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_c
    if-ltz v0, :cond_20

    .line 155
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    .line 156
    .local v1, "fieldNumber":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessageSetItem(ILjava/lang/Object;)V

    .line 154
    .end local v1    # "fieldNumber":I
    add-int/lit8 v0, v0, -0x1

    goto :goto_c

    .end local v0    # "i":I
    :cond_20
    goto :goto_38

    .line 160
    :cond_21
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_22
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ge v0, v1, :cond_38

    .line 161
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    .line 162
    .restart local v1    # "fieldNumber":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessageSetItem(ILjava/lang/Object;)V

    .line 160
    .end local v1    # "fieldNumber":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 165
    .end local v0    # "i":I
    :cond_38
    :goto_38
    return-void
.end method

.method public blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 7
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ge v0, v1, :cond_62

    .line 112
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    .line 113
    .local v1, "tag":I
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v2

    .line 114
    .local v2, "fieldNumber":I
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v3

    packed-switch v3, :pswitch_data_64

    .line 133
    :pswitch_14
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v3

    throw v3

    .line 119
    :pswitch_19
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v3, v3, v0

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 120
    goto :goto_5f

    .line 128
    :pswitch_27
    const/4 v3, 0x3

    invoke-virtual {p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 129
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v3, v3, v0

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {v3, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 130
    const/4 v3, 0x4

    invoke-virtual {p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 131
    goto :goto_5f

    .line 125
    :pswitch_39
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v3, v3, v0

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 126
    goto :goto_5f

    .line 122
    :pswitch_43
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v3, v3, v0

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 123
    goto :goto_5f

    .line 116
    :pswitch_51
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v3, v3, v0

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 117
    nop

    .line 111
    .end local v1    # "tag":I
    .end local v2    # "fieldNumber":I
    :goto_5f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 136
    .end local v0    # "i":I
    :cond_62
    return-void

    nop

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_51
        :pswitch_43
        :pswitch_39
        :pswitch_27
        :pswitch_14
        :pswitch_19
    .end packed-switch
.end method

.method public blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 5
    .param p1, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-nez v0, :cond_5

    .line 170
    return-void

    .line 174
    :cond_5
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->fieldOrder()Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;->ASCENDING:Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    if-ne v0, v1, :cond_21

    .line 175
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_e
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    if-ge v0, v1, :cond_20

    .line 176
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-static {v1, v2, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->writeField(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 175
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .end local v0    # "i":I
    :cond_20
    goto :goto_35

    .line 179
    :cond_21
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->count:I

    add-int/lit8 v0, v0, -0x1

    .restart local v0    # "i":I
    :goto_25
    if-ltz v0, :cond_35

    .line 180
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-static {v1, v2, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->writeField(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 179
    add-int/lit8 v0, v0, -0x1

    goto :goto_25

    .line 183
    .end local v0    # "i":I
    :cond_35
    :goto_35
    return-void
.end method
