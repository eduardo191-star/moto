.class public abstract Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;
.super Ljava/lang/Object;
.source "SppResponseMessage.java"


# instance fields
.field private mAttributes:Ljava/util/Map;

.field private mError:I

.field private final mMessageType:I

.field private final mSessionID:Ljava/lang/String;

.field private mStatus:I

.field private final mVersion:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;I)V
    .registers 7

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 44
    iput v0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    .line 60
    const-string v1, "sppStatus"

    invoke-virtual {p1, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->hasAttribute(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ab

    .line 64
    iput p2, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mMessageType:I

    .line 66
    invoke-virtual {p1, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 65
    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->mapStatusStringToInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mStatus:I

    .line 67
    const-string v1, "sppVersion"

    invoke-virtual {p1, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->hasAttribute(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a4

    const-string v2, "sessionID"

    invoke-virtual {p1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->hasAttribute(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a4

    iget v3, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mStatus:I

    if-eq v3, v0, :cond_a4

    const/4 p2, 0x6

    .line 73
    const-string v0, "sppError"

    if-ne v3, p2, :cond_41

    .line 74
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->hasProperty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3a

    goto :goto_41

    .line 75
    :cond_3a
    const-string p0, "Missing sppError"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 79
    :cond_41
    :goto_41
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->hasProperty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_67

    .line 80
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 81
    const-string v0, "errorCode"

    invoke-virtual {p2, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->hasAttribute(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_60

    .line 85
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 84
    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->mapErrorStringToInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    goto :goto_67

    .line 82
    :cond_60
    const-string p0, "Missing errorCode"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 88
    :cond_67
    :goto_67
    invoke-virtual {p1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mSessionID:Ljava/lang/String;

    .line 89
    invoke-virtual {p1, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mVersion:Ljava/lang/String;

    .line 90
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeCount()I

    move-result p2

    if-lez p2, :cond_a3

    .line 91
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mAttributes:Ljava/util/Map;

    const/4 p2, 0x0

    .line 92
    :goto_81
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeCount()I

    move-result v0

    if-ge p2, v0, :cond_a3

    .line 93
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 94
    invoke-virtual {p1, p2, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeInfo(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    .line 95
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mAttributes:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p2, p2, 0x1

    goto :goto_81

    :cond_a3
    return-void

    .line 69
    :cond_a4
    const-string p0, "Incomplete request: "

    invoke-static {p0, p2}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0

    .line 61
    :cond_ab
    const-string p0, "Missing status"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 134
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 135
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;

    .line 136
    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mMessageType:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mMessageType:I

    if-ne v1, v3, :cond_42

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mStatus:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mStatus:I

    if-ne v1, v3, :cond_42

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    if-ne v1, v3, :cond_42

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mVersion:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mVersion:Ljava/lang/String;

    .line 139
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_42

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mSessionID:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mSessionID:Ljava/lang/String;

    .line 140
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_42

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mAttributes:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mAttributes:Ljava/util/Map;

    if-nez p0, :cond_3b

    if-nez p1, :cond_42

    goto :goto_41

    .line 141
    :cond_3b
    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_42

    :goto_41
    return v0

    :cond_42
    return v2
.end method

.method public getError()I
    .registers 1

    .line 119
    iget p0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    return p0
.end method

.method public getMessageType()I
    .registers 1

    .line 103
    iget p0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mMessageType:I

    return p0
.end method

.method public getSessionID()Ljava/lang/String;
    .registers 1

    .line 111
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mSessionID:Ljava/lang/String;

    return-object p0
.end method

.method public getStatus()I
    .registers 1

    .line 115
    iget p0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mStatus:I

    return p0
.end method

.method public hashCode()I
    .registers 8

    .line 128
    iget v0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mMessageType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mVersion:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mSessionID:Ljava/lang/String;

    iget v0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mStatus:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mAttributes:Ljava/util/Map;

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mMessageType:I

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 148
    const-string v1, ", version "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    const-string v1, ", status "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 150
    const-string v1, ", session-id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mSessionID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_34

    .line 152
    const-string v1, ", error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->mError:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 154
    :cond_34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
