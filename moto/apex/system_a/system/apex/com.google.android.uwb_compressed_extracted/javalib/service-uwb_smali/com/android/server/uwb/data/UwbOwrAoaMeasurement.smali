.class public Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;
.super Ljava/lang/Object;
.source "UwbOwrAoaMeasurement.java"


# instance fields
.field public blockIndex:I

.field public mAoaAzimuth:F

.field public mAoaAzimuthFom:I

.field public mAoaElevation:F

.field public mAoaElevationFom:I

.field public mFrameSequenceNumber:I

.field public mMacAddress:[B

.field public mNLoS:I

.field public mStatus:I


# direct methods
.method public constructor <init>([BIIIIIIII)V
    .registers 10

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mMacAddress:[B

    .line 35
    iput p2, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mStatus:I

    .line 36
    iput p3, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mNLoS:I

    .line 37
    iput p4, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mFrameSequenceNumber:I

    .line 38
    iput p5, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->blockIndex:I

    const/16 p1, 0x10

    .line 40
    invoke-static {p6, p1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p2

    const/16 p3, 0x9

    const/4 p4, 0x7

    .line 39
    invoke-static {p2, p3, p4}, Lcom/android/server/uwb/util/UwbUtil;->convertQFormatToFloat(III)F

    move-result p2

    iput p2, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaAzimuth:F

    .line 41
    iput p7, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaAzimuthFom:I

    .line 43
    invoke-static {p8, p1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p1

    .line 42
    invoke-static {p1, p3, p4}, Lcom/android/server/uwb/util/UwbUtil;->convertQFormatToFloat(III)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaElevation:F

    .line 44
    iput p9, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaElevationFom:I

    return-void
.end method


# virtual methods
.method public getAoaAzimuth()F
    .registers 1

    .line 68
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaAzimuth:F

    return p0
.end method

.method public getAoaAzimuthFom()I
    .registers 1

    .line 72
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaAzimuthFom:I

    return p0
.end method

.method public getAoaElevation()F
    .registers 1

    .line 76
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaElevation:F

    return p0
.end method

.method public getAoaElevationFom()I
    .registers 1

    .line 80
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaElevationFom:I

    return p0
.end method

.method public getBlockIndex()I
    .registers 1

    .line 64
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->blockIndex:I

    return p0
.end method

.method public getFrameSequenceNumber()I
    .registers 1

    .line 60
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mFrameSequenceNumber:I

    return p0
.end method

.method public getMacAddress()[B
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mMacAddress:[B

    return-object p0
.end method

.method public getNLoS()I
    .registers 1

    .line 56
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mNLoS:I

    return p0
.end method

.method public getRangingStatus()I
    .registers 1

    .line 52
    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mStatus:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbOwrAoaMeasurement {  MacAddress = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mMacAddress:[B

    .line 85
    invoke-static {v1}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Status = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", NLoS = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mNLoS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", FrameSequenceNumber = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mFrameSequenceNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", BlockIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->blockIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaAzimuth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuthFom = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaAzimuthFom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaElevation:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevationFom = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mAoaElevationFom:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
