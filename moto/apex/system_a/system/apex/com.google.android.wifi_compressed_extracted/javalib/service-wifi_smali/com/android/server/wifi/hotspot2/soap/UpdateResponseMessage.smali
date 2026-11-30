.class public abstract Lcom/android/server/wifi/hotspot2/soap/UpdateResponseMessage;
.super Ljava/lang/Object;
.source "UpdateResponseMessage.java"


# direct methods
.method public static serializeToSoapEnvelope(Ljava/lang/String;Z)Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;
    .registers 8

    .line 42
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;

    const/16 v1, 0x78

    invoke-direct {v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;-><init>(I)V

    const/4 v1, 0x1

    .line 43
    iput-boolean v1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    const/4 v1, 0x0

    .line 44
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->setAddAdornments(Z)V

    .line 46
    new-instance v2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const-string v3, "sppUpdateResponse"

    const-string v4, "http://www.wi-fi.org/specifications/hotspot2dot0/v1.0/spp"

    invoke-direct {v2, v4, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    const-string v3, "sppVersion"

    const-string v5, "1.0"

    invoke-virtual {v2, v4, v3, v5}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 50
    const-string v3, "sessionID"

    invoke-virtual {v2, v4, v3, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 51
    const-string p0, "sppStatus"

    if-eqz p1, :cond_45

    const/4 p1, 0x6

    .line 53
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->mapStatusIntToString(I)Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-virtual {v2, v4, p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 54
    new-instance p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const-string p1, "sppError"

    invoke-direct {p0, v4, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xa

    .line 57
    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->mapErrorIntToString(I)Ljava/lang/String;

    move-result-object v1

    .line 56
    const-string v3, "errorCode"

    invoke-virtual {p0, v3, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 59
    invoke-virtual {v2, v4, p1, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    goto :goto_4c

    .line 62
    :cond_45
    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->mapStatusIntToString(I)Ljava/lang/String;

    move-result-object p1

    .line 61
    invoke-virtual {v2, v4, p0, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 65
    :goto_4c
    invoke-virtual {v0, v2}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->setOutputSoapObject(Ljava/lang/Object;)V

    return-object v0
.end method
