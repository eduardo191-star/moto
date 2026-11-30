.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;
.super Ljava/lang/Object;
.source "MdnsPacketReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;
    }
.end annotation


# instance fields
.field private final buf:[B

.field private final count:I

.field private final labelDictionary:Landroid/util/SparseArray;

.field private limit:I

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private pos:I


# direct methods
.method constructor <init>(Ljava/net/DatagramPacket;)V
    .registers 4

    .line 50
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getLength()I

    move-result p1

    .line 51
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setAllFlagsForTesting()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v1

    .line 50
    invoke-direct {p0, v0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;-><init>([BILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-void
.end method

.method public constructor <init>([BILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 4

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    .line 57
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->count:I

    const/4 p1, 0x0

    .line 58
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    const/4 p1, -0x1

    .line 59
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->limit:I

    .line 60
    new-instance p1, Landroid/util/SparseArray;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->labelDictionary:Landroid/util/SparseArray;

    .line 61
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-void
.end method

.method private checkRemaining(I)V
    .registers 2

    .line 276
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->getRemaining()I

    move-result p0

    if-lt p0, p1, :cond_7

    return-void

    .line 277
    :cond_7
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method


# virtual methods
.method public clearLimit()V
    .registers 2

    const/4 v0, -0x1

    .line 88
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->limit:I

    return-void
.end method

.method public getRemaining()I
    .registers 2

    .line 96
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->limit:I

    if-ltz v0, :cond_5

    goto :goto_7

    :cond_5
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->count:I

    :goto_7
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public peekByte()B
    .registers 2

    const/4 v0, 0x1

    .line 265
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 266
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte p0, v0, p0

    return p0
.end method

.method public readBytes([B)V
    .registers 6

    .line 241
    array-length v0, p1

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 242
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    const/4 v2, 0x0

    array-length v3, p1

    invoke-static {v0, v1, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 243
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    return-void
.end method

.method public readLabels()[Ljava/lang/String;
    .registers 7

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 153
    :goto_7
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->getRemaining()I

    move-result v2

    if-lez v2, :cond_8c

    .line 154
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->peekByte()B

    move-result v2

    if-nez v2, :cond_19

    const/4 v1, 0x1

    .line 158
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->skip(I)V

    goto/16 :goto_8c

    .line 162
    :cond_19
    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    and-int/lit16 v2, v2, 0xc0

    const/16 v4, 0xc0

    if-ne v2, v4, :cond_74

    .line 168
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt8()I

    move-result v2

    and-int/lit8 v2, v2, 0x3f

    shl-int/lit8 v2, v2, 0x8

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt8()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    if-eqz v1, :cond_34

    .line 170
    iput v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;->nextOffset:I

    :cond_34
    const/4 v1, 0x0

    :goto_35
    if-eqz v2, :cond_8c

    .line 176
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsLabelCountLimitEnabled:Z

    if-eqz v3, :cond_4a

    const/16 v3, 0x80

    if-gt v1, v3, :cond_42

    goto :goto_4a

    .line 178
    :cond_42
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid MDNS response packet: Too many labels."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 180
    :cond_4a
    :goto_4a
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->labelDictionary:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;

    if-eqz v3, :cond_5e

    .line 186
    iget-object v2, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;->label:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    iget v2, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;->nextOffset:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    .line 182
    :cond_5e
    new-instance p0, Ljava/io/IOException;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 184
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 183
    const-string v2, "Invalid label pointer: %04X"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 194
    :cond_74
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readString()Ljava/lang/String;

    move-result-object v2

    .line 195
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;

    invoke-direct {v4, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;-><init>(Ljava/lang/String;)V

    .line 196
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->labelDictionary:Landroid/util/SparseArray;

    invoke-virtual {v5, v3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    if-eqz v1, :cond_86

    .line 199
    iput v3, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;->nextOffset:I

    .line 202
    :cond_86
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v1, v4

    goto/16 :goto_7

    .line 206
    :cond_8c
    :goto_8c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public readString()Ljava/lang/String;
    .registers 6

    .line 216
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt8()I

    move-result v0

    .line 217
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 218
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getUtf8Charset()Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 219
    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    return-object v1
.end method

.method public readTextEntry()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;
    .registers 6

    .line 225
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt8()I

    move-result v0

    .line 226
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 227
    new-array v1, v0, [B

    .line 228
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 229
    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    .line 230
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->fromBytes([B)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    move-result-object p0

    return-object p0
.end method

.method public readUInt16()I
    .registers 6

    const/4 v0, 0x2

    .line 118
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 119
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte v4, v1, v2

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    add-int/2addr v2, v0

    .line 120
    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte p0, v1, v3

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v4

    return p0
.end method

.method public readUInt32()J
    .registers 10

    const/4 v0, 0x4

    .line 131
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 132
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte v4, v1, v2

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    const/16 v6, 0x18

    shl-long/2addr v4, v6

    add-int/lit8 v6, v2, 0x2

    .line 133
    iput v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    int-to-long v7, v3

    const/16 v3, 0x10

    shl-long/2addr v7, v3

    or-long v3, v4, v7

    add-int/lit8 v5, v2, 0x3

    .line 134
    iput v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    int-to-long v6, v6

    const/16 v8, 0x8

    shl-long/2addr v6, v8

    or-long/2addr v3, v6

    add-int/2addr v2, v0

    .line 135
    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte p0, v1, v5

    and-int/lit16 p0, p0, 0xff

    int-to-long v0, p0

    or-long/2addr v0, v3

    return-wide v0
.end method

.method public readUInt8()I
    .registers 4

    const/4 v0, 0x1

    .line 106
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 107
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->buf:[B

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    aget-byte p0, v0, v1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public setLimit(I)V
    .registers 5

    if-ltz p1, :cond_2b

    .line 73
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    add-int v1, v0, p1

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->count:I

    if-gt v1, v2, :cond_e

    add-int/2addr v0, p1

    .line 74
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->limit:I

    return-void

    .line 76
    :cond_e
    new-instance v1, Ljava/io/IOException;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    add-int/2addr v0, p1

    .line 80
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->count:I

    .line 81
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 77
    const-string p1, "attempt to set limit beyond available data: %d exceeds %d"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2b
    return-void
.end method

.method public skip(I)V
    .registers 3

    .line 254
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->checkRemaining(I)V

    .line 255
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    add-int/2addr v0, p1

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->pos:I

    return-void
.end method
