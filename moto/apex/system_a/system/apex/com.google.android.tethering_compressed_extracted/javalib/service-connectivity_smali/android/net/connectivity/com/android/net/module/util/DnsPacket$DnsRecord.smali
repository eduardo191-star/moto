.class public Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
.super Ljava/lang/Object;
.source "DnsPacket.java"


# instance fields
.field public final dName:Ljava/lang/String;

.field private final mRdata:[B

.field public final nsClass:I

.field public final nsType:I

.field public final rType:I

.field public final ttl:J


# direct methods
.method protected constructor <init>(ILjava/nio/ByteBuffer;)V
    .registers 6

    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 289
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->rType:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 291
    invoke-static {p2, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacketUtils$DnsRecordParser;->parseName(Ljava/nio/ByteBuffer;IZ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->dName:Ljava/lang/String;

    .line 293
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xff

    if-gt v1, v2, :cond_50

    .line 297
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    .line 298
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsClass:I

    if-eqz p1, :cond_48

    .line 301
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->ttl:J

    .line 302
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p1

    .line 303
    new-array p1, p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->mRdata:[B

    .line 304
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-void

    :cond_48
    const-wide/16 p1, 0x0

    .line 306
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->ttl:J

    const/4 p1, 0x0

    .line 307
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->mRdata:[B

    return-void

    .line 294
    :cond_50
    const-string p0, "Parse name fail, name size is too long: "

    .line 295
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static parse(ILjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/BufferUnderflowException;,
            Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
        }
    .end annotation

    .line 320
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 323
    invoke-static {p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacketUtils$DnsRecordParser;->parseName(Ljava/nio/ByteBuffer;IZ)Ljava/lang/String;

    .line 326
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    .line 327
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v0, 0x40

    if-eq v1, v0, :cond_33

    const/16 v0, 0x41

    if-eq v1, v0, :cond_25

    .line 338
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;-><init>(ILjava/nio/ByteBuffer;)V

    return-object v0

    :cond_25
    if-nez p0, :cond_2d

    .line 336
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;-><init>(ILjava/nio/ByteBuffer;)V

    return-object v0

    :cond_2d
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;-><init>(ILjava/nio/ByteBuffer;)V

    return-object v0

    .line 333
    :cond_33
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;-><init>(ILjava/nio/ByteBuffer;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 464
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_10

    return v3

    .line 465
    :cond_10
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;

    .line 466
    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->rType:I

    iget v2, p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->rType:I

    if-ne v1, v2, :cond_41

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    iget v2, p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    if-ne v1, v2, :cond_41

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsClass:I

    iget v2, p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsClass:I

    if-ne v1, v2, :cond_41

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->ttl:J

    iget-wide v4, p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->ttl:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_41

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->dName:Ljava/lang/String;

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->dName:Ljava/lang/String;

    .line 470
    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_41

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->mRdata:[B

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->mRdata:[B

    .line 471
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_41

    return v0

    :cond_41
    return v3
.end method

.method public getRR()[B
    .registers 1

    .line 436
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->mRdata:[B

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public hashCode()I
    .registers 5

    .line 476
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->dName:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->ttl:J

    long-to-int v3, v1

    mul-int/lit8 v3, v3, 0x25

    add-int/2addr v0, v3

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    mul-int/lit8 v1, v1, 0x29

    add-int/2addr v0, v1

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    mul-int/lit8 v1, v1, 0x2b

    add-int/2addr v0, v1

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsClass:I

    mul-int/lit8 v1, v1, 0x2f

    add-int/2addr v0, v1

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->rType:I

    mul-int/lit8 v1, v1, 0x35

    add-int/2addr v0, v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->mRdata:[B

    .line 482
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 487
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DnsRecord{rType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->rType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->dName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', nsType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nsClass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsClass:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ttl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->ttl:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRdata="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->mRdata:[B

    .line 493
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
