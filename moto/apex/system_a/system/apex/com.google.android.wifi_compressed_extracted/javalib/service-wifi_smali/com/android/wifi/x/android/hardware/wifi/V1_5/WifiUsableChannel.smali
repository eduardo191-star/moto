.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;
.super Ljava/lang/Object;
.source "WifiUsableChannel.java"


# instance fields
.field public channel:I

.field public channelBandwidth:I

.field public ifaceModeMask:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channel:I

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channelBandwidth:I

    return-void
.end method

.method public static final readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;
    .registers 13

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x10

    .line 71
    invoke-virtual {p0, v1, v2}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    const-wide/16 v2, 0x8

    .line 74
    invoke-virtual {v1, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v2

    mul-int/lit8 v3, v2, 0xc

    int-to-long v5, v3

    .line 76
    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const/4 v11, 0x1

    move-object v4, p0

    .line 75
    invoke-virtual/range {v4 .. v11}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p0

    .line 79
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_24
    if-ge v1, v2, :cond_37

    .line 81
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;-><init>()V

    mul-int/lit8 v5, v1, 0xc

    int-to-long v5, v5

    .line 82
    invoke-virtual {v3, v4, p0, v5, v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 83
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    :cond_37
    return-object v0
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

    .line 26
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;

    if-eq v2, v3, :cond_11

    return v1

    .line 29
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;

    .line 30
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channel:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channel:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 33
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channelBandwidth:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channelBandwidth:I

    if-eq v2, v3, :cond_21

    return v1

    .line 36
    :cond_21
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->ifaceModeMask:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->ifaceModeMask:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    return v1

    :cond_34
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 44
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channel:I

    .line 45
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channelBandwidth:I

    .line 46
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->ifaceModeMask:I

    .line 47
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 44
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 92
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channel:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 93
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channelBandwidth:I

    const-wide/16 v0, 0x8

    add-long/2addr p3, v0

    .line 94
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->ifaceModeMask:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.channel = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 56
    const-string v1, ", .channelBandwidth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channelBandwidth:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelWidthInMhz;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    const-string v1, ", .ifaceModeMask = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->ifaceModeMask:I

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiIfaceMode;->dumpBitfield(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
