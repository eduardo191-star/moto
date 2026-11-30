.class public Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;
.super Ljava/lang/Object;
.source "WifiApIfaceHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiApIface;


# instance fields
.field private mIfaceName:Ljava/lang/String;

.field private mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;


# direct methods
.method public static synthetic $r8$lambda$CEpO_uylqMkgtWG-HItidiHsBNE(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$getNameInternal$6(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GZIVLX1ce2tQa3GR5MD6eauRNbU(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$getName$0()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JeomGPwOW0t_bmZg26z8rM99nIc(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$setMacAddress$5(Landroid/net/MacAddress;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Te_imM1gty9wXRXAGouzXWr4tSc(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;[B)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$setCountryCode$3([B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YHu8p2gRb0S2A0xWz4zsi3YtTwI(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$getBridgedInstances$1()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YsaP2s9WOtzxKdF_KrKjc9FzsRA(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;[B)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$getFactoryMacAddressInternal$8(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$mPpuI1tvSzPMGPMd0XlOhvxckws(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$getBridgedInstancesInternal$7(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$o9T0gAehVuAjaYIeyzJ8U6gFgZo(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$resetToFactoryMacAddress$4()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ziqUR4cd0Q_CUBl31x6fpZbU7ns(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)Landroid/net/MacAddress;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->lambda$getFactoryMacAddress$2()Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    return-void
.end method

.method private getBridgedInstancesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 128
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 130
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getWifiApIfaceV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;

    move-result-object v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 132
    :cond_d
    new-instance v2, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;->getBridgedInstances(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface$getBridgedInstancesCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 138
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 140
    :goto_1a
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getFactoryMacAddressInternal(Ljava/lang/String;)Landroid/net/MacAddress;
    .registers 5

    .line 144
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 146
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getWifiApIfaceV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;

    move-result-object v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 148
    :cond_d
    new-instance v2, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;->getFactoryMacAddress(Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface$getFactoryMacAddressCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 154
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 156
    :goto_1a
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Landroid/net/MacAddress;

    return-object p0
.end method

.method private getNameInternal(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 112
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 113
    :cond_5
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 115
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;->getName(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface$getNameCallback;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_19

    :catch_15
    move-exception v1

    .line 122
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 124
    :goto_19
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiApIfaceHidlImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 215
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    return-void
.end method

.method private isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z
    .registers 3

    .line 208
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 209
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with status: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiApIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$getBridgedInstances$1()Ljava/util/List;
    .registers 2

    .line 59
    const-string v0, "getBridgedInstances"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getBridgedInstancesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getBridgedInstancesInternal$7(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 133
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 134
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$getFactoryMacAddress$2()Landroid/net/MacAddress;
    .registers 2

    .line 68
    const-string v0, "getFactoryMacAddress"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getFactoryMacAddressInternal(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getFactoryMacAddressInternal$8(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;[B)V
    .registers 5

    .line 149
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 150
    invoke-static {p4}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$getName$0()Ljava/lang/String;
    .registers 2

    .line 50
    const-string v0, "getName"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getNameInternal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getNameInternal$6(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 5

    .line 116
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 117
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 118
    iput-object p4, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    :cond_a
    return-void
.end method

.method private synthetic lambda$resetToFactoryMacAddress$4()Ljava/lang/Boolean;
    .registers 2

    .line 88
    const-string v0, "resetToFactoryMacAddress"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->resetToFactoryMacAddressInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setCountryCode$3([B)Ljava/lang/Boolean;
    .registers 3

    .line 77
    const-string v0, "setCountryCode"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->setCountryCodeInternal(Ljava/lang/String;[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMacAddress$5(Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 3

    .line 105
    const-string v0, "setMacAddress"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->setMacAddressInternal(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private resetToFactoryMacAddressInternal(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 171
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getWifiApIfaceV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;

    move-result-object v1

    if-nez v1, :cond_18

    .line 173
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getFactoryMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    if-eqz v1, :cond_17

    .line 174
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->setMacAddress(Landroid/net/MacAddress;)Z

    move-result p0

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    return p0

    :catch_15
    move-exception v1

    goto :goto_21

    :cond_17
    return v0

    .line 176
    :cond_18
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;->resetToFactoryMacAddress()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v1

    .line 177
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_20} :catch_15

    return p0

    .line 179
    :goto_21
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private setCountryCodeInternal(Ljava/lang/String;[B)Z
    .registers 4

    .line 161
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;->setCountryCode([B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 162
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 164
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private setMacAddressInternal(Ljava/lang/String;Landroid/net/MacAddress;)Z
    .registers 5

    const/4 v0, 0x0

    .line 186
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getWifiApIfaceV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 188
    :cond_8
    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    invoke-interface {v1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;->setMacAddress([B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 189
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_14} :catch_15

    return p0

    :catch_15
    move-exception p2

    .line 191
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 219
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    if-nez p0, :cond_1d

    .line 220
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiApIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiApIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 223
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getBridgedInstances()Ljava/util/List;
    .registers 4

    .line 58
    new-instance v0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)V

    const-string v1, "getBridgedInstances"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getFactoryMacAddress()Landroid/net/MacAddress;
    .registers 4

    .line 67
    new-instance v0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)V

    const-string v1, "getFactoryMacAddress"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/MacAddress;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 49
    new-instance v0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)V

    const-string v1, "getName"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method protected getWifiApIfaceV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;
    .registers 1

    .line 200
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiApIfaceV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;
    .registers 1

    .line 204
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;

    move-result-object p0

    return-object p0
.end method

.method public isSetMacAddressSupported()Z
    .registers 3

    .line 95
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->mWifiApIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 96
    :cond_6
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->getWifiApIfaceV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiApIface;

    move-result-object p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    return v1
.end method

.method public resetToFactoryMacAddress()Z
    .registers 4

    .line 87
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)V

    const-string v2, "resetToFactoryMacAddress"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setCountryCode([B)Z
    .registers 4

    .line 76
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;[B)V

    const-string p1, "setCountryCode"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setMacAddress(Landroid/net/MacAddress;)Z
    .registers 4

    .line 104
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;Landroid/net/MacAddress;)V

    const-string p1, "setMacAddress"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
