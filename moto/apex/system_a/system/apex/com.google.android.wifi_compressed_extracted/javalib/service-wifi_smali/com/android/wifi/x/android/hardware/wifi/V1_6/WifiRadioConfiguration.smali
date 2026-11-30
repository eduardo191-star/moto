.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;
.super Ljava/lang/Object;
.source "WifiRadioConfiguration.java"


# instance fields
.field public antennaMode:I

.field public bandInfo:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->bandInfo:I

    .line 15
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->antennaMode:I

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

    .line 25
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;

    if-eq v2, v3, :cond_11

    return v1

    .line 28
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;

    .line 29
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->bandInfo:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->bandInfo:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 32
    :cond_1a
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->antennaMode:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->antennaMode:I

    if-eq p0, p1, :cond_21

    return v1

    :cond_21
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 40
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->bandInfo:I

    .line 41
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->antennaMode:I

    .line 42
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 40
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 85
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->bandInfo:I

    const-wide/16 v0, 0x4

    add-long/2addr p3, v0

    .line 86
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->antennaMode:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.bandInfo = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->bandInfo:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiBand;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    const-string v1, ", .antennaMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->antennaMode:I

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiAntennaMode;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
