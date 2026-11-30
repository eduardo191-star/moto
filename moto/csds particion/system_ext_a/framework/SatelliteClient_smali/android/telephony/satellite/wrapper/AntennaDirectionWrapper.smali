.class public final Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;
.super Ljava/lang/Object;
.source "AntennaDirectionWrapper.java"


# instance fields
.field private mX:F

.field private mY:F

.field private mZ:F


# direct methods
.method public constructor <init>(FFF)V
    .registers 4
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "z"    # F

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mX:F

    .line 46
    iput p2, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mY:F

    .line 47
    iput p3, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mZ:F

    .line 48
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 69
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 70
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_30

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_30

    .line 71
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    .line 72
    .local v2, "that":Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;
    iget v3, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mX:F

    iget v4, v2, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mX:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_2e

    iget v3, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mY:F

    iget v4, v2, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mY:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_2e

    iget v3, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mZ:F

    iget v4, v2, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mZ:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_2e

    goto :goto_2f

    :cond_2e
    move v0, v1

    :goto_2f
    return v0

    .line 70
    .end local v2    # "that":Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;
    :cond_30
    :goto_30
    return v1
.end method

.method public getX()F
    .registers 2

    .line 81
    iget v0, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mX:F

    return v0
.end method

.method public getY()F
    .registers 2

    .line 85
    iget v0, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mY:F

    return v0
.end method

.method public getZ()F
    .registers 2

    .line 89
    iget v0, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mZ:F

    return v0
.end method

.method public hashCode()I
    .registers 4

    .line 77
    iget v0, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mX:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v1, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mY:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mZ:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "X:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    iget v1, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 56
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    const-string v2, "Y:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    iget v2, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mY:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    const-string v1, "Z:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    iget v1, p0, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;->mZ:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
