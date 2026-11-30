.class public final Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;
.super Ljava/lang/Object;
.source "SatelliteCapabilitiesWrapper.java"


# instance fields
.field private final mAntennaPositionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final mIsPointingRequired:Z

.field private final mMaxBytesPerOutgoingDatagram:I

.field private final mSupportedRadioTechnologies:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Set;ZILjava/util/Map;)V
    .registers 6
    .param p2, "isPointingRequired"    # Z
    .param p3, "maxBytesPerOutgoingDatagram"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;ZI",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 48
    .local p1, "supportedRadioTechnologies":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .local p4, "antennaPositionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    nop

    .line 50
    if-nez p1, :cond_c

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    goto :goto_d

    :cond_c
    move-object v0, p1

    :goto_d
    iput-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    .line 51
    iput-boolean p2, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mIsPointingRequired:Z

    .line 52
    iput p3, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mMaxBytesPerOutgoingDatagram:I

    .line 53
    iput-object p4, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mAntennaPositionMap:Ljava/util/Map;

    .line 54
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 125
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 126
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_38

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_38

    .line 127
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;

    .line 128
    .local v2, "that":Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;
    iget-object v3, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    iget-object v4, v2, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    iget-boolean v3, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mIsPointingRequired:Z

    iget-boolean v4, v2, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mIsPointingRequired:Z

    if-ne v3, v4, :cond_36

    iget v3, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mMaxBytesPerOutgoingDatagram:I

    iget v4, v2, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mMaxBytesPerOutgoingDatagram:I

    if-ne v3, v4, :cond_36

    iget-object v3, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mAntennaPositionMap:Ljava/util/Map;

    iget-object v4, v2, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mAntennaPositionMap:Ljava/util/Map;

    .line 131
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    goto :goto_37

    :cond_36
    move v0, v1

    .line 128
    :goto_37
    return v0

    .line 126
    .end local v2    # "that":Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;
    :cond_38
    :goto_38
    return v1
.end method

.method public getAntennaPositionMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mAntennaPositionMap:Ljava/util/Map;

    return-object v0
.end method

.method public getMaxBytesPerOutgoingDatagram()I
    .registers 2

    .line 81
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mMaxBytesPerOutgoingDatagram:I

    return v0
.end method

.method public getSupportedRadioTechnologies()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    .line 136
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    iget-boolean v1, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mIsPointingRequired:Z

    .line 138
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget v2, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mMaxBytesPerOutgoingDatagram:I

    .line 139
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mAntennaPositionMap:Ljava/util/Map;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 136
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isPointingRequired()Z
    .registers 2

    .line 72
    iget-boolean v0, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mIsPointingRequired:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 100
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "SupportedRadioTechnology:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    const-string v2, ","

    if-eqz v1, :cond_36

    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_36

    .line 102
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mSupportedRadioTechnologies:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 103
    .local v3, "technology":I
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 104
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .end local v3    # "technology":I
    goto :goto_1e

    :cond_35
    goto :goto_3b

    .line 107
    :cond_36
    const-string v1, "none,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    :goto_3b
    const-string v1, "isPointingRequired:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    iget-boolean v1, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mIsPointingRequired:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 112
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    const-string v1, "maxBytesPerOutgoingDatagram:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    iget v1, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mMaxBytesPerOutgoingDatagram:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 116
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const-string v1, "antennaPositionMap:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;->mAntennaPositionMap:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 120
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
