.class public Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;
.super Ljava/lang/Object;
.source "WifiNanIfaceHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiNanIface;


# instance fields
.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

.field private mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

.field private mIfaceName:Ljava/lang/String;

.field private mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;


# direct methods
.method public static synthetic $r8$lambda$1VSPurIfrieyc35Oe-zOd2ICSCE(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SB)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$stopSubscribe$9(SB)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5meeUK5u853EgDB28W6M7s3pO3E(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBLandroid/net/wifi/aware/SubscribeConfig;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$subscribe$6(SBLandroid/net/wifi/aware/SubscribeConfig;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$C5smDf3PQF1Qyayr-h_yxE4hk60(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$respondToDataPathRequest$13(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CNANIh-TBFjjtghpkQBgOsIIhSA(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Ljava/lang/Boolean;
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p9}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$enableAndConfigure$3(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$E3tDg1NuPs2Abpl7vdZ8fFbZ3es(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SI)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$endDataPath$14(SI)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JAJAQop2GMBdFc2H8j--dstATbU(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;S)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$disable$4(S)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$KvF4WDimVogYRKJ-n1Q-D1ojvIs(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$getNameInternal$15(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MnGYVSywVaOdp7LVxPnkiw5bCrc(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$deleteAwareNetworkInterface$11(SLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QLn_ZkY3HYGeWwuy-ZtJXveGKyY(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$createAwareNetworkInterface$10(SLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fn4AH2EX3EJg-QcNh9bwlGyI3rw(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$getName$1()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gZtvsLB6ZEXIVAuohBYVnK3hArA(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBLandroid/net/wifi/aware/PublishConfig;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$publish$5(SBLandroid/net/wifi/aware/PublishConfig;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$m52MwM8ZehYfDY30QgmSunbn63c(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;S)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$getCapabilities$2(S)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qJTwLnAKTFmdhmdy_d-57kvC9ow(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBILandroid/net/MacAddress;[B)Ljava/lang/Boolean;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$sendMessage$7(SBILandroid/net/MacAddress;[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uumAx4vaOci7rGFknitXCLH46HA(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SB)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$stopPublish$8(SB)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vG0vfp80f30Vq3HkQIitGg8vLP0(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$initiateDataPath$12(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xkTMH_CQmR6-d0hZumgb4GwbeEU(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    .registers 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    .line 68
    new-instance p1, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

    return-void
.end method

.method private convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 4

    const/4 p0, 0x0

    if-nez p1, :cond_5

    .line 1124
    new-array p1, p0, [B

    :cond_5
    if-nez p2, :cond_e

    .line 1128
    new-instance p2, Ljava/util/ArrayList;

    array-length v0, p1

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_12

    .line 1130
    :cond_e
    array-length v0, p1

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 1132
    :goto_12
    array-length v0, p1

    if-ge p0, v0, :cond_21

    .line 1133
    aget-byte v0, p1, p0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_12

    :cond_21
    return-object p2
.end method

.method private copyArray([B[B)V
    .registers 4

    if-eqz p1, :cond_15

    if-eqz p2, :cond_15

    .line 1139
    array-length p0, p1

    array-length v0, p2

    if-eq p0, v0, :cond_9

    goto :goto_15

    :cond_9
    const/4 p0, 0x0

    .line 1144
    :goto_a
    array-length v0, p1

    if-ge p0, v0, :cond_14

    .line 1145
    aget-byte v0, p1, p0

    aput-byte v0, p2, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_a

    :cond_14
    return-void

    .line 1140
    :cond_15
    :goto_15
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "copyArray error: from="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", to="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1141
    invoke-static {p2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1140
    const-string p1, "WifiNanIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private createAwareNetworkInterfaceInternal(Ljava/lang/String;SLjava/lang/String;)Z
    .registers 5

    .line 836
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    .line 837
    invoke-interface {v0, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->createDataInterfaceRequest(SLjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 838
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 840
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private deleteAwareNetworkInterfaceInternal(Ljava/lang/String;SLjava/lang/String;)Z
    .registers 5

    .line 848
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    .line 849
    invoke-interface {v0, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->deleteDataInterfaceRequest(SLjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 850
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 852
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private disableInternal(Ljava/lang/String;S)Z
    .registers 4

    .line 620
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->disableRequest(S)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 621
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 623
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private endDataPathInternal(Ljava/lang/String;SI)Z
    .registers 5

    .line 1039
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v0, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->terminateDataPathRequest(SI)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1040
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 1042
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private getCapabilitiesInternal(Ljava/lang/String;S)Z
    .registers 4

    .line 335
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_5()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;

    move-result-object v0

    if-nez v0, :cond_f

    .line 339
    :try_start_6
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->getCapabilitiesRequest(S)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    goto :goto_13

    :catch_d
    move-exception p2

    goto :goto_18

    .line 341
    :cond_f
    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;->getCapabilitiesRequest_1_5(S)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 343
    :goto_13
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_17} :catch_d

    return p0

    .line 345
    :goto_18
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private getHalCipherSuiteType(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_e

    const/4 p0, 0x2

    if-eq p1, p0, :cond_e

    const/4 p0, 0x4

    if-eq p1, p0, :cond_e

    const/16 p0, 0x8

    if-eq p1, p0, :cond_e

    const/4 p0, 0x0

    :cond_e
    return p0
.end method

.method private getNameInternal(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 319
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 320
    :cond_5
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 322
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;->getName(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface$getNameCallback;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_19

    :catch_15
    move-exception v1

    .line 329
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 331
    :goto_19
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    .line 1172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiNanIfaceHidlImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 1173
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    return-void
.end method

.method private initiateDataPathInternal(Ljava/lang/String;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Z
    .registers 22

    move-object/from16 v2, p7

    move-object/from16 v3, p9

    .line 861
    const-string v4, "WifiNanIfaceHidlImpl"

    const/4 v5, 0x0

    if-nez p10, :cond_f

    .line 862
    const-string p0, "Null capabilities were received"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    .line 866
    :cond_f
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_6()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;

    move-result-object v6

    .line 868
    const-string v7, "Wi-Fi Aware Data Path"

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-nez v6, :cond_b6

    .line 869
    new-instance v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;

    invoke-direct {v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;-><init>()V

    .line 870
    iput p3, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->peerId:I

    .line 871
    invoke-virtual/range {p6 .. p6}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v0

    iput-object v0, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    .line 872
    invoke-static {p4}, Lcom/android/server/wifi/hal/WifiNanIface$NanDataPathChannelCfg;->toHidl(I)I

    move-result v0

    iput v0, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->channelRequestType:I

    .line 873
    iput p5, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->channel:I

    .line 874
    iput-object v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    .line 875
    iget-object v0, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v5, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    if-eqz p11, :cond_7f

    .line 878
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result v1

    .line 877
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getHalCipherSuiteType(I)I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->cipherType:I

    .line 879
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v0

    if-eqz v0, :cond_5c

    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_5c

    .line 881
    iget-object v0, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v9, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 882
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v0

    iget-object v1, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->pmk:[B

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 884
    :cond_5c
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7f

    .line 885
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7f

    .line 886
    iget-object v0, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v8, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 887
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iget-object v1, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 892
    :cond_7f
    iget-object v0, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    if-eqz v0, :cond_92

    if-eqz p8, :cond_92

    .line 893
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 894
    invoke-virtual {v7, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iget-object v1, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    .line 893
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 896
    :cond_92
    iget-object v0, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    invoke-direct {p0, v3, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 899
    :try_start_97
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v0, p2, v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->initiateDataPathRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 900
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a1
    .catch Landroid/os/RemoteException; {:try_start_97 .. :try_end_a1} :catch_a2

    return p0

    :catch_a2
    move-exception v0

    move-object p0, v0

    .line 902
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "initiateDataPath: exception: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    .line 906
    :cond_b6
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;-><init>()V

    .line 908
    iput p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerId:I

    .line 909
    invoke-virtual/range {p6 .. p6}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v0

    iput-object v0, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    .line 910
    invoke-static {p4}, Lcom/android/server/wifi/hal/WifiNanIface$NanDataPathChannelCfg;->toHidl(I)I

    move-result v0

    iput v0, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channelRequestType:I

    .line 911
    iput p5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channel:I

    .line 912
    iput-object v2, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    .line 913
    iget-object v0, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v5, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    if-eqz p11, :cond_134

    .line 916
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result v1

    .line 915
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getHalCipherSuiteType(I)I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    .line 917
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v0

    if-eqz v0, :cond_f9

    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_f9

    .line 918
    iget-object v0, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v9, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 919
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v0

    iget-object v1, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 921
    :cond_f9
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11c

    .line 922
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_11c

    .line 923
    iget-object v0, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v8, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 924
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iget-object v1, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 927
    :cond_11c
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object v0

    if-eqz v0, :cond_134

    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_134

    .line 928
    invoke-virtual/range {p11 .. p11}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object v0

    iget-object v1, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 932
    :cond_134
    iget-object v0, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    if-eqz v0, :cond_147

    if-eqz p8, :cond_147

    .line 933
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 934
    invoke-virtual {v7, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iget-object v1, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    .line 933
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 936
    :cond_147
    iget-object v0, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    invoke-direct {p0, v3, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 939
    :try_start_14c
    invoke-interface {v6, p2, v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;->initiateDataPathRequest_1_6(SLcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 940
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_154
    .catch Landroid/os/RemoteException; {:try_start_14c .. :try_end_154} :catch_155

    return p0

    :catch_155
    move-exception v0

    move-object p2, v0

    .line 942
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v5
.end method

.method private isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z
    .registers 3

    .line 1166
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 1167
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with status: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNanIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$createAwareNetworkInterface$10(SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 191
    const-string v0, "createAwareNetworkInterface"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->createAwareNetworkInterfaceInternal(Ljava/lang/String;SLjava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$deleteAwareNetworkInterface$11(SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 200
    const-string v0, "deleteAwareNetworkInterface"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->deleteAwareNetworkInterfaceInternal(Ljava/lang/String;SLjava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$disable$4(S)Ljava/lang/Boolean;
    .registers 3

    .line 133
    const-string v0, "disable"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->disableInternal(Ljava/lang/String;S)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableAndConfigure$3(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Ljava/lang/Boolean;
    .registers 21

    .line 121
    const-string v1, "enableAndConfigure"

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->enableAndConfigureInternal(Ljava/lang/String;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$endDataPath$14(SI)Ljava/lang/Boolean;
    .registers 4

    .line 239
    const-string v0, "endDataPath"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->endDataPathInternal(Ljava/lang/String;SI)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilities$2(S)Ljava/lang/Boolean;
    .registers 3

    .line 108
    const-string v0, "getCapabilities"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getCapabilitiesInternal(Ljava/lang/String;S)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getName$1()Ljava/lang/String;
    .registers 2

    .line 99
    const-string v0, "getName"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getNameInternal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getNameInternal$15(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 5

    .line 323
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 324
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 325
    iput-object p4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    :cond_a
    return-void
.end method

.method private synthetic lambda$initiateDataPath$12(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;
    .registers 23

    .line 214
    const-string v1, "initiateDataPath"

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->initiateDataPathInternal(Ljava/lang/String;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$publish$5(SBLandroid/net/wifi/aware/PublishConfig;)Ljava/lang/Boolean;
    .registers 5

    .line 143
    const-string v0, "publish"

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->publishInternal(Ljava/lang/String;SBLandroid/net/wifi/aware/PublishConfig;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Ljava/lang/Boolean;
    .registers 3

    .line 90
    const-string v0, "registerFrameworkCallback"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->registerFrameworkCallbackInternal(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$respondToDataPathRequest$13(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;
    .registers 19

    .line 229
    const-string v1, "respondToDataPathRequest"

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->respondToDataPathRequestInternal(Ljava/lang/String;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$sendMessage$7(SBILandroid/net/MacAddress;[B)Ljava/lang/Boolean;
    .registers 13

    .line 163
    const-string v1, "sendMessage"

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->sendMessageInternal(Ljava/lang/String;SBILandroid/net/MacAddress;[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopPublish$8(SB)Ljava/lang/Boolean;
    .registers 4

    .line 173
    const-string v0, "stopPublish"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->stopPublishInternal(Ljava/lang/String;SB)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopSubscribe$9(SB)Ljava/lang/Boolean;
    .registers 4

    .line 182
    const-string v0, "stopSubscribe"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->stopSubscribeInternal(Ljava/lang/String;SB)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$subscribe$6(SBLandroid/net/wifi/aware/SubscribeConfig;)Ljava/lang/Boolean;
    .registers 5

    .line 153
    const-string v0, "subscribe"

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->subscribeInternal(Ljava/lang/String;SBLandroid/net/wifi/aware/SubscribeConfig;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private publishInternal(Ljava/lang/String;SBLandroid/net/wifi/aware/PublishConfig;)Z
    .registers 12

    .line 630
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_6()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_cf

    .line 632
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;-><init>()V

    .line 633
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput-byte p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->sessionId:B

    .line 634
    iget p3, p4, Landroid/net/wifi/aware/PublishConfig;->mTtlSec:I

    int-to-short p3, p3

    iput-short p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->ttlSec:S

    .line 635
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput-short v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    .line 636
    iput-byte v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 637
    iget-object p3, p4, Landroid/net/wifi/aware/PublishConfig;->mServiceName:[B

    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    invoke-direct {p0, p3, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 639
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput v1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 640
    iget-object p3, p4, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-direct {p0, p3, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 642
    iget-object p3, p4, Landroid/net/wifi/aware/PublishConfig;->mMatchFilter:[B

    .line 643
    iget v4, p4, Landroid/net/wifi/aware/PublishConfig;->mPublishType:I

    .line 644
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    if-nez v4, :cond_3e

    iget-object v4, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    goto :goto_40

    :cond_3e
    iget-object v4, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    .line 642
    :goto_40
    invoke-direct {p0, p3, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 645
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput-boolean v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 646
    iget-boolean v4, p4, Landroid/net/wifi/aware/PublishConfig;->mEnableTerminateNotification:Z

    xor-int/2addr v4, v2

    iput-boolean v4, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 648
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput-boolean v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 649
    iput-boolean v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 651
    iput-boolean v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->autoAcceptDataPathRequests:Z

    .line 653
    iget-boolean v4, p4, Landroid/net/wifi/aware/PublishConfig;->mEnableRanging:Z

    iput-boolean v4, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 655
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 656
    invoke-virtual {p4}, Landroid/net/wifi/aware/PublishConfig;->getSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object p3

    if-eqz p3, :cond_b9

    .line 658
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    .line 659
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result v5

    .line 658
    invoke-direct {p0, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getHalCipherSuiteType(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->cipherType:I

    .line 660
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v4

    if-eqz v4, :cond_92

    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v4

    array-length v4, v4

    if-eqz v4, :cond_92

    .line 661
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v2, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 662
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v2

    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget-object v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->pmk:[B

    invoke-direct {p0, v2, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 664
    :cond_92
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b9

    .line 665
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_b9

    .line 666
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v1, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 668
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-direct {p0, p3, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 673
    :cond_b9
    iget p3, p4, Landroid/net/wifi/aware/PublishConfig;->mPublishType:I

    iput p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->publishType:I

    .line 674
    iput v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;->txType:I

    .line 677
    :try_start_bf
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {p3, p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->startPublishRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 678
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_c9
    .catch Landroid/os/RemoteException; {:try_start_bf .. :try_end_c9} :catch_ca

    return p0

    :catch_ca
    move-exception p2

    .line 680
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v3

    .line 684
    :cond_cf
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;-><init>()V

    .line 686
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iput-byte p3, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->sessionId:B

    .line 687
    iget p3, p4, Landroid/net/wifi/aware/PublishConfig;->mTtlSec:I

    int-to-short p3, p3

    iput-short p3, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->ttlSec:S

    .line 688
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iput-short v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    .line 689
    iput-byte v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 690
    iget-object p3, p4, Landroid/net/wifi/aware/PublishConfig;->mServiceName:[B

    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    invoke-direct {p0, p3, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 692
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iput v1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 693
    iget-object p3, p4, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-direct {p0, p3, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 695
    iget-object p3, p4, Landroid/net/wifi/aware/PublishConfig;->mMatchFilter:[B

    .line 696
    iget v5, p4, Landroid/net/wifi/aware/PublishConfig;->mPublishType:I

    .line 697
    iget-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    if-nez v5, :cond_104

    iget-object v5, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    goto :goto_106

    :cond_104
    iget-object v5, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    .line 695
    :goto_106
    invoke-direct {p0, p3, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 698
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iput-boolean v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 699
    iget-boolean v5, p4, Landroid/net/wifi/aware/PublishConfig;->mEnableTerminateNotification:Z

    xor-int/2addr v5, v2

    iput-boolean v5, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 701
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iput-boolean v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 702
    iput-boolean v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 704
    iput-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->autoAcceptDataPathRequests:Z

    .line 706
    iget-boolean v5, p4, Landroid/net/wifi/aware/PublishConfig;->mEnableRanging:Z

    iput-boolean v5, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 708
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 709
    invoke-virtual {p4}, Landroid/net/wifi/aware/PublishConfig;->getSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object p3

    if-eqz p3, :cond_199

    .line 711
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    .line 712
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result v6

    .line 711
    invoke-direct {p0, v6}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getHalCipherSuiteType(I)I

    move-result v6

    iput v6, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    .line 713
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v5

    if-eqz v5, :cond_158

    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v5

    array-length v5, v5

    if-eqz v5, :cond_158

    .line 714
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v2, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 715
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v2

    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    invoke-direct {p0, v2, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 717
    :cond_158
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_17f

    .line 718
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_17f

    .line 719
    iget-object v2, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v1, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 721
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    iget-object v2, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 724
    :cond_17f
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object v1

    if-eqz v1, :cond_199

    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object v1

    array-length v1, v1

    if-eqz v1, :cond_199

    .line 725
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object p3

    iget-object v1, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    invoke-direct {p0, p3, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 729
    :cond_199
    iget p3, p4, Landroid/net/wifi/aware/PublishConfig;->mPublishType:I

    iput p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->publishType:I

    .line 730
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->txType:I

    .line 733
    :try_start_19f
    invoke-interface {v0, p2, v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;->startPublishRequest_1_6(SLcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 734
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a7
    .catch Landroid/os/RemoteException; {:try_start_19f .. :try_end_1a7} :catch_1a8

    return p0

    :catch_1a8
    move-exception p2

    .line 736
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v3
.end method

.method private registerFrameworkCallbackInternal(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z
    .registers 7

    .line 287
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    const-string v1, "WifiNanIfaceHidlImpl"

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    .line 288
    const-string p0, "Framework callback is already registered"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_d
    if-nez p2, :cond_15

    .line 291
    const-string p0, "Cannot register a null framework callback"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 297
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_2()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;

    move-result-object v0

    .line 298
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_5()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;

    move-result-object v1

    .line 299
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_6()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;

    move-result-object v3

    if-eqz v3, :cond_2c

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

    invoke-interface {v3, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;->registerEventCallback_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIfaceEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto :goto_46

    :catch_2a
    move-exception p2

    goto :goto_51

    :cond_2c
    if-eqz v1, :cond_35

    .line 303
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

    invoke-interface {v1, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;->registerEventCallback_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIfaceEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto :goto_46

    :cond_35
    if-eqz v0, :cond_3e

    .line 305
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;->registerEventCallback_1_2(Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIfaceEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto :goto_46

    .line 307
    :cond_3e
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIfaceEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    .line 309
    :goto_46
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4d

    return v2

    .line 310
    :cond_4d
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_4f} :catch_2a

    const/4 p0, 0x1

    return p0

    .line 313
    :goto_51
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method private respondToDataPathRequestInternal(Ljava/lang/String;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Z
    .registers 15

    const/4 v0, 0x0

    if-nez p8, :cond_b

    .line 952
    const-string p0, "WifiNanIfaceHidlImpl"

    const-string p1, "Null capabilities were received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 956
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_6()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;

    move-result-object p8

    .line 958
    const-string v1, "Wi-Fi Aware Data Path"

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez p8, :cond_97

    .line 959
    new-instance p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;

    invoke-direct {p8}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;-><init>()V

    .line 960
    iput-boolean p3, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->acceptRequest:Z

    .line 961
    iput p4, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->ndpInstanceId:I

    .line 962
    iput-object p5, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->ifaceName:Ljava/lang/String;

    .line 963
    iget-object p3, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    if-eqz p9, :cond_6f

    .line 966
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result p4

    .line 965
    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getHalCipherSuiteType(I)I

    move-result p4

    iput p4, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->cipherType:I

    .line 967
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p3

    if-eqz p3, :cond_4c

    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p3

    array-length p3, p3

    if-eqz p3, :cond_4c

    .line 969
    iget-object p3, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 970
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p3

    iget-object p4, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget-object p4, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->pmk:[B

    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 972
    :cond_4c
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_6f

    .line 973
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-eqz p3, :cond_6f

    .line 974
    iget-object p3, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 975
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    iget-object p4, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget-object p4, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 980
    :cond_6f
    iget-object p3, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iget p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    if-eqz p3, :cond_82

    if-eqz p7, :cond_82

    .line 981
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 982
    invoke-virtual {v1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    iget-object p4, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    .line 981
    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 984
    :cond_82
    iget-object p3, p8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;->appInfo:Ljava/util/ArrayList;

    invoke-direct {p0, p6, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 987
    :try_start_87
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {p3, p2, p8}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->respondToDataPathIndicationRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 989
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_91
    .catch Landroid/os/RemoteException; {:try_start_87 .. :try_end_91} :catch_92

    return p0

    :catch_92
    move-exception p2

    .line 991
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0

    .line 995
    :cond_97
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;-><init>()V

    .line 997
    iput-boolean p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->acceptRequest:Z

    .line 998
    iput p4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->ndpInstanceId:I

    .line 999
    iput-object p5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->ifaceName:Ljava/lang/String;

    .line 1000
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    if-eqz p9, :cond_109

    .line 1003
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result p4

    .line 1002
    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getHalCipherSuiteType(I)I

    move-result p4

    iput p4, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    .line 1004
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p3

    if-eqz p3, :cond_ce

    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p3

    array-length p3, p3

    if-eqz p3, :cond_ce

    .line 1006
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 1007
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p3

    iget-object p4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object p4, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 1009
    :cond_ce
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_f1

    .line 1010
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-eqz p3, :cond_f1

    .line 1011
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iput v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 1012
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    iget-object p4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object p4, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 1015
    :cond_f1
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object p3

    if-eqz p3, :cond_109

    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object p3

    array-length p3, p3

    if-eqz p3, :cond_109

    .line 1016
    invoke-virtual {p9}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object p3

    iget-object p4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object p4, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->copyArray([B[B)V

    .line 1020
    :cond_109
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    if-eqz p3, :cond_11c

    if-eqz p7, :cond_11c

    .line 1021
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1022
    invoke-virtual {v1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    iget-object p4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    .line 1021
    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 1024
    :cond_11c
    iget-object p3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;->appInfo:Ljava/util/ArrayList;

    invoke-direct {p0, p6, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 1028
    :try_start_121
    invoke-interface {p8, p2, v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;->respondToDataPathIndicationRequest_1_6(SLcom/android/wifi/x/android/hardware/wifi/V1_6/NanRespondToDataPathIndicationRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1029
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_129
    .catch Landroid/os/RemoteException; {:try_start_121 .. :try_end_129} :catch_12a

    return p0

    :catch_12a
    move-exception p2

    .line 1031
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private sendMessageInternal(Ljava/lang/String;SBILandroid/net/MacAddress;[B)Z
    .registers 8

    .line 795
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;-><init>()V

    .line 796
    iput-byte p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->discoverySessionId:B

    .line 797
    iput p4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->peerId:I

    .line 798
    invoke-virtual {p5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p3

    iput-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->addr:[B

    const/4 p3, 0x0

    .line 799
    iput-boolean p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->isHighPriority:Z

    const/4 p4, 0x1

    .line 800
    iput-boolean p4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    .line 801
    iget-object p4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-direct {p0, p6, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 802
    iput-boolean p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

    .line 805
    :try_start_1c
    iget-object p4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {p4, p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->transmitFollowupRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 806
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_26} :catch_27

    return p0

    :catch_27
    move-exception p2

    .line 808
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return p3
.end method

.method private stopPublishInternal(Ljava/lang/String;SB)Z
    .registers 5

    .line 815
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v0, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->stopPublishRequest(SB)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 816
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 818
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private stopSubscribeInternal(Ljava/lang/String;SB)Z
    .registers 5

    .line 825
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v0, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->stopSubscribeRequest(SB)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 826
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 828
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private subscribeInternal(Ljava/lang/String;SBLandroid/net/wifi/aware/SubscribeConfig;)Z
    .registers 10

    .line 744
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;-><init>()V

    .line 745
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput-byte p3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->sessionId:B

    .line 746
    iget p3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mTtlSec:I

    int-to-short p3, p3

    iput-short p3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->ttlSec:S

    .line 747
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    const/4 v1, 0x1

    iput-short v1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    const/4 v2, 0x0

    .line 748
    iput-byte v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 749
    iget-object p3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mServiceName:[B

    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v3, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    invoke-direct {p0, p3, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 751
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 752
    iget-object p3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mServiceSpecificInfo:[B

    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v3, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-direct {p0, p3, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 754
    iget-object p3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mMatchFilter:[B

    .line 755
    iget v3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mSubscribeType:I

    .line 756
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    if-ne v3, v1, :cond_37

    iget-object v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    goto :goto_39

    :cond_37
    iget-object v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    .line 754
    :goto_39
    invoke-direct {p0, p3, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->convertNativeByteArrayToArrayList([BLjava/util/ArrayList;)Ljava/util/ArrayList;

    .line 757
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput-boolean v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 758
    iget-boolean v3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mEnableTerminateNotification:Z

    xor-int/2addr v3, v1

    iput-boolean v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 760
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput-boolean v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 761
    iput-boolean v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 763
    iget-boolean v3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMmSet:Z

    if-nez v3, :cond_55

    iget-boolean v3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMmSet:Z

    if-eqz v3, :cond_54

    goto :goto_55

    :cond_54
    move v1, v2

    :cond_55
    :goto_55
    iput-boolean v1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 765
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iput v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 766
    iget-boolean p3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMmSet:Z

    const/16 v1, 0x7fff

    if-eqz p3, :cond_76

    .line 767
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget v3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMm:I

    div-int/lit8 v3, v3, 0xa

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-short v3, v3

    iput-short v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->distanceEgressCm:S

    .line 769
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->configRangingIndications:I

    or-int/lit8 v3, v3, 0x4

    iput v3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 772
    :cond_76
    iget-boolean p3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMmSet:Z

    if-eqz p3, :cond_8f

    .line 773
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget v3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMm:I

    div-int/lit8 v3, v3, 0xa

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-short v1, v1

    iput-short v1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->distanceIngressCm:S

    .line 775
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget v1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->configRangingIndications:I

    or-int/lit8 v1, v1, 0x2

    iput v1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 780
    :cond_8f
    iget-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;

    iput v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityConfig;->securityType:I

    .line 782
    iget p3, p4, Landroid/net/wifi/aware/SubscribeConfig;->mSubscribeType:I

    iput p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->subscribeType:I

    .line 785
    :try_start_99
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {p3, p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->startSubscribeRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 786
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a3
    .catch Landroid/os/RemoteException; {:try_start_99 .. :try_end_a3} :catch_a4

    return p0

    :catch_a4
    move-exception p2

    .line 788
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method private updateConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V
    .registers 6

    .line 1056
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget v1, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow5Ghz:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;I)V

    .line 1058
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    iget v0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow24Ghz:I

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;I)V

    .line 1061
    iget p0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryBeaconIntervalMs:I

    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    .line 1062
    iget p0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->numberOfSpatialStreamsInDiscovery:I

    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    .line 1064
    iget-boolean p0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->enableDiscoveryWindowEarlyTermination:Z

    iput-boolean p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    return-void
.end method

.method private updateConfigForPowerSettings14(Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V
    .registers 6

    .line 1074
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget v1, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow5Ghz:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;I)V

    .line 1076
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v1, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow24Ghz:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;I)V

    .line 1078
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    const/4 v0, 0x2

    aget-object p1, p1, v0

    iget v0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow6Ghz:I

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;I)V

    .line 1082
    iget p0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryBeaconIntervalMs:I

    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    .line 1083
    iget p0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->numberOfSpatialStreamsInDiscovery:I

    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    .line 1085
    iget-boolean p0, p3, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->enableDiscoveryWindowEarlyTermination:Z

    iput-boolean p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    return-void
.end method

.method private updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;I)V
    .registers 3

    const/4 p0, -0x1

    if-eq p2, p0, :cond_9

    const/4 p0, 0x1

    .line 1091
    iput-boolean p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    int-to-byte p0, p2

    .line 1092
    iput-byte p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    :cond_9
    return-void
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 1177
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    if-nez p0, :cond_1d

    .line 1178
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiNanIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNanIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 1181
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 5

    .line 190
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SLjava/lang/String;)V

    const-string p1, "createAwareNetworkInterface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public deleteAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 5

    .line 199
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SLjava/lang/String;)V

    const-string p1, "deleteAwareNetworkInterface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public disable(S)Z
    .registers 4

    .line 132
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;S)V

    const-string p1, "disable"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z
    .registers 23

    .line 120
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda0;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v1 .. v11}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    const-string p1, "enableAndConfigure"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method enableAndConfigureInternal(Ljava/lang/String;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z
    .registers 30

    move-object/from16 v1, p0

    move/from16 v0, p2

    move-object/from16 v3, p3

    move/from16 v4, p9

    move-object/from16 v5, p10

    .line 355
    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_2()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;

    move-result-object v6

    .line 356
    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_4()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiNanIface;

    move-result-object v7

    .line 357
    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_5()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;

    move-result-object v8

    .line 358
    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mockableCastTo_1_6()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;

    move-result-object v9

    .line 359
    new-instance v10, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    invoke-direct {v10}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;-><init>()V

    .line 361
    new-instance v11, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;

    invoke-direct {v11}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;-><init>()V

    .line 363
    new-instance v12, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanConfigRequestSupplemental;

    invoke-direct {v12}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanConfigRequestSupplemental;-><init>()V

    const/4 v13, 0x0

    if-nez v6, :cond_2e

    if-eqz v7, :cond_38

    .line 366
    :cond_2e
    iput v13, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    .line 367
    iput v13, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    .line 368
    iput-boolean v13, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    move/from16 v14, p6

    .line 369
    iput-boolean v14, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableRanging:Z

    :cond_38
    if-eqz v8, :cond_40

    .line 373
    iput-object v10, v11, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    move/from16 v14, p7

    .line 374
    iput-boolean v14, v11, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

    :cond_40
    if-eqz v9, :cond_48

    .line 377
    iput-object v11, v12, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanConfigRequestSupplemental;->V1_5:Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;

    move/from16 v14, p8

    .line 378
    iput v14, v12, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanConfigRequestSupplemental;->instantModeChannel:I

    .line 381
    :cond_48
    new-instance v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    invoke-direct {v14}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;-><init>()V

    const/16 v15, 0x3c

    .line 382
    iput-byte v15, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    move/from16 v16, v13

    const/16 v13, 0x46

    .line 383
    iput-byte v13, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    .line 384
    iput-byte v15, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    const/16 v13, -0x38

    .line 385
    iput-byte v13, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    const/16 v13, 0x14

    .line 386
    iput-short v13, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    .line 387
    iget-object v13, v3, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v13, v13, v16

    const/4 v15, -0x1

    const/4 v2, 0x1

    if-ne v13, v15, :cond_6e

    move/from16 v13, v16

    .line 389
    iput-boolean v13, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    goto :goto_79

    :cond_6e
    move/from16 v13, v16

    .line 391
    iput-boolean v2, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 392
    iget-object v13, v3, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v13, v13, v16

    int-to-byte v13, v13

    iput-byte v13, v14, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    .line 397
    :goto_79
    new-instance v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    invoke-direct {v13}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;-><init>()V

    move/from16 v17, v2

    const/16 v2, 0x3c

    .line 398
    iput-byte v2, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    const/16 v15, 0x4b

    .line 399
    iput-byte v15, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    .line 400
    iput-byte v2, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    const/16 v2, -0x38

    .line 401
    iput-byte v2, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    const/16 v2, 0x14

    .line 402
    iput-short v2, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    .line 403
    iget-object v2, v3, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v2, v2, v17

    const/4 v15, -0x1

    if-ne v2, v15, :cond_9d

    const/4 v2, 0x0

    .line 405
    iput-boolean v2, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    goto :goto_a8

    :cond_9d
    move/from16 v2, v17

    .line 407
    iput-boolean v2, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 408
    iget-object v15, v3, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v15, v15, v2

    int-to-byte v2, v15

    iput-byte v2, v13, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    .line 413
    :goto_a8
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;-><init>()V

    const/16 v15, 0x3c

    .line 414
    iput-byte v15, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    move-object/from16 p8, v13

    const/16 v13, 0x4b

    .line 415
    iput-byte v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    .line 416
    iput-byte v15, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    const/16 v13, -0x38

    .line 417
    iput-byte v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    const/16 v13, 0x14

    .line 418
    iput-short v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    .line 419
    iget-object v13, v3, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    const/4 v15, 0x2

    aget v13, v13, v15

    move/from16 p6, v15

    const/4 v15, -0x1

    if-ne v13, v15, :cond_cf

    const/4 v13, 0x0

    .line 421
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    goto :goto_d9

    :cond_cf
    const/4 v13, 0x1

    .line 423
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 424
    iget-object v13, v3, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v13, v13, p6

    int-to-byte v13, v13

    iput-byte v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    :goto_d9
    const/16 v13, 0x8

    if-eqz p5, :cond_222

    if-nez v7, :cond_17a

    if-nez v8, :cond_17a

    if-eqz v9, :cond_e5

    goto/16 :goto_17a

    .line 500
    :cond_e5
    :try_start_e5
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;-><init>()V

    .line 502
    iget-object v7, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->operateInBand:[Z

    const/16 v16, 0x0

    const/16 v17, 0x1

    aput-boolean v17, v7, v16

    .line 503
    iget-boolean v8, v3, Landroid/net/wifi/aware/ConfigRequest;->mSupport5gBand:Z

    aput-boolean v8, v7, v17

    move/from16 v7, p6

    .line 504
    iput-byte v7, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->hopCountMax:B

    .line 505
    iget-object v7, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    iget v8, v3, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    int-to-byte v8, v8

    iput-byte v8, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    .line 506
    iget-object v7, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    xor-int/lit8 v8, p4, 0x1

    iput-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    xor-int/lit8 v8, p4, 0x1

    .line 508
    iput-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    const/4 v8, 0x1

    xor-int/lit8 v9, p4, 0x1

    .line 509
    iput-boolean v9, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 510
    iput-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    const/4 v9, 0x0

    .line 511
    iput-byte v9, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 512
    iput-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 513
    iput-byte v9, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    .line 514
    iput-short v13, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    .line 515
    iput v4, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    .line 518
    iget-object v4, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    aput-object v14, v4, v9

    const/4 v8, 0x1

    .line 519
    aput-object p8, v4, v8

    .line 521
    iget-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validClusterIdVals:Z

    .line 522
    iget v7, v3, Landroid/net/wifi/aware/ConfigRequest;->mClusterHigh:I

    int-to-short v7, v7

    iput-short v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->clusterIdTopRangeVal:S

    .line 523
    iget-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    iget v3, v3, Landroid/net/wifi/aware/ConfigRequest;->mClusterLow:I

    int-to-short v3, v3

    iput-short v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->clusterIdBottomRangeVal:S

    .line 524
    iget-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    const/4 v13, 0x0

    iput-boolean v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validIntfAddrVal:Z

    .line 525
    iput-boolean v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validOuiVal:Z

    .line 526
    iput v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->ouiVal:I

    .line 527
    iput-boolean v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validRandomFactorForceVal:Z

    .line 528
    iput-byte v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->randomFactorForceVal:B

    .line 529
    iput-boolean v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validHopCountForceVal:Z

    .line 530
    iput-byte v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->hopCountForceVal:B

    .line 531
    iput-boolean v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validDiscoveryChannelVal:Z

    .line 532
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->discoveryChannelMhzVal:[I

    aput v13, v4, v13

    const/16 v17, 0x1

    .line 533
    aput v13, v4, v17

    .line 534
    iput-boolean v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validUseBeaconsInBandVal:Z

    .line 535
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->useBeaconsInBandVal:[Z

    aput-boolean v17, v4, v13

    .line 536
    aput-boolean v17, v4, v17

    .line 537
    iput-boolean v13, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->validUseSdfInBandVal:Z

    .line 538
    iget-object v3, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->useSdfInBandVal:[Z

    aput-boolean v17, v3, v13

    .line 539
    aput-boolean v17, v3, v17

    .line 541
    iget-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    invoke-direct {v1, v3, v10, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    if-eqz v6, :cond_170

    .line 545
    invoke-interface {v6, v0, v2, v10}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;->enableRequest_1_2(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto :goto_176

    :catch_16b
    move-exception v0

    move-object/from16 v2, p1

    goto/16 :goto_2bc

    .line 548
    :cond_170
    iget-object v3, v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v3, v0, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->enableRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    :goto_176
    move-object/from16 v2, p1

    goto/16 :goto_2b6

    .line 434
    :cond_17a
    :goto_17a
    new-instance v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;

    invoke-direct {v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;-><init>()V

    .line 437
    iget-object v15, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->operateInBand:[Z

    const/16 v16, 0x0

    const/16 v17, 0x1

    aput-boolean v17, v15, v16

    .line 438
    iget-boolean v13, v3, Landroid/net/wifi/aware/ConfigRequest;->mSupport5gBand:Z

    aput-boolean v13, v15, v17

    .line 439
    iget-object v13, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->operateInBand:[Z

    iget-boolean v15, v3, Landroid/net/wifi/aware/ConfigRequest;->mSupport6gBand:Z

    move-object/from16 v18, v2

    const/4 v2, 0x2

    aput-boolean v15, v13, v2

    .line 441
    iput-byte v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->hopCountMax:B

    .line 442
    iget-object v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;

    iget v13, v3, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    int-to-byte v13, v13

    iput-byte v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->masterPref:B

    .line 443
    iget-object v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;

    xor-int/lit8 v13, p4, 0x1

    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    xor-int/lit8 v13, p4, 0x1

    .line 445
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->disableStartedClusterIndication:Z

    const/4 v13, 0x1

    xor-int/lit8 v15, p4, 0x1

    .line 446
    iput-boolean v15, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 447
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    const/4 v15, 0x0

    .line 448
    iput-byte v15, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 449
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 450
    iput-byte v15, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    const/16 v13, 0x8

    .line 451
    iput-short v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->rssiWindowSize:S

    .line 452
    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    .line 455
    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    aput-object v14, v2, v15

    const/4 v13, 0x1

    .line 456
    aput-object p8, v2, v13

    const/4 v4, 0x2

    .line 457
    aput-object v18, v2, v4

    .line 460
    iget-object v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;

    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validClusterIdVals:Z

    .line 461
    iget v4, v3, Landroid/net/wifi/aware/ConfigRequest;->mClusterHigh:I

    int-to-short v4, v4

    iput-short v4, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdTopRangeVal:S

    .line 462
    iget-object v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;

    iget v3, v3, Landroid/net/wifi/aware/ConfigRequest;->mClusterLow:I

    int-to-short v3, v3

    iput-short v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdBottomRangeVal:S

    .line 463
    iget-object v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;

    const/4 v13, 0x0

    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validIntfAddrVal:Z

    .line 464
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validOuiVal:Z

    .line 465
    iput v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->ouiVal:I

    .line 466
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validRandomFactorForceVal:Z

    .line 467
    iput-byte v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->randomFactorForceVal:B

    .line 468
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validHopCountForceVal:Z

    .line 469
    iput-byte v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->hopCountForceVal:B

    .line 470
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validDiscoveryChannelVal:Z

    .line 471
    iget-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->discoveryChannelMhzVal:[I

    aput v13, v3, v13

    const/16 v17, 0x1

    .line 472
    aput v13, v3, v17

    const/4 v4, 0x2

    .line 473
    aput v13, v3, v4

    .line 475
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseBeaconsInBandVal:Z

    .line 476
    iget-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useBeaconsInBandVal:[Z

    aput-boolean v17, v3, v13

    .line 477
    aput-boolean v17, v3, v17

    .line 478
    aput-boolean v17, v3, v4

    .line 480
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseSdfInBandVal:Z

    .line 481
    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useSdfInBandVal:[Z

    aput-boolean v17, v2, v13

    .line 482
    aput-boolean v17, v2, v17

    .line 483
    aput-boolean v17, v2, v4

    .line 485
    iget-object v2, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;

    invoke-direct {v1, v2, v10, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateConfigForPowerSettings14(Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    if-eqz v9, :cond_214

    .line 489
    invoke-interface {v9, v0, v6, v12}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;->enableRequest_1_6(SLcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto/16 :goto_176

    :cond_214
    if-eqz v8, :cond_21c

    .line 492
    invoke-interface {v8, v0, v6, v11}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;->enableRequest_1_5(SLcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto/16 :goto_176

    .line 495
    :cond_21c
    invoke-interface {v7, v0, v6, v10}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiNanIface;->enableRequest_1_4(SLcom/android/wifi/x/android/hardware/wifi/V1_4/NanEnableRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto/16 :goto_176

    :cond_222
    move-object/from16 v18, v2

    if-nez v7, :cond_26c

    if-nez v8, :cond_26c

    if-eqz v9, :cond_22b

    goto :goto_26c

    .line 585
    :cond_22b
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;-><init>()V

    .line 586
    iget v3, v3, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    int-to-byte v3, v3

    iput-byte v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    xor-int/lit8 v3, p4, 0x1

    .line 587
    iput-boolean v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    xor-int/lit8 v3, p4, 0x1

    .line 588
    iput-boolean v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    const/4 v13, 0x1

    xor-int/lit8 v3, p4, 0x1

    .line 589
    iput-boolean v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 590
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    const/4 v9, 0x0

    .line 591
    iput-byte v9, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 592
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 593
    iput-byte v9, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    const/16 v13, 0x8

    .line 594
    iput-short v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    .line 595
    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    .line 598
    iget-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    aput-object v14, v3, v9

    const/16 v17, 0x1

    .line 599
    aput-object p8, v3, v17

    .line 601
    invoke-direct {v1, v2, v10, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    if-eqz v6, :cond_264

    .line 604
    invoke-interface {v6, v0, v2, v10}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;->configRequest_1_2(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto/16 :goto_176

    .line 607
    :cond_264
    iget-object v3, v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-interface {v3, v0, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->configRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto/16 :goto_176

    .line 553
    :cond_26c
    :goto_26c
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;-><init>()V

    .line 555
    iget v3, v3, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    int-to-byte v3, v3

    iput-byte v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->masterPref:B

    xor-int/lit8 v3, p4, 0x1

    .line 556
    iput-boolean v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    xor-int/lit8 v3, p4, 0x1

    .line 557
    iput-boolean v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->disableStartedClusterIndication:Z

    const/4 v13, 0x1

    xor-int/lit8 v3, p4, 0x1

    .line 558
    iput-boolean v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 559
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    const/4 v15, 0x0

    .line 560
    iput-byte v15, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 561
    iput-boolean v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 562
    iput-byte v15, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    const/16 v13, 0x8

    .line 563
    iput-short v13, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->rssiWindowSize:S

    .line 564
    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    .line 567
    iget-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    aput-object v14, v3, v15

    const/16 v17, 0x1

    .line 568
    aput-object p8, v3, v17

    const/4 v4, 0x2

    .line 569
    aput-object v18, v3, v4

    .line 572
    invoke-direct {v1, v2, v10, v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->updateConfigForPowerSettings14(Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    if-eqz v9, :cond_2a8

    .line 575
    invoke-interface {v9, v0, v2, v12}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;->configRequest_1_6(SLcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto/16 :goto_176

    :cond_2a8
    if-eqz v8, :cond_2b0

    .line 578
    invoke-interface {v8, v0, v2, v11}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;->configRequest_1_5(SLcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto/16 :goto_176

    .line 581
    :cond_2b0
    invoke-interface {v7, v0, v2, v10}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiNanIface;->configRequest_1_4(SLcom/android/wifi/x/android/hardware/wifi/V1_4/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0
    :try_end_2b4
    .catch Landroid/os/RemoteException; {:try_start_e5 .. :try_end_2b4} :catch_16b

    goto/16 :goto_176

    .line 611
    :goto_2b6
    :try_start_2b6
    invoke-direct {v1, v0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result v0
    :try_end_2ba
    .catch Landroid/os/RemoteException; {:try_start_2b6 .. :try_end_2ba} :catch_2bb

    return v0

    :catch_2bb
    move-exception v0

    .line 613
    :goto_2bc
    invoke-direct {v1, v0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/16 v16, 0x0

    return v16
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 75
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;

    if-eqz p0, :cond_7

    .line 76
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->enableVerboseLogging(Z)V

    :cond_7
    return-void
.end method

.method public endDataPath(SI)Z
    .registers 5

    .line 238
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SI)V

    const-string p1, "endDataPath"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public endPairing(SI)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getCapabilities(S)Z
    .registers 4

    .line 107
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;S)V

    const-string p1, "getCapabilities"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method protected getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;
    .registers 1

    .line 81
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 98
    new-instance v0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;)V

    const-string v1, "getName"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public initiateDataPath(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 26

    .line 213
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    invoke-direct/range {v1 .. v12}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V

    const-string p1, "initiateDataPath"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public initiateNanBootstrappingRequest(SILandroid/net/MacAddress;I[BBZ[B[B)Z
    .registers 10

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public initiateNanPairingRequest(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Z
    .registers 11

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected mockableCastTo_1_2()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;
    .registers 1

    .line 1150
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method protected mockableCastTo_1_4()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiNanIface;
    .registers 1

    .line 1154
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiNanIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method protected mockableCastTo_1_5()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;
    .registers 1

    .line 1158
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method protected mockableCastTo_1_6()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;
    .registers 1

    .line 1162
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method public publish(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Z
    .registers 6

    .line 142
    sget-object p4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance p5, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {p5, p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBLandroid/net/wifi/aware/PublishConfig;)V

    const-string p1, "publish"

    invoke-direct {p0, p1, p4, p5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z
    .registers 4

    .line 89
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)V

    const-string p1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 22

    .line 228
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    invoke-direct/range {v1 .. v10}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V

    const-string p1, "respondToDataPathRequest"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public respondToNanBootstrappingRequest(SIZBI)Z
    .registers 6

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z
    .registers 11

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public resume(SB)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public sendMessage(SBILandroid/net/MacAddress;[B[B)Z
    .registers 14

    .line 162
    sget-object p6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBILandroid/net/MacAddress;[B)V

    const-string p0, "sendMessage"

    invoke-direct {v1, p0, p6, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopPublish(SB)Z
    .registers 5

    .line 172
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SB)V

    const-string p1, "stopPublish"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopSubscribe(SB)Z
    .registers 5

    .line 181
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SB)V

    const-string p1, "stopSubscribe"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Z
    .registers 6

    .line 152
    sget-object p4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance p5, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {p5, p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBLandroid/net/wifi/aware/SubscribeConfig;)V

    const-string p1, "subscribe"

    invoke-direct {p0, p1, p4, p5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public suspend(SB)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method
