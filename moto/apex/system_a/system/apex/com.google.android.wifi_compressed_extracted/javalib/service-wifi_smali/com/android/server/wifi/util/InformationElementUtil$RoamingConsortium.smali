.class public Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public anqpOICount:I

.field private roamingConsortiums:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1606
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1607
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->anqpOICount:I

    const/4 v0, 0x0

    .line 1609
    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->roamingConsortiums:[J

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 11

    .line 1616
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_6c

    .line 1620
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1621
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->anqpOICount:I

    .line 1623
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v2, v1, 0xff

    and-int/lit8 v1, v1, 0xf

    ushr-int/lit8 v2, v2, 0x4

    and-int/lit8 v2, v2, 0xf

    .line 1626
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p1, p1

    const/4 v3, 0x2

    sub-int/2addr p1, v3

    sub-int/2addr p1, v1

    sub-int/2addr p1, v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-lez v1, :cond_3b

    if-lez v2, :cond_39

    if-lez p1, :cond_37

    const/4 v6, 0x3

    goto :goto_3c

    :cond_37
    move v6, v3

    goto :goto_3c

    :cond_39
    move v6, v5

    goto :goto_3c

    :cond_3b
    move v6, v4

    .line 1637
    :goto_3c
    new-array v6, v6, [J

    iput-object v6, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->roamingConsortiums:[J

    if-lez v1, :cond_4d

    .line 1638
    array-length v7, v6

    if-lez v7, :cond_4d

    .line 1639
    sget-object v7, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 1640
    invoke-static {v0, v7, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v7

    aput-wide v7, v6, v4

    :cond_4d
    if-lez v2, :cond_5c

    .line 1642
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->roamingConsortiums:[J

    array-length v4, v1

    if-le v4, v5, :cond_5c

    .line 1643
    sget-object v4, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 1644
    invoke-static {v0, v4, v2}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v6

    aput-wide v6, v1, v5

    :cond_5c
    if-lez p1, :cond_6b

    .line 1646
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->roamingConsortiums:[J

    array-length v1, p0

    if-le v1, v3, :cond_6b

    .line 1647
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 1648
    invoke-static {v0, v1, p1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    aput-wide v0, p0, v3

    :cond_6b
    return-void

    .line 1617
    :cond_6c
    const-string p0, "Element id is not ROAMING_CONSORTIUM, : "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public getRoamingConsortiums()[J
    .registers 1

    .line 1612
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->roamingConsortiums:[J

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1654
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RoamingConsortium ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1656
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "anqpOICount: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->anqpOICount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1657
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", roamingConsortiums: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->roamingConsortiums:[J

    if-nez p0, :cond_28

    const-string p0, "null"

    goto :goto_2c

    .line 1658
    :cond_28
    invoke-static {p0}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object p0

    :goto_2c
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1657
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1659
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1660
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
