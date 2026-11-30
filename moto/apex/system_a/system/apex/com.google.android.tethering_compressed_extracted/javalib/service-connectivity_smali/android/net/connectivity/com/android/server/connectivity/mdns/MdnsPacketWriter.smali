.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;
.super Ljava/lang/Object;
.source "MdnsPacketWriter.java"


# instance fields
.field private final data:[B

.field private final labelDictionary:Ljava/util/Map;

.field private pos:I

.field private savedWritePos:I


# direct methods
.method public constructor <init>([B)V
    .registers 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->labelDictionary:Ljava/util/Map;

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->savedWritePos:I

    .line 56
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->data:[B

    return-void
.end method

.method private checkRemaining(I)V
    .registers 2

    .line 246
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getRemaining()I

    move-result p0

    if-lt p0, p1, :cond_7

    return-void

    .line 247
    :cond_7
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method private writePartialLabelsNoCompression([Ljava/lang/String;I)[I
    .registers 6

    .line 215
    new-array v0, p2, [I

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p2, :cond_13

    .line 217
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result v2

    aput v2, v0, v1

    .line 218
    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeString(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_13
    return-object v0
.end method

.method private writePointer(I)V
    .registers 3

    const v0, 0xc000

    or-int/2addr p1, v0

    .line 241
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    return-void
.end method


# virtual methods
.method public clearRewind()V
    .registers 2

    const/4 v0, -0x1

    .line 97
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->savedWritePos:I

    return-void
.end method

.method public getRemaining()I
    .registers 2

    .line 236
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->data:[B

    array-length v0, v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public getWritePosition()I
    .registers 1

    .line 61
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    return p0
.end method

.method public rewind(I)V
    .registers 4

    .line 74
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->savedWritePos:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_10

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    if-gt p1, v0, :cond_10

    if-ltz p1, :cond_10

    .line 78
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->savedWritePos:I

    .line 79
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    return-void

    .line 75
    :cond_10
    new-instance p0, Ljava/io/IOException;

    const-string p1, "invalid rewind"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public unrewind()V
    .registers 3

    .line 88
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->savedWritePos:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_a

    .line 91
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    .line 92
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->savedWritePos:I

    return-void

    .line 89
    :cond_a
    new-instance p0, Ljava/io/IOException;

    const-string v0, "no rewind is in effect"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeBytes([B)V
    .registers 6

    .line 144
    array-length v0, p1

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->checkRemaining(I)V

    .line 145
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->data:[B

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 146
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    return-void
.end method

.method public writeLabels([Ljava/lang/String;)V
    .registers 10

    .line 180
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->labelDictionary:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 181
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 182
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 184
    invoke-static {v4, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_33

    .line 185
    invoke-direct {p0, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writePointer(I)V

    return-void

    .line 187
    :cond_33
    invoke-static {v4, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->labelsAreSuffix([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 189
    array-length v6, v4

    if-le v6, v2, :cond_d

    .line 190
    array-length v2, v4

    move v3, v5

    goto :goto_d

    :cond_3f
    if-lez v2, :cond_4b

    .line 198
    array-length v0, p1

    sub-int/2addr v0, v2

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writePartialLabelsNoCompression([Ljava/lang/String;I)[I

    move-result-object v0

    .line 199
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writePointer(I)V

    goto :goto_4f

    .line 201
    :cond_4b
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeLabelsNoCompression([Ljava/lang/String;)[I

    move-result-object v0

    .line 207
    :goto_4f
    array-length v3, p1

    move v4, v1

    :goto_51
    array-length v5, p1

    sub-int/2addr v5, v2

    if-ge v4, v5, :cond_6a

    .line 208
    new-array v5, v3, [Ljava/lang/String;

    .line 209
    invoke-static {p1, v4, v5, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 210
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->labelDictionary:Ljava/util/Map;

    aget v7, v0, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, -0x1

    goto :goto_51

    :cond_6a
    return-void
.end method

.method public writeLabelsNoCompression([Ljava/lang/String;)[I
    .registers 3

    .line 229
    array-length v0, p1

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writePartialLabelsNoCompression([Ljava/lang/String;I)[I

    move-result-object p1

    const/4 v0, 0x0

    .line 230
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt8(I)V

    return-object p1
.end method

.method public writeString(Ljava/lang/String;)V
    .registers 3

    .line 156
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getUtf8Charset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 157
    array-length v0, p1

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt8(I)V

    .line 158
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeBytes([B)V

    return-void
.end method

.method public writeTextEntry(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;)V
    .registers 3

    .line 162
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->toBytes()[B

    move-result-object p1

    .line 163
    array-length v0, p1

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt8(I)V

    .line 164
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeBytes([B)V

    return-void
.end method

.method public writeUInt16(I)V
    .registers 7

    const/4 v0, 0x2

    .line 118
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->checkRemaining(I)V

    .line 119
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->data:[B

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v1, v2

    add-int/2addr v2, v0

    .line 120
    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    and-int/lit16 p0, p1, 0xff

    int-to-byte p0, p0

    aput-byte p0, v1, v3

    return-void
.end method

.method public writeUInt32(J)V
    .registers 13

    const/4 v0, 0x4

    .line 130
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->checkRemaining(I)V

    .line 131
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->data:[B

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    const/16 v4, 0x18

    ushr-long v4, p1, v4

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v1, v2

    add-int/lit8 v4, v2, 0x2

    .line 132
    iput v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    const/16 v5, 0x10

    ushr-long v8, p1, v5

    and-long/2addr v8, v6

    long-to-int v5, v8

    int-to-byte v5, v5

    aput-byte v5, v1, v3

    add-int/lit8 v3, v2, 0x3

    .line 133
    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    const/16 v5, 0x8

    ushr-long v8, p1, v5

    and-long/2addr v8, v6

    long-to-int v5, v8

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    add-int/2addr v2, v0

    .line 134
    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    and-long p0, p1, v6

    long-to-int p0, p0

    int-to-byte p0, p0

    aput-byte p0, v1, v3

    return-void
.end method

.method public writeUInt8(I)V
    .registers 5

    const/4 v0, 0x1

    .line 107
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->checkRemaining(I)V

    .line 108
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->data:[B

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->pos:I

    and-int/lit16 p0, p1, 0xff

    int-to-byte p0, p0

    aput-byte p0, v0, v1

    return-void
.end method
