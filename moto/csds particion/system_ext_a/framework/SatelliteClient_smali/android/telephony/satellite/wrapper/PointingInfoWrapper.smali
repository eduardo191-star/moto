.class public final Landroid/telephony/satellite/wrapper/PointingInfoWrapper;
.super Ljava/lang/Object;
.source "PointingInfoWrapper.java"


# instance fields
.field private final mSatelliteAzimuthDegrees:F

.field private final mSatelliteElevationDegrees:F


# direct methods
.method public constructor <init>(FF)V
    .registers 3
    .param p1, "satelliteAzimuthDegrees"    # F
    .param p2, "satelliteElevationDegrees"    # F

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;->mSatelliteAzimuthDegrees:F

    .line 31
    iput p2, p0, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;->mSatelliteElevationDegrees:F

    .line 32
    return-void
.end method


# virtual methods
.method public getSatelliteAzimuthDegrees()F
    .registers 2

    .line 35
    iget v0, p0, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;->mSatelliteAzimuthDegrees:F

    return v0
.end method

.method public getSatelliteElevationDegrees()F
    .registers 2

    .line 39
    iget v0, p0, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;->mSatelliteElevationDegrees:F

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "SatelliteAzimuthDegrees:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    iget v1, p0, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;->mSatelliteAzimuthDegrees:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 49
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    const-string v1, "SatelliteElevationDegrees:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    iget v1, p0, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;->mSatelliteElevationDegrees:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
