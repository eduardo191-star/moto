.class public final Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;
.super Ljava/lang/Object;
.source "AntennaPositionWrapper.java"


# instance fields
.field mAntennaDirection:Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

.field mSuggestedHoldPosition:I


# direct methods
.method public constructor <init>(Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;I)V
    .registers 3
    .param p1, "antennaDirection"    # Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;
    .param p2, "suggestedHoldPosition"    # I

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mAntennaDirection:Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    .line 36
    iput p2, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mSuggestedHoldPosition:I

    .line 37
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 41
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 42
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_28

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_28

    .line 43
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;

    .line 44
    .local v2, "that":Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;
    iget-object v3, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mAntennaDirection:Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    iget-object v4, v2, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mAntennaDirection:Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    iget v3, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mSuggestedHoldPosition:I

    iget v4, v2, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mSuggestedHoldPosition:I

    if-ne v3, v4, :cond_26

    goto :goto_27

    :cond_26
    move v0, v1

    :goto_27
    return v0

    .line 42
    .end local v2    # "that":Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;
    :cond_28
    :goto_28
    return v1
.end method

.method public getAntennaDirection()Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;
    .registers 2

    .line 68
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mAntennaDirection:Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    return-object v0
.end method

.method public getSuggestedHoldPosition()I
    .registers 2

    .line 73
    iget v0, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mSuggestedHoldPosition:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    .line 50
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mAntennaDirection:Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    iget v1, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mSuggestedHoldPosition:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 57
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "antennaDirection:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mAntennaDirection:Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 59
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    const-string v1, "suggestedHoldPosition:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    iget v1, p0, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;->mSuggestedHoldPosition:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
