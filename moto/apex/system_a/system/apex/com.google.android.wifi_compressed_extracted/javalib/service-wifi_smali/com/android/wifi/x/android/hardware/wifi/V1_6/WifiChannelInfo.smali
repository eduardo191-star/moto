.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;
.super Ljava/lang/Object;
.source "WifiChannelInfo.java"


# instance fields
.field public centerFreq:I

.field public centerFreq0:I

.field public centerFreq1:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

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

    .line 30
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 33
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    .line 34
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 37
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    if-eq v2, v3, :cond_21

    return v1

    .line 40
    :cond_21
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    if-eq v2, v3, :cond_28

    return v1

    .line 43
    :cond_28
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

    if-eq p0, p1, :cond_2f

    return v1

    :cond_2f
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 51
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    .line 52
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    .line 53
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    .line 54
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

    .line 55
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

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
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 103
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 104
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    const-wide/16 v0, 0xc

    add-long/2addr p3, v0

    .line 105
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.width = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelWidthInMhz;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    const-string v1, ", .centerFreq = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 66
    const-string v1, ", .centerFreq0 = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 68
    const-string v1, ", .centerFreq1 = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 70
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 133
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 134
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    .line 135
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc

    add-long/2addr p2, v0

    .line 136
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt32(JI)V

    return-void
.end method
