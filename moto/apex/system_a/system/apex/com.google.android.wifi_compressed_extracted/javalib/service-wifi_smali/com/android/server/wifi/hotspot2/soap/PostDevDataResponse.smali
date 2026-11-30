.class public Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;
.super Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;
.source "PostDevDataResponse.java"


# instance fields
.field private final mSppCommand:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)V
    .registers 5

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;-><init>(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;I)V

    .line 40
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getStatus()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_f

    const/4 p1, 0x0

    .line 41
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->mSppCommand:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    return-void

    .line 45
    :cond_f
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    .line 46
    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyInfo(ILcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 48
    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->mSppCommand:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    return-void
.end method

.method public static createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;
    .registers 5

    .line 58
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "PasspointPostDevDataResponse"

    if-eq v0, v1, :cond_20

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "max command count exceeds: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyCount()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 65
    :cond_20
    :try_start_20
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;-><init>(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)V
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_25} :catch_26

    return-object v0

    :catch_26
    move-exception p0

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fails to create an Instance: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 91
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 92
    :cond_a
    invoke-super {p0, p1}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    .line 93
    :cond_11
    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;

    .line 94
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->mSppCommand:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->mSppCommand:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 85
    invoke-super {p0}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->mSppCommand:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", commands "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->mSppCommand:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
