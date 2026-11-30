.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;
.super Ljava/lang/Object;
.source "StaLinkLayerIfacePacketStats.java"


# instance fields
.field public lostMpdu:J

.field public retries:J

.field public rxMpdu:J

.field public txMpdu:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 8
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    .line 12
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    .line 16
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    .line 20
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 30
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    if-eq v2, v3, :cond_11

    return v1

    .line 33
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 34
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iget-wide v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1c

    return v1

    .line 37
    :cond_1c
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    iget-wide v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_25

    return v1

    .line 40
    :cond_25
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iget-wide v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2e

    return v1

    .line 43
    :cond_2e
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    cmp-long p0, v2, p0

    if-eqz p0, :cond_37

    return v1

    :cond_37
    return v0
.end method

.method public final hashCode()I
    .registers 6

    .line 51
    iget-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    .line 52
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    .line 53
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    .line 54
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-wide v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    .line 55
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 51
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 102
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 103
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    const-wide/16 v0, 0x10

    add-long/2addr v0, p3

    .line 104
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    const-wide/16 v0, 0x18

    add-long/2addr p3, v0

    .line 105
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.rxMpdu = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 64
    const-string v1, ", .txMpdu = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 66
    const-string v1, ", .lostMpdu = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 68
    const-string v1, ", .retries = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 70
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
