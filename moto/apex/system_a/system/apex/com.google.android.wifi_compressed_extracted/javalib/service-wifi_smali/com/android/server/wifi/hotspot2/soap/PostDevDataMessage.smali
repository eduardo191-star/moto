.class public abstract Lcom/android/server/wifi/hotspot2/soap/PostDevDataMessage;
.super Ljava/lang/Object;
.source "PostDevDataMessage.java"


# direct methods
.method private static addMoContainer(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 90
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    const-string v1, "http://www.wi-fi.org/specifications/hotspot2dot0/v1.0/spp"

    const-string v2, "moContainer"

    invoke-direct {v0, v1, v2, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 92
    const-string p2, "moURN"

    invoke-virtual {v0, v1, p2, p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 93
    invoke-virtual {p0, v1, v2, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    return-void
.end method

.method public static serializeToSoapEnvelope(Landroid/content/Context;Lcom/android/server/wifi/hotspot2/SystemInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;
    .registers 10

    .line 54
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;

    const/16 v1, 0x78

    invoke-direct {v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;-><init>(I)V

    const/4 v1, 0x1

    .line 55
    iput-boolean v1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    const/4 v1, 0x0

    .line 56
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->setAddAdornments(Z)V

    .line 58
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const-string v2, "sppPostDevData"

    const-string v3, "http://www.wi-fi.org/specifications/hotspot2dot0/v1.0/spp"

    invoke-direct {v1, v3, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v2, "sppVersion"

    const-string v4, "1.0"

    invoke-virtual {v1, v3, v2, v4}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 62
    const-string v2, "requestReason"

    invoke-virtual {v1, v2, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 64
    const-string p3, "redirectURI"

    invoke-virtual {v1, p3, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p4, :cond_2f

    .line 67
    const-string p3, "sessionID"

    invoke-virtual {v1, v3, p3, p4}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 71
    :cond_2f
    const-string p3, "supportedSPPVersions"

    invoke-virtual {v1, v3, p3, v4}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 73
    const-string p3, " "

    sget-object p4, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->SUPPORTED_MO_LIST:Ljava/util/List;

    .line 74
    invoke-static {p3, p4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p3

    .line 73
    const-string p4, "supportedMOList"

    invoke-virtual {v1, v3, p4, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 75
    const-string p3, "urn:oma:mo:oma-dm-devinfo:1.0"

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/omadm/DevInfoMo;->serializeToXml(Lcom/android/server/wifi/hotspot2/SystemInfo;)Ljava/lang/String;

    move-result-object p4

    invoke-static {v1, p3, p4}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataMessage;->addMoContainer(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    const-string p3, "urn:oma:mo:oma-dm-devdetail:1.0"

    .line 77
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->serializeToXml(Landroid/content/Context;Lcom/android/server/wifi/hotspot2/SystemInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 76
    invoke-static {v1, p3, p0}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataMessage;->addMoContainer(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->setOutputSoapObject(Ljava/lang/Object;)V

    return-object v0
.end method
