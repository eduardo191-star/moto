.class public Lcom/android/server/uwb/data/UwbTwoWayMeasurement;
.super Ljava/lang/Object;
.source "UwbTwoWayMeasurement.java"


# instance fields
.field public mAoaAzimuth:F

.field public mAoaAzimuthFom:I

.field public mAoaDestAzimuth:F

.field public mAoaDestAzimuthFom:I

.field public mAoaDestElevation:F

.field public mAoaDestElevationFom:I

.field public mAoaElevation:F

.field public mAoaElevationFom:I

.field public mDistance:I

.field public mMacAddress:[B

.field public mNLoS:I

.field public mRssi:I

.field public mSlotIndex:I

.field public mStatus:I


# direct methods
.method public constructor <init>([BIIIIIIIIIIIII)V
    .registers 15

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mMacAddress:[B

    .line 44
    iput p2, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mStatus:I

    .line 45
    iput p3, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mNLoS:I

    const/16 p1, 0x1b

    if-ne p2, p1, :cond_e

    neg-int p4, p4

    .line 48
    :cond_e
    iput p4, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mDistance:I

    .line 49
    invoke-direct {p0, p5}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->toFloatFromQFormat(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaAzimuth:F

    .line 50
    iput p6, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaAzimuthFom:I

    .line 51
    invoke-direct {p0, p7}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->toFloatFromQFormat(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaElevation:F

    .line 52
    iput p8, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaElevationFom:I

    .line 53
    invoke-direct {p0, p9}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->toFloatFromQFormat(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestAzimuth:F

    .line 54
    iput p10, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestAzimuthFom:I

    .line 55
    invoke-direct {p0, p11}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->toFloatFromQFormat(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestElevation:F

    .line 56
    iput p12, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestElevationFom:I

    .line 57
    iput p13, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mSlotIndex:I

    neg-int p1, p14

    .line 64
    div-int/lit8 p1, p1, 0x2

    const/16 p2, -0x7f

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mRssi:I

    return-void
.end method

.method private toFloatFromQFormat(I)F
    .registers 3

    const/16 p0, 0x10

    .line 143
    invoke-static {p1, p0}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p0

    const/16 p1, 0x9

    const/4 v0, 0x7

    invoke-static {p0, p1, v0}, Lcom/android/server/uwb/util/UwbUtil;->convertQFormatToFloat(III)F

    move-result p0

    return p0
.end method


# virtual methods
.method public convertStatusCode()I
    .registers 2

    .line 131
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mStatus:I

    if-eqz p0, :cond_f

    const/4 v0, 0x5

    if-eq p0, v0, :cond_d

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_f

    const/4 p0, -0x1

    return p0

    :cond_d
    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public getAoaAzimuth()F
    .registers 1

    .line 84
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaAzimuth:F

    return p0
.end method

.method public getAoaAzimuthFom()I
    .registers 1

    .line 88
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaAzimuthFom:I

    return p0
.end method

.method public getAoaDestAzimuth()F
    .registers 1

    .line 100
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestAzimuth:F

    return p0
.end method

.method public getAoaDestAzimuthFom()I
    .registers 1

    .line 104
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestAzimuthFom:I

    return p0
.end method

.method public getAoaDestElevation()F
    .registers 1

    .line 108
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestElevation:F

    return p0
.end method

.method public getAoaDestElevationFom()I
    .registers 1

    .line 112
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestElevationFom:I

    return p0
.end method

.method public getAoaElevation()F
    .registers 1

    .line 92
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaElevation:F

    return p0
.end method

.method public getAoaElevationFom()I
    .registers 1

    .line 96
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaElevationFom:I

    return p0
.end method

.method public getDistance()I
    .registers 1

    .line 80
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mDistance:I

    return p0
.end method

.method public getMacAddress()[B
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mMacAddress:[B

    return-object p0
.end method

.method public getNLoS()I
    .registers 1

    .line 76
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mNLoS:I

    return p0
.end method

.method public getRangingStatus()I
    .registers 1

    .line 72
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mStatus:I

    return p0
.end method

.method public getRssi()I
    .registers 1

    .line 119
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mRssi:I

    return p0
.end method

.method public getSlotIndex()I
    .registers 1

    .line 116
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mSlotIndex:I

    return p0
.end method

.method public isStatusCodeOk()Z
    .registers 2

    .line 123
    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mStatus:I

    if-eqz p0, :cond_b

    const/16 v0, 0x1b

    if-ne p0, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbTwoWayMeasurement {  MacAddress = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mMacAddress:[B

    .line 149
    invoke-static {v1}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", RangingStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", NLoS = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mNLoS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Distance = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mDistance:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaAzimuth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuthFom = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaAzimuthFom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaElevation:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevationFom = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaElevationFom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaDestAzimuth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestAzimuth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaDestAzimuthFom = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestAzimuthFom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaDestElevation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestElevation:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaDestElevationFom = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mAoaDestElevationFom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", SlotIndex = 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mSlotIndex:I

    .line 161
    invoke-static {v1}, Lcom/android/server/uwb/util/UwbUtil;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", RSSI = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->mRssi:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
