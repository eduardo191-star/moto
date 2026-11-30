.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;
.super Ljava/lang/Object;
.source "StaLinkLayerStats.java"


# instance fields
.field public iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

.field public radios:Ljava/util/ArrayList;

.field public timeStampInMs:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    .line 6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    const-wide/16 v0, 0x0

    .line 12
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->timeStampInMs:J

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

    .line 22
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;

    if-eq v2, v3, :cond_11

    return v1

    .line 25
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;

    .line 26
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 29
    :cond_1e
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    return v1

    .line 32
    :cond_29
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->timeStampInMs:J

    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->timeStampInMs:J

    cmp-long p0, v2, p0

    if-eqz p0, :cond_32

    return v1

    :cond_32
    return v0
.end method

.method public final hashCode()I
    .registers 5

    .line 40
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    .line 41
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    .line 42
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->timeStampInMs:J

    .line 43
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 40
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 88
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0xe0

    add-long v7, p3, v0

    const-wide/16 v0, 0xe8

    add-long/2addr v0, p3

    .line 90
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x50

    int-to-long v3, v1

    .line 92
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 91
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 95
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_23
    if-ge v1, v0, :cond_38

    .line 97
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;-><init>()V

    mul-int/lit8 v4, v1, 0x50

    int-to-long v4, v4

    .line 98
    invoke-virtual {v3, v2, p1, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 99
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_38
    const-wide/16 v0, 0xf0

    add-long/2addr p3, v0

    .line 102
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->timeStampInMs:J

    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0xf8

    .line 61
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 62
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.iface = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 52
    const-string v1, ", .radios = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 54
    const-string v1, ", .timeStampInMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->timeStampInMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 56
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
