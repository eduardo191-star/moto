.class public Lcom/android/server/wifi/hotspot2/soap/ExchangeCompleteMessage;
.super Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;
.source "ExchangeCompleteMessage.java"


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)V
    .registers 3

    const/4 v0, 0x1

    .line 32
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;-><init>(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;I)V

    return-void
.end method

.method public static createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/server/wifi/hotspot2/soap/ExchangeCompleteMessage;
    .registers 3

    .line 45
    :try_start_0
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/ExchangeCompleteMessage;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/soap/ExchangeCompleteMessage;-><init>(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    move-exception p0

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fails to create an Instance: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PasspointExchangeCompleteMessage"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
