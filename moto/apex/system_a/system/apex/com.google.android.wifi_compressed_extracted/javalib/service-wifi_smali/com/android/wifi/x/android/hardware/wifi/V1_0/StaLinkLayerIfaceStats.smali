.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;
.super Ljava/lang/Object;
.source "StaLinkLayerIfaceStats.java"


# instance fields
.field public avgRssiMgmt:I

.field public beaconRx:I

.field public wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

.field public wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

.field public wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

.field public wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->beaconRx:I

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->avgRssiMgmt:I

    .line 16
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 20
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 24
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 28
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 38
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    if-eq v2, v3, :cond_11

    return v1

    .line 41
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    .line 42
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->beaconRx:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->beaconRx:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 45
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->avgRssiMgmt:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->avgRssiMgmt:I

    if-eq v2, v3, :cond_21

    return v1

    .line 48
    :cond_21
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 51
    :cond_2c
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_37

    return v1

    .line 54
    :cond_37
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_42

    return v1

    .line 57
    :cond_42
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4d

    return v1

    :cond_4d
    return v0
.end method

.method public final hashCode()I
    .registers 8

    .line 65
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->beaconRx:I

    .line 66
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->avgRssiMgmt:I

    .line 67
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 68
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 69
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 70
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    .line 71
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 65
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 8

    .line 122
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->beaconRx:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 123
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->avgRssiMgmt:I

    .line 124
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    const-wide/16 v1, 0x8

    add-long/2addr v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 125
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    const-wide/16 v1, 0x28

    add-long/2addr v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 126
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    const-wide/16 v1, 0x48

    add-long/2addr v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 127
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    const-wide/16 v0, 0x68

    add-long/2addr p3, v0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.beaconRx = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 79
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->beaconRx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    const-string v1, ", .avgRssiMgmt = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->avgRssiMgmt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    const-string v1, ", .wmeBePktStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 84
    const-string v1, ", .wmeBkPktStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 86
    const-string v1, ", .wmeViPktStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 88
    const-string v1, ", .wmeVoPktStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 90
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
