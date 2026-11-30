.class public abstract Lcom/android/server/wifi/hotspot2/soap/SoapParser;
.super Ljava/lang/Object;
.source "SoapParser.java"


# direct methods
.method public static getResponse(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;
    .registers 3

    .line 36
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v1, "sppExchangeComplete"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "sppPostDevDataResponse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    const/4 p0, 0x0

    return-object p0

    .line 38
    :cond_19
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;

    move-result-object p0

    return-object p0

    .line 41
    :cond_1e
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/soap/ExchangeCompleteMessage;->createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/server/wifi/hotspot2/soap/ExchangeCompleteMessage;

    move-result-object p0

    return-object p0
.end method
