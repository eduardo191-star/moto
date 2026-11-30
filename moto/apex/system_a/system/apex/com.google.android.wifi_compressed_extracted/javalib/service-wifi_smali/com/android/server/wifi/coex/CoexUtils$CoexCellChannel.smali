.class public Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;
.super Ljava/lang/Object;
.source "CoexUtils.java"


# instance fields
.field private final mBand:I

.field private final mDownlinkBandwidthKhz:I

.field private final mDownlinkFreqKhz:I

.field private final mRat:I

.field private final mSubId:I

.field private final mUplinkBandwidthKhz:I

.field private final mUplinkFreqKhz:I


# direct methods
.method public constructor <init>(IIIIIII)V
    .registers 14

    .line 652
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 653
    const-string v1, "CoexUtils"

    if-lt p2, v0, :cond_c

    const/16 v0, 0x105

    if-le p2, v0, :cond_24

    :cond_c
    if-eqz p2, :cond_24

    .line 654
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Band is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " but should be a value from 1 to 261 or PhysicalChannelConfig.BAND_UNKNOWN"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    :cond_24
    const-string v0, " but should be >= 0 or PhysicalChannelConfig.FREQUENCY_UNKNOWN: -1"

    const/4 v2, -0x1

    if-gez p3, :cond_3f

    if-eq p3, v2, :cond_3f

    .line 658
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Downlink frequency is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    :cond_3f
    const-string v3, " but should be > 0 or PhysicalChannelConfig.CELL_BANDWIDTH_UNKNOWN: 0"

    if-gtz p4, :cond_59

    if-eqz p4, :cond_59

    .line 664
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Downlink bandwidth is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_59
    if-gez p5, :cond_71

    if-eq p5, v2, :cond_71

    .line 669
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Uplink frequency is "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_71
    if-gtz p6, :cond_89

    if-eqz p6, :cond_89

    .line 675
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Uplink bandwidth is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    :cond_89
    iput p1, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mRat:I

    .line 680
    iput p2, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mBand:I

    .line 681
    iput p3, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mDownlinkFreqKhz:I

    .line 682
    iput p4, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mDownlinkBandwidthKhz:I

    .line 683
    iput p5, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mUplinkFreqKhz:I

    .line 684
    iput p6, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mUplinkBandwidthKhz:I

    .line 685
    iput p7, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mSubId:I

    return-void
.end method

.method public constructor <init>(Landroid/telephony/PhysicalChannelConfig;I)V
    .registers 11

    .line 693
    invoke-virtual {p1}, Landroid/telephony/PhysicalChannelConfig;->getNetworkType()I

    move-result v1

    .line 694
    invoke-virtual {p1}, Landroid/telephony/PhysicalChannelConfig;->getBand()I

    move-result v2

    .line 695
    invoke-virtual {p1}, Landroid/telephony/PhysicalChannelConfig;->getDownlinkFrequencyKhz()I

    move-result v3

    .line 696
    invoke-virtual {p1}, Landroid/telephony/PhysicalChannelConfig;->getCellBandwidthDownlinkKhz()I

    move-result v4

    .line 697
    invoke-virtual {p1}, Landroid/telephony/PhysicalChannelConfig;->getUplinkFrequencyKhz()I

    move-result v5

    .line 698
    invoke-virtual {p1}, Landroid/telephony/PhysicalChannelConfig;->getCellBandwidthUplinkKhz()I

    move-result v6

    move-object v0, p0

    move v7, p2

    .line 693
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;-><init>(IIIIIII)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 746
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 747
    :cond_a
    check-cast p1, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;

    .line 748
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getRat()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getRat()I

    move-result v3

    if-ne v1, v3, :cond_53

    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getBand()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getBand()I

    move-result v3

    if-ne v1, v3, :cond_53

    .line 749
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v3

    if-ne v1, v3, :cond_53

    .line 750
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v3

    if-ne v1, v3, :cond_53

    .line 751
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkFreqKhz()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkFreqKhz()I

    move-result v3

    if-ne v1, v3, :cond_53

    .line 752
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkBandwidthKhz()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkBandwidthKhz()I

    move-result v3

    if-ne v1, v3, :cond_53

    .line 753
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getSubId()I

    move-result p0

    invoke-virtual {p1}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getSubId()I

    move-result p1

    if-ne p0, p1, :cond_53

    return v0

    :cond_53
    return v2
.end method

.method public getBand()I
    .registers 1

    .line 707
    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mBand:I

    return p0
.end method

.method public getDownlinkBandwidthKhz()I
    .registers 1

    .line 715
    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mDownlinkBandwidthKhz:I

    return p0
.end method

.method public getDownlinkFreqKhz()I
    .registers 1

    .line 711
    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mDownlinkFreqKhz:I

    return p0
.end method

.method public getRat()I
    .registers 1

    .line 703
    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mRat:I

    return p0
.end method

.method public getSubId()I
    .registers 1

    .line 727
    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mSubId:I

    return p0
.end method

.method public getUplinkBandwidthKhz()I
    .registers 1

    .line 723
    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mUplinkBandwidthKhz:I

    return p0
.end method

.method public getUplinkFreqKhz()I
    .registers 1

    .line 719
    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mUplinkFreqKhz:I

    return p0
.end method

.method public hashCode()I
    .registers 9

    .line 758
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getRat()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getBand()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 759
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 760
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkFreqKhz()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkBandwidthKhz()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getSubId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 758
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 732
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CoexCellChannel{rat="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mRat:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", band="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mBand:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dlFreqKhz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mDownlinkFreqKhz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dlBandwidthKhz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mDownlinkBandwidthKhz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ulFreqKhz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mUplinkFreqKhz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ulBandwidthKhz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mUplinkBandwidthKhz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->mSubId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
