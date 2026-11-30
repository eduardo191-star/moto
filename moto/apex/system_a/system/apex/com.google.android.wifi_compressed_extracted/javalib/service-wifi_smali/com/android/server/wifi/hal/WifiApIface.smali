.class public Lcom/android/server/wifi/hal/WifiApIface;
.super Ljava/lang/Object;
.source "WifiApIface.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiHal$WifiInterface;


# instance fields
.field private final mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;


# direct methods
.method public static synthetic $r8$lambda$1lhRzV4JsjQzZ1fucz4MKsbDFvo(Lcom/android/server/wifi/hal/WifiApIface;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIface;->lambda$getBridgedInstances$1()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5xQNxYhaWXpBncIEnswGlLo2bno(Lcom/android/server/wifi/hal/WifiApIface;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIface;->lambda$isSetMacAddressSupported$5()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6BGWFIyQzvcwviihfV-TyeOEGVA(Lcom/android/server/wifi/hal/WifiApIface;[B)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiApIface;->lambda$setCountryCode$3([B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hUV0zJokaVblJJ0RglPbbknNZjM(Lcom/android/server/wifi/hal/WifiApIface;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIface;->lambda$resetToFactoryMacAddress$4()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$u-TxaT7B17MQCZQxPUwf8b-UxjY(Lcom/android/server/wifi/hal/WifiApIface;Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiApIface;->lambda$setMacAddress$6(Landroid/net/MacAddress;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zVAO6EVQaUR1iHjxfgYkUf3tMKw(Lcom/android/server/wifi/hal/WifiApIface;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIface;->lambda$getName$0()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiApIface;->createWifiApIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    .registers 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiApIface;->createWifiApIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    return-void
.end method

.method private synthetic lambda$getBridgedInstances$1()Ljava/util/List;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiApIface;->getBridgedInstances()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getName$0()Ljava/lang/String;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiApIface;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isSetMacAddressSupported$5()Ljava/lang/Boolean;
    .registers 1

    .line 121
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiApIface;->isSetMacAddressSupported()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$resetToFactoryMacAddress$4()Ljava/lang/Boolean;
    .registers 1

    .line 113
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiApIface;->resetToFactoryMacAddress()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setCountryCode$3([B)Ljava/lang/Boolean;
    .registers 2

    .line 100
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiApIface;->setCountryCode([B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMacAddress$6(Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 2

    .line 133
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiApIface;->setMacAddress(Landroid/net/MacAddress;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 56
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface;->mWifiApIface:Lcom/android/server/wifi/hal/IWifiApIface;

    if-nez p0, :cond_1d

    .line 57
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiApIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiApIface"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 60
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected createWifiApIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;
    .registers 2

    .line 52
    new-instance p0, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceAidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)V

    return-object p0
.end method

.method protected createWifiApIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;
    .registers 2

    .line 47
    new-instance p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V

    return-object p0
.end method

.method public getBridgedInstances()Ljava/util/List;
    .registers 4

    .line 77
    new-instance v0, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiApIface;)V

    const-string v1, "getBridgedInstances"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiApIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 69
    new-instance v0, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiApIface;)V

    const-string v1, "getName"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiApIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public isSetMacAddressSupported()Z
    .registers 4

    .line 120
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiApIface;)V

    const-string v2, "isSetMacAddressSupported"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiApIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public resetToFactoryMacAddress()Z
    .registers 4

    .line 112
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiApIface;)V

    const-string v2, "resetToFactoryMacAddress"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiApIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setCountryCode(Ljava/lang/String;)Z
    .registers 9

    const/4 v0, 0x0

    .line 93
    const-string v1, "Invalid country code "

    const-string v2, "WifiApIface"

    if-eqz p1, :cond_40

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_f

    goto :goto_40

    .line 98
    :cond_f
    :try_start_f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object v3

    .line 99
    const-string v4, "setCountryCode"

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v6, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0, v3}, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiApIface;[B)V

    invoke-direct {p0, v4, v5, v6}, Lcom/android/server/wifi/hal/WifiApIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_26} :catch_27

    return p0

    :catch_27
    move-exception p0

    .line 102
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", error: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 94
    :cond_40
    :goto_40
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public setMacAddress(Landroid/net/MacAddress;)Z
    .registers 4

    if-nez p1, :cond_b

    .line 129
    const-string p0, "WifiApIface"

    const-string p1, "setMacAddress received a null MAC address"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 132
    :cond_b
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiApIface;Landroid/net/MacAddress;)V

    const-string p1, "setMacAddress"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiApIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
