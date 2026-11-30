.class public Lcom/android/server/wifi/util/InformationElementUtil$Vsa;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public IsMboApCellularDataAware:Z

.field public IsMboCapable:Z

.field public IsOceCapable:Z

.field public anqpDomainID:I

.field public hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field public mboAssociationDisallowedReasonCode:I

.field public oui:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1664
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1671
    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    const/4 v0, 0x0

    .line 1672
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->anqpDomainID:I

    .line 1674
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsMboCapable:Z

    .line 1675
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsMboApCellularDataAware:Z

    .line 1676
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsOceCapable:Z

    const/4 v0, -0x1

    .line 1677
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->mboAssociationDisallowedReasonCode:I

    return-void
.end method

.method private parseVsaHs20(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 7

    .line 1721
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1722
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    const/4 v2, 0x5

    if-lt v1, v2, :cond_6c

    .line 1725
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 1727
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v2, v1, 0xff

    shr-int/lit8 v2, v2, 0x4

    and-int/lit8 v2, v2, 0xf

    const/4 v3, 0x2

    if-eqz v2, :cond_36

    const/4 v4, 0x1

    if-eq v2, v4, :cond_31

    if-eq v2, v3, :cond_2c

    .line 1739
    sget-object v2, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->Unknown:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    goto :goto_3a

    .line 1736
    :cond_2c
    sget-object v2, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R3:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    goto :goto_3a

    .line 1733
    :cond_31
    sget-object v2, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R2:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    goto :goto_3a

    .line 1730
    :cond_36
    sget-object v2, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R1:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    :goto_3a
    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_6c

    and-int/2addr v1, v3

    .line 1747
    const-string v2, "HS20 indication element too short: "

    if-eqz v1, :cond_55

    .line 1749
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    const/16 v3, 0x9

    if-lt v1, v3, :cond_4e

    .line 1753
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    goto :goto_56

    .line 1750
    :cond_4e
    iget-object p0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    invoke-static {v2, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void

    :cond_55
    const/4 v3, 0x7

    .line 1755
    :goto_56
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    if-lt v1, v3, :cond_66

    .line 1759
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    iput p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->anqpDomainID:I

    return-void

    .line 1756
    :cond_66
    iget-object p0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    invoke-static {v2, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    :cond_6c
    return-void
.end method

.method private parseVsaMboOce(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 7

    .line 1682
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1686
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 1688
    :goto_f
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_52

    .line 1689
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 1690
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    if-eqz v2, :cond_52

    .line 1692
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-le v2, v3, :cond_2b

    goto :goto_52

    .line 1695
    :cond_2b
    new-array v2, v2, [B

    .line 1696
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 v3, 0x0

    if-eq v0, v1, :cond_45

    const/4 v4, 0x4

    if-eq v0, v4, :cond_3e

    const/16 v2, 0x65

    if-eq v0, v2, :cond_3b

    goto :goto_f

    .line 1707
    :cond_3b
    iput-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsOceCapable:Z

    goto :goto_f

    .line 1704
    :cond_3e
    aget-byte v0, v2, v3

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->mboAssociationDisallowedReasonCode:I

    goto :goto_f

    .line 1699
    :cond_45
    iput-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsMboCapable:Z

    .line 1700
    aget-byte v0, v2, v3

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_4e

    goto :goto_4f

    :cond_4e
    move v1, v3

    :goto_4f
    iput-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsMboApCellularDataAware:Z

    goto :goto_f

    :cond_52
    :goto_52
    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 7

    .line 1771
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_7

    goto :goto_48

    .line 1778
    :cond_7
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->oui:[B

    .line 1779
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0x10

    shl-int/2addr v0, v2

    iget-object v3, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v4, 0x1

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v0, v3

    iget-object v3, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v4, 0x2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v0, v3

    const v3, 0x506f9a

    if-ne v0, v3, :cond_48

    .line 1783
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_48

    .line 1784
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v1

    if-eq v0, v2, :cond_45

    const/16 v1, 0x16

    if-eq v0, v1, :cond_41

    goto :goto_48

    .line 1790
    :cond_41
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->parseVsaMboOce(Landroid/net/wifi/ScanResult$InformationElement;)V

    return-void

    .line 1787
    :cond_45
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->parseVsaHs20(Landroid/net/wifi/ScanResult$InformationElement;)V

    :cond_48
    :goto_48
    return-void
.end method
