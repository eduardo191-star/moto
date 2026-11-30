.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.super Ljava/lang/Object;
.source "MdnsRecord.java"


# instance fields
.field private final cls:I

.field protected final name:[Ljava/lang/String;

.field private final receiptTimeMillis:J

.field private final ttlMillis:J

.field private final type:I


# direct methods
.method protected constructor <init>([Ljava/lang/String;IIJZJ)V
    .registers 9

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    .line 117
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->type:I

    if-eqz p6, :cond_d

    const p1, 0x8000

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    or-int/2addr p1, p3

    .line 118
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->cls:I

    .line 119
    iput-wide p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->receiptTimeMillis:J

    .line 120
    iput-wide p7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->ttlMillis:J

    return-void
.end method

.method protected constructor <init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 7

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    .line 81
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->type:I

    .line 82
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->cls:I

    .line 83
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->receiptTimeMillis:J

    if-eqz p4, :cond_1a

    const-wide/16 p1, 0x0

    .line 87
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->ttlMillis:J

    return-void

    .line 89
    :cond_1a
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt32()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->ttlMillis:J

    .line 90
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result p1

    .line 92
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->setLimit(I)V

    .line 93
    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V

    .line 94
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->clearLimit()V

    return-void
.end method

.method public static labelsAreSuffix([Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 8

    .line 137
    array-length v0, p1

    array-length v1, p0

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_8

    return v1

    :cond_8
    move v3, v1

    .line 143
    :goto_9
    array-length v4, p0

    if-ge v3, v4, :cond_1c

    .line 144
    aget-object v4, p0, v3

    add-int v5, v3, v0

    aget-object v5, p1, v5

    invoke-static {v4, v5}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_19

    return v1

    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_1c
    return v2
.end method

.method public static labelsToString([Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 132
    :cond_4
    const-string v0, "."

    invoke-static {v0, p0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 283
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 287
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 289
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->type:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->type:I

    if-ne p0, p1, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    return v1
.end method

.method public final getCacheFlush()Z
    .registers 2

    .line 179
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->cls:I

    const v0, 0x8000

    and-int/2addr p0, v0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public getName()[Ljava/lang/String;
    .registers 1

    .line 159
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    return-object p0
.end method

.method public final getReceiptTime()J
    .registers 3

    .line 154
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->receiptTimeMillis:J

    return-wide v0
.end method

.method public final getRecordClass()I
    .registers 2

    .line 174
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->cls:I

    const v0, -0x8001

    and-int/2addr p0, v0

    return p0
.end method

.method public getRemainingTTL(J)J
    .registers 10

    .line 201
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->receiptTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    .line 206
    iget-wide v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->ttlMillis:J

    if-nez v4, :cond_b

    return-wide v5

    :cond_b
    sub-long/2addr p1, v0

    cmp-long p0, p1, v5

    if-lez p0, :cond_11

    return-wide v2

    :cond_11
    sub-long/2addr v5, p1

    return-wide v5
.end method

.method public final getTtl()J
    .registers 3

    .line 164
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->ttlMillis:J

    return-wide v0
.end method

.method public final getType()I
    .registers 1

    .line 169
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->type:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 295
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsLabelsUpperCase([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->type:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final isUnicastReplyRequested()Z
    .registers 2

    .line 189
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->cls:I

    const v0, 0x8000

    and-int/2addr p0, v0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method protected abstract readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
.end method

.method public final write(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->writeHeaderFields(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V

    .line 242
    invoke-virtual {p0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRemainingTTL(J)J

    move-result-wide p2

    const-wide/16 v0, 0x3e8

    div-long/2addr p2, v0

    invoke-virtual {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt32(J)V

    .line 244
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result p2

    const/4 p3, 0x0

    .line 245
    invoke-virtual {p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 246
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result p3

    .line 248
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V

    .line 251
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result p0

    sub-int/2addr p0, p3

    .line 253
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->rewind(I)V

    .line 254
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 255
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->unrewind()V

    return-void
.end method

.method protected abstract writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
.end method

.method public final writeHeaderFields(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 3

    .line 227
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeLabels([Ljava/lang/String;)V

    .line 228
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->type:I

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 229
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->cls:I

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    return-void
.end method
