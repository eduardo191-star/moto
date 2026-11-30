.class public abstract Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;
.source "SupplicantP2pIfaceCallbackHidlV1_4Impl.java"


# static fields
.field private static sVerboseLoggingEnabled:Z = true


# instance fields
.field private final mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

.field private final mInterface:Ljava/lang/String;

.field private final mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private final mP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pMonitor;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    .line 46
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mInterface:Ljava/lang/String;

    .line 47
    iput-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    .line 50
    new-instance p3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p3, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    return-void
.end method

.method public static enableVerboseLogging(ZZ)V
    .registers 2

    .line 57
    sput-boolean p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->sVerboseLoggingEnabled:Z

    return-void
.end method

.method protected static logd(Ljava/lang/String;)V
    .registers 3

    .line 61
    sget-boolean v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->sVerboseLoggingEnabled:Z

    if-eqz v0, :cond_a

    const-string v0, "SupplicantP2pIfaceCallbackV1_4Impl"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method


# virtual methods
.method public onDeviceFound([B[B[BLjava/lang/String;SBI[B)V
    .registers 9

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual/range {p0 .. p8}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onDeviceFound([B[B[BLjava/lang/String;SBI[B)V

    return-void
.end method

.method public onDeviceLost([B)V
    .registers 2

    .line 113
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onDeviceLost([B)V

    return-void
.end method

.method public onFindStopped()V
    .registers 1

    .line 120
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onFindStopped()V

    return-void
.end method

.method public onGoNegotiationCompleted(I)V
    .registers 2

    .line 140
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onGoNegotiationCompleted(I)V

    return-void
.end method

.method public onGoNegotiationRequest([BS)V
    .registers 3

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onGoNegotiationRequest([BS)V

    return-void
.end method

.method public onGroupFormationFailure(Ljava/lang/String;)V
    .registers 2

    .line 156
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onGroupFormationFailure(Ljava/lang/String;)V

    return-void
.end method

.method public onGroupFormationSuccess()V
    .registers 1

    .line 147
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onGroupFormationSuccess()V

    return-void
.end method

.method public onGroupRemoved(Ljava/lang/String;Z)V
    .registers 3

    .line 185
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onGroupRemoved(Ljava/lang/String;Z)V

    return-void
.end method

.method public onGroupStarted(Ljava/lang/String;ZLjava/util/ArrayList;I[BLjava/lang/String;[BZ)V
    .registers 9

    .line 174
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual/range {p0 .. p8}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onGroupStarted(Ljava/lang/String;ZLjava/util/ArrayList;I[BLjava/lang/String;[BZ)V

    return-void
.end method

.method public onInvitationReceived([B[B[BII)V
    .registers 6

    .line 199
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onInvitationReceived([B[B[BII)V

    return-void
.end method

.method public onInvitationResult([BI)V
    .registers 3

    .line 210
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onInvitationResult([BI)V

    return-void
.end method

.method public onNetworkAdded(I)V
    .registers 2

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onNetworkAdded(I)V

    return-void
.end method

.method public onNetworkRemoved(I)V
    .registers 2

    .line 79
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onNetworkRemoved(I)V

    return-void
.end method

.method public onProvisionDiscoveryCompleted([BZBSLjava/lang/String;)V
    .registers 6

    .line 225
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onProvisionDiscoveryCompleted([BZBSLjava/lang/String;)V

    return-void
.end method

.method public onR2DeviceFound([B[B[BLjava/lang/String;SBI[B[B)V
    .registers 12

    .line 286
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 287
    iput-object p4, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 288
    const-string v0, "SupplicantP2pIfaceCallbackV1_4Impl"

    if-nez p4, :cond_11

    .line 289
    const-string p0, "Missing device name."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 294
    :cond_11
    :try_start_11
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_17} :catch_a4

    .line 301
    :try_start_17
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->wpsDevTypeStringFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1d} :catch_9d

    .line 307
    iput p6, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceCapability:I

    .line 308
    iput p7, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->groupCapability:I

    .line 309
    iput p5, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wpsConfigMethodsSupported:I

    const/4 p2, 0x3

    .line 310
    iput p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    const/4 p3, 0x2

    const/4 p4, 0x1

    const/4 p5, 0x0

    if-eqz p8, :cond_59

    .line 312
    array-length p6, p8

    const/4 p7, 0x6

    if-lt p6, p7, :cond_59

    .line 313
    new-instance p6, Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    aget-byte p7, p8, p5

    and-int/lit16 p7, p7, 0xff

    shl-int/lit8 p7, p7, 0x8

    aget-byte v0, p8, p4

    and-int/lit16 v0, v0, 0xff

    add-int/2addr p7, v0

    aget-byte v0, p8, p3

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    add-int/2addr v0, p2

    const/4 p2, 0x4

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    const/4 v1, 0x5

    aget-byte p8, p8, v1

    and-int/lit16 p8, p8, 0xff

    add-int/2addr p2, p8

    invoke-direct {p6, p7, v0, p2}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;-><init>(III)V

    iput-object p6, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    :cond_59
    if-eqz p9, :cond_6e

    .line 318
    array-length p2, p9

    if-lt p2, p3, :cond_6e

    .line 319
    iget-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    aget-byte p3, p9, p5

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    aget-byte p4, p9, p4

    and-int/lit16 p4, p4, 0xff

    add-int/2addr p3, p4

    invoke-virtual {p2, p3}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;->setR2DeviceInfo(I)V

    .line 323
    :cond_6e
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "R2 Device discovered on "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " R2 Info:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    invoke-static {p9}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 323
    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->logd(Ljava/lang/String;)V

    .line 325
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pDeviceFound(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void

    :catch_9d
    move-exception p0

    .line 303
    const-string p1, "Could not encode device primary type."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_a4
    move-exception p0

    .line 296
    const-string p1, "Could not decode device address."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onServiceDiscoveryResponse([BSLjava/util/ArrayList;)V
    .registers 4

    .line 239
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onServiceDiscoveryResponse([BSLjava/util/ArrayList;)V

    return-void
.end method

.method public onStaAuthorized([B[B)V
    .registers 3

    .line 249
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onStaAuthorized([B[B)V

    return-void
.end method

.method public onStaDeauthorized([B[B)V
    .registers 3

    .line 259
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->onStaDeauthorized([B[B)V

    return-void
.end method
