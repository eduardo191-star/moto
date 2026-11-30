.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.source "MdnsKeyRecord.java"


# instance fields
.field private rData:[B


# direct methods
.method public constructor <init>([Ljava/lang/String;JZJ[B)V
    .registers 18

    move-object/from16 v0, p7

    const/16 v3, 0x19

    const/4 v4, 0x1

    move-object v1, p0

    move-object v2, p1

    move-wide v5, p2

    move v7, p4

    move-wide v8, p5

    .line 52
    invoke-direct/range {v1 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    if-eqz v0, :cond_16

    .line 55
    array-length p1, v0

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    :cond_16
    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 5

    const/16 v0, 0x19

    .line 41
    invoke-direct {p0, p1, v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 94
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 98
    :cond_a
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public getRData()[B
    .registers 2

    .line 60
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 63
    :cond_6
    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 86
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 3

    .line 68
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->getRemaining()I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    .line 69
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readBytes([B)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KEY: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 2

    .line 74
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->rData:[B

    if-eqz p0, :cond_7

    .line 75
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeBytes([B)V

    :cond_7
    return-void
.end method
