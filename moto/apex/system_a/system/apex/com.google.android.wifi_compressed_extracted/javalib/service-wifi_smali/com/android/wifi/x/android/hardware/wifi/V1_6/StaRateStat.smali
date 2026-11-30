.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;
.super Ljava/lang/Object;
.source "StaRateStat.java"


# instance fields
.field public mpduLost:I

.field public rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

.field public retries:I

.field public rxMpdu:I

.field public txMpdu:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->txMpdu:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rxMpdu:I

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->mpduLost:I

    .line 24
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->retries:I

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

    .line 34
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;

    if-eq v2, v3, :cond_11

    return v1

    .line 37
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;

    .line 38
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 41
    :cond_1e
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->txMpdu:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->txMpdu:I

    if-eq v2, v3, :cond_25

    return v1

    .line 44
    :cond_25
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rxMpdu:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rxMpdu:I

    if-eq v2, v3, :cond_2c

    return v1

    .line 47
    :cond_2c
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->mpduLost:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->mpduLost:I

    if-eq v2, v3, :cond_33

    return v1

    .line 50
    :cond_33
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->retries:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->retries:I

    if-eq p0, p1, :cond_3a

    return v1

    :cond_3a
    return v0
.end method

.method public final hashCode()I
    .registers 5

    .line 58
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    .line 59
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->txMpdu:I

    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rxMpdu:I

    .line 61
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->mpduLost:I

    .line 62
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->retries:I

    .line 63
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 58
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 112
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x14

    add-long/2addr v0, p3

    .line 113
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->txMpdu:I

    const-wide/16 v0, 0x18

    add-long/2addr v0, p3

    .line 114
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rxMpdu:I

    const-wide/16 v0, 0x1c

    add-long/2addr v0, p3

    .line 115
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->mpduLost:I

    const-wide/16 v0, 0x20

    add-long/2addr p3, v0

    .line 116
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->retries:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.rateInfo = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 71
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 72
    const-string v1, ", .txMpdu = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->txMpdu:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 74
    const-string v1, ", .rxMpdu = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rxMpdu:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    const-string v1, ", .mpduLost = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->mpduLost:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 78
    const-string v1, ", .retries = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->retries:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
