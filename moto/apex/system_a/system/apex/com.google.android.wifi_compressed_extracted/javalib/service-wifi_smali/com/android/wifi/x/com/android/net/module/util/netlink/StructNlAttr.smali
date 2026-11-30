.class public Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
.super Ljava/lang/Object;
.source "StructNlAttr.java"


# instance fields
.field public nla_len:S

.field public nla_type:S

.field public nla_value:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 137
    iput-short v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    return-void
.end method

.method public constructor <init>(SI)V
    .registers 4

    .line 167
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SILjava/nio/ByteOrder;)V

    return-void
.end method

.method public constructor <init>(SILjava/nio/ByteOrder;)V
    .registers 5

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 137
    iput-short v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    .line 171
    iput-short p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    .line 172
    new-array p1, v0, [B

    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->setValue([B)V

    .line 173
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 176
    :try_start_11
    invoke-virtual {p0, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 177
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_1f

    .line 179
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void

    :catchall_1f
    move-exception p1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 180
    throw p1
.end method

.method public constructor <init>(S[B)V
    .registers 4

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 137
    iput-short v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    .line 201
    iput-short p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    .line 202
    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->setValue([B)V

    return-void
.end method

.method public varargs constructor <init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V
    .registers 7

    .line 230
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>()V

    .line 231
    invoke-static {p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->makeNestedType(S)S

    move-result p1

    iput-short p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    .line 234
    array-length p1, p2

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_d
    if-ge v1, p1, :cond_19

    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 235
    :cond_19
    new-array p1, v2, [B

    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->setValue([B)V

    .line 237
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 238
    array-length p1, p2

    :goto_23
    if-ge v0, p1, :cond_2d

    aget-object v1, p2, v0

    .line 239
    invoke-virtual {v1, p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :cond_2d
    return-void
.end method

.method public static makeNestedType(S)S
    .registers 2

    .line 0
    const v0, 0x8000

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
    .registers 6

    .line 92
    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->peek(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 93
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result v2

    if-ge v1, v2, :cond_11

    goto :goto_35

    .line 97
    :cond_11
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/lit8 v2, v1, 0x4

    .line 98
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 100
    iget-short v2, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    const v3, 0xffff

    and-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x4

    if-lez v2, :cond_34

    .line 103
    new-array v3, v2, [B

    iput-object v3, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    const/4 v4, 0x0

    .line 104
    invoke-virtual {p0, v3, v4, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 105
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_34
    return-object v0

    :cond_35
    :goto_35
    const/4 p0, 0x0

    return-object p0
.end method

.method public static peek(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_3c

    .line 61
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_b

    goto :goto_3c

    .line 64
    :cond_b
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 66
    new-instance v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-direct {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>()V

    .line 67
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v4

    .line 68
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 70
    :try_start_1f
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    iput-short v5, v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    iput-short v5, v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S
    :try_end_2b
    .catchall {:try_start_1f .. :try_end_2b} :catchall_37

    .line 73
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 76
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 77
    iget-short p0, v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    if-ge p0, v2, :cond_36

    return-object v0

    :cond_36
    return-object v3

    :catchall_37
    move-exception v0

    .line 73
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 74
    throw v0

    :cond_3c
    :goto_3c
    return-object v0
.end method

.method private setValue([B)V
    .registers 2

    .line 414
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    if-eqz p1, :cond_6

    .line 415
    array-length p1, p1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    add-int/lit8 p1, p1, 0x4

    int-to-short p1, p1

    iput-short p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    return-void
.end method


# virtual methods
.method public getAlignedLength()I
    .registers 1

    .line 247
    iget-short p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(S)I

    move-result p0

    return p0
.end method

.method public getValueAsByteBuffer()Ljava/nio/ByteBuffer;
    .registers 2

    .line 288
    iget-object p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 289
    :cond_6
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 293
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public getValueAsInteger()Ljava/lang/Integer;
    .registers 3

    .line 313
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    if-eqz p0, :cond_17

    .line 314
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_e

    goto :goto_17

    .line 317
    :cond_e
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_17
    :goto_17
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsLong()Ljava/lang/Long;
    .registers 3

    .line 325
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 326
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_f

    goto :goto_18

    .line 329
    :cond_f
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsString()Ljava/lang/String;
    .registers 5

    .line 382
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 385
    :cond_6
    array-length v2, v0

    iget-short p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    add-int/lit8 v3, p0, -0x5

    if-ge v2, v3, :cond_e

    return-object v1

    :cond_e
    add-int/lit8 p0, p0, -0x5

    .line 388
    :try_start_10
    invoke-static {v0, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    .line 389
    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1b
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_10 .. :try_end_1b} :catch_1c
    .catch Ljava/lang/NegativeArraySizeException; {:try_start_10 .. :try_end_1b} :catch_1c

    return-object v0

    :catch_1c
    return-object v1
.end method

.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 5

    .line 399
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    .line 400
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 402
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 404
    :try_start_f
    iget-short v2, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 405
    iget-short v2, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 406
    iget-object v2, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    if-eqz v2, :cond_23

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_21

    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_2f

    .line 408
    :cond_23
    :goto_23
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 410
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result p0

    add-int/2addr v1, p0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void

    .line 408
    :goto_2f
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 409
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StructNlAttr{ nla_len{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, nla_type{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, nla_value{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    .line 423
    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkConstants;->hexify([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}, }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
