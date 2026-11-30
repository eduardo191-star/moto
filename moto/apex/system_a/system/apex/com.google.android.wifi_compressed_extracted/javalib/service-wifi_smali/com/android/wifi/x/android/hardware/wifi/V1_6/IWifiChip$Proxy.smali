.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;


# instance fields
.field private mRemote:Landroid/os/IHwBinder;


# direct methods
.method public constructor <init>(Landroid/os/IHwBinder;)V
    .registers 2

    .line 841
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 842
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Landroid/os/IHwBinder;

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 847
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-object p0
.end method

.method public configureChip(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 958
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 959
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 960
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 962
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 964
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 965
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 966
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 968
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 969
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_2b

    .line 972
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2b
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 973
    throw p0
.end method

.method public createApIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createApIfaceCallback;)V
    .registers 6

    .line 1064
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1065
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1067
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1069
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0xa

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1070
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1071
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1073
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1074
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1075
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    move-result-object v0

    .line 1076
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createApIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    :try_end_30
    .catchall {:try_start_f .. :try_end_30} :catchall_34

    .line 1078
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_34
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1079
    throw p0
.end method

.method public createBridgedApIface(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$createBridgedApIfaceCallback;)V
    .registers 6

    .line 1811
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1812
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1814
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1816
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x2d

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1817
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1818
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1820
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1821
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1822
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;

    move-result-object v0

    .line 1823
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$createBridgedApIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;)V
    :try_end_30
    .catchall {:try_start_f .. :try_end_30} :catchall_34

    .line 1825
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_34
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1826
    throw p0
.end method

.method public createNanIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createNanIfaceCallback;)V
    .registers 6

    .line 1149
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1150
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1152
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1154
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0xe

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1155
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1156
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1158
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1159
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1160
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    move-result-object v0

    .line 1161
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createNanIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    :try_end_30
    .catchall {:try_start_f .. :try_end_30} :catchall_34

    .line 1163
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_34
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1164
    throw p0
.end method

.method public createP2pIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createP2pIfaceCallback;)V
    .registers 6

    .line 1234
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1235
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1237
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1239
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x12

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1240
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1241
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1243
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1244
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1245
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;

    move-result-object v0

    .line 1246
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createP2pIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    :try_end_30
    .catchall {:try_start_f .. :try_end_30} :catchall_34

    .line 1248
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_34
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1249
    throw p0
.end method

.method public createRttController(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createRttControllerCallback;)V
    .registers 6

    .line 1404
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1405
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 1406
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 1408
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1410
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x1a

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1411
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1412
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1414
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1415
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1416
    invoke-virtual {p1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    move-result-object v0

    .line 1417
    invoke-interface {p2, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createRttControllerCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V
    :try_end_3b
    .catchall {:try_start_1a .. :try_end_3b} :catchall_3f

    .line 1419
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_3f
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1420
    throw p0
.end method

.method public createRttController_1_4(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip$createRttController_1_4Callback;)V
    .registers 6

    .line 1725
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1726
    const-string v1, "android.hardware.wifi@1.4::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 1727
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 1729
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1731
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x29

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1732
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1733
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1735
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1736
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1737
    invoke-virtual {p1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

    move-result-object v0

    .line 1738
    invoke-interface {p2, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip$createRttController_1_4Callback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;)V
    :try_end_3b
    .catchall {:try_start_1a .. :try_end_3b} :catchall_3f

    .line 1740
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_3f
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1741
    throw p0
.end method

.method public createRttController_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$createRttController_1_6Callback;)V
    .registers 6

    .line 1956
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1957
    const-string v1, "android.hardware.wifi@1.6::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 1958
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 1960
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1962
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x33

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1963
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1964
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1966
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1967
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1968
    invoke-virtual {p1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

    move-result-object v0

    .line 1969
    invoke-interface {p2, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$createRttController_1_6Callback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;)V
    :try_end_3b
    .catchall {:try_start_1a .. :try_end_3b} :catchall_3f

    .line 1971
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_3f
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1972
    throw p0
.end method

.method public createStaIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createStaIfaceCallback;)V
    .registers 6

    .line 1319
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1320
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1322
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1324
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x16

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1325
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1326
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1328
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1329
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1330
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    move-result-object v0

    .line 1331
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createStaIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V
    :try_end_30
    .catchall {:try_start_f .. :try_end_30} :catchall_34

    .line 1333
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_34
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1334
    throw p0
.end method

.method public enableDebugErrorAlerts(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1534
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1535
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1536
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 1538
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1540
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x20

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1541
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1542
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1544
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1545
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1548
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1549
    throw p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 862
    invoke-static {p0, p1}, Landroid/os/HidlSupport;->interfacesEqual(Landroid/os/IHwInterface;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public flushRingBufferToFile()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1683
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1684
    const-string v1, "android.hardware.wifi@1.3::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1686
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1688
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x27

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1689
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1690
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1692
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1693
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_29

    .line 1696
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_29
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1697
    throw p0
.end method

.method public forceDumpToDebugRingBuffer(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1471
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1472
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1473
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1475
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1477
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x1d

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1478
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1479
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1481
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1482
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1485
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1486
    throw p0
.end method

.method public getApIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceCallback;)V
    .registers 6

    .line 1106
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1107
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1108
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1110
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1112
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1113
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1114
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1116
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1117
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1118
    invoke-virtual {p1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;

    move-result-object v0

    .line 1119
    invoke-interface {p2, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    :try_end_33
    .catchall {:try_start_12 .. :try_end_33} :catchall_37

    .line 1121
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_37
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1122
    throw p0
.end method

.method public getApIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceNamesCallback;)V
    .registers 6

    .line 1085
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1086
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1088
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1090
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1091
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1092
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1094
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1095
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1096
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object v0

    .line 1097
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceNamesCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1099
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1100
    throw p0
.end method

.method public getAvailableModes(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getAvailableModesCallback;)V
    .registers 6

    .line 937
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 938
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 940
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 942
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 943
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 944
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 946
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 947
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 948
    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipMode;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object v0

    .line 949
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getAvailableModesCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_2f

    .line 951
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_2f
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 952
    throw p0
.end method

.method public getAvailableModes_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getAvailableModes_1_6Callback;)V
    .registers 6

    .line 2002
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 2003
    const-string v1, "android.hardware.wifi@1.6::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2005
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 2007
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x35

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 2008
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 2009
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 2011
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 2012
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 2013
    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object v0

    .line 2014
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getAvailableModes_1_6Callback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 2016
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 2017
    throw p0
.end method

.method public getCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getCapabilitiesCallback;)V
    .registers 6

    .line 916
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 917
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 919
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 921
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 922
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 923
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 925
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 926
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 927
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 928
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getCapabilitiesCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_2f

    .line 930
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_2f
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 931
    throw p0
.end method

.method public getCapabilities_1_3(Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip$getCapabilities_1_3Callback;)V
    .registers 6

    .line 1641
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1642
    const-string v1, "android.hardware.wifi@1.3::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1644
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1646
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x25

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1647
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1648
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1650
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1651
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1652
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 1653
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip$getCapabilities_1_3Callback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1655
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1656
    throw p0
.end method

.method public getCapabilities_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getCapabilities_1_5Callback;)V
    .registers 6

    .line 1748
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1749
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1751
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1753
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x2a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1754
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1755
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1757
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1758
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1759
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 1760
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getCapabilities_1_5Callback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1762
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1763
    throw p0
.end method

.method public getDebugHostWakeReasonStats(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugHostWakeReasonStatsCallback;)V
    .registers 6

    .line 1512
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1513
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1515
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1517
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x1f

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1518
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1519
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1521
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1522
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1523
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;-><init>()V

    .line 1524
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1525
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugHostWakeReasonStatsCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;)V
    :try_end_30
    .catchall {:try_start_f .. :try_end_30} :catchall_34

    .line 1527
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_34
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1528
    throw p0
.end method

.method public getDebugRingBuffersStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugRingBuffersStatusCallback;)V
    .registers 6

    .line 1426
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1427
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1429
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1431
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x1b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1432
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1433
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1435
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1436
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1437
    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1438
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugRingBuffersStatusCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1440
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1441
    throw p0
.end method

.method public getId(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getIdCallback;)V
    .registers 6

    .line 874
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 875
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 877
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 879
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 880
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 881
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 883
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 884
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 885
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 886
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getIdCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_2f

    .line 888
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_2f
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 889
    throw p0
.end method

.method public getMode(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getModeCallback;)V
    .registers 6

    .line 979
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 980
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 982
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 984
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 985
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 986
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 988
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 989
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 990
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 991
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getModeCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_2f

    .line 993
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_2f
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 994
    throw p0
.end method

.method public getNanIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceCallback;)V
    .registers 6

    .line 1191
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1192
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1193
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1195
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1197
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1198
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1199
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1201
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1202
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1203
    invoke-virtual {p1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    move-result-object v0

    .line 1204
    invoke-interface {p2, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    :try_end_33
    .catchall {:try_start_12 .. :try_end_33} :catchall_37

    .line 1206
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_37
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1207
    throw p0
.end method

.method public getNanIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceNamesCallback;)V
    .registers 6

    .line 1170
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1171
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1173
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1175
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0xf

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1176
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1177
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1179
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1180
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1181
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object v0

    .line 1182
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceNamesCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1184
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1185
    throw p0
.end method

.method public getP2pIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceCallback;)V
    .registers 6

    .line 1276
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1277
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1278
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1280
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1282
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x14

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1283
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1284
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1286
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1287
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1288
    invoke-virtual {p1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;

    move-result-object v0

    .line 1289
    invoke-interface {p2, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    :try_end_33
    .catchall {:try_start_12 .. :try_end_33} :catchall_37

    .line 1291
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_37
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1292
    throw p0
.end method

.method public getP2pIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceNamesCallback;)V
    .registers 6

    .line 1255
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1256
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1258
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1260
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x13

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1261
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1262
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1264
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1265
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1266
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object v0

    .line 1267
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceNamesCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1269
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1270
    throw p0
.end method

.method public getStaIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceCallback;)V
    .registers 6

    .line 1361
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1362
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1363
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1365
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1367
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x18

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1368
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1369
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1371
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1372
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1373
    invoke-virtual {p1}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    move-result-object v0

    .line 1374
    invoke-interface {p2, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V
    :try_end_33
    .catchall {:try_start_12 .. :try_end_33} :catchall_37

    .line 1376
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_37
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1377
    throw p0
.end method

.method public getStaIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceNamesCallback;)V
    .registers 6

    .line 1340
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1341
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1343
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1345
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x17

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1346
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1347
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1349
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1350
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1351
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object v0

    .line 1352
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceNamesCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1354
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1355
    throw p0
.end method

.method public getSupportedRadioCombinationsMatrix(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getSupportedRadioCombinationsMatrixCallback;)V
    .registers 6

    .line 2023
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 2024
    const-string v1, "android.hardware.wifi@1.6::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2026
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 2028
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x36

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 2029
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 2030
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 2032
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 2033
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 2034
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombinationMatrix;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombinationMatrix;-><init>()V

    .line 2035
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombinationMatrix;->readFromParcel(Landroid/os/HwParcel;)V

    .line 2036
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getSupportedRadioCombinationsMatrixCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombinationMatrix;)V
    :try_end_30
    .catchall {:try_start_f .. :try_end_30} :catchall_34

    .line 2038
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_34
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 2039
    throw p0
.end method

.method public getUsableChannels(IIILcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getUsableChannelsCallback;)V
    .registers 7

    .line 1911
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1912
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1913
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1914
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1915
    invoke-virtual {v0, p3}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1917
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1919
    :try_start_18
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p2, 0x31

    const/4 p3, 0x0

    invoke-interface {p0, p2, v0, p1, p3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1920
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1921
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1923
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1924
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1925
    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object p2

    .line 1926
    invoke-interface {p4, p0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getUsableChannelsCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_35
    .catchall {:try_start_18 .. :try_end_35} :catchall_39

    .line 1928
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_39
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1929
    throw p0
.end method

.method public getUsableChannels_1_6(IIILcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getUsableChannels_1_6Callback;)V
    .registers 7

    .line 1978
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1979
    const-string v1, "android.hardware.wifi@1.6::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1980
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1981
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1982
    invoke-virtual {v0, p3}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1984
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1986
    :try_start_18
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p2, 0x34

    const/4 p3, 0x0

    invoke-interface {p0, p2, v0, p1, p3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1987
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1988
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1990
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1991
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1992
    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiUsableChannel;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object p2

    .line 1993
    invoke-interface {p4, p0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getUsableChannels_1_6Callback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_35
    .catchall {:try_start_18 .. :try_end_35} :catchall_39

    .line 1995
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_39
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1996
    throw p0
.end method

.method public final hashCode()I
    .registers 1

    .line 867
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public interfaceChain()Ljava/util/ArrayList;
    .registers 5

    .line 2046
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 2047
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2049
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 2051
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf43484e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 2052
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 2053
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 2055
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 2058
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 2059
    throw p0
.end method

.method public interfaceDescriptor()Ljava/lang/String;
    .registers 5

    .line 2083
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 2084
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2086
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 2088
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf445343

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 2089
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 2090
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 2092
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 2095
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 2096
    throw p0
.end method

.method public registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 895
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 896
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 897
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 899
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 901
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 902
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 903
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 905
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 906
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2f
    .catchall {:try_start_1a .. :try_end_2f} :catchall_33

    .line 909
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_33
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 910
    throw p0
.end method

.method public registerEventCallback_1_2(Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1619
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1620
    const-string v1, "android.hardware.wifi@1.2::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 1621
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 1623
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1625
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x24

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1626
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1627
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1629
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1630
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_30
    .catchall {:try_start_1a .. :try_end_30} :catchall_34

    .line 1633
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_34
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1634
    throw p0
.end method

.method public registerEventCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1704
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1705
    const-string v1, "android.hardware.wifi@1.4::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 1706
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 1708
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1710
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x28

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1711
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1712
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1714
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1715
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_30
    .catchall {:try_start_1a .. :try_end_30} :catchall_34

    .line 1718
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_34
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1719
    throw p0
.end method

.method public removeApIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1128
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1129
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1130
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1132
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1134
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0xd

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1135
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1136
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1138
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1139
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1142
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1143
    throw p0
.end method

.method public removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1832
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1833
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1834
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1835
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1837
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1839
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p2, 0x2e

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1840
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1841
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1843
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1844
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_2f

    .line 1847
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2f
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1848
    throw p0
.end method

.method public removeNanIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1213
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1214
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1215
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1217
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1219
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x11

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1220
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1221
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1223
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1224
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1227
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1228
    throw p0
.end method

.method public removeP2pIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1298
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1299
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1300
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1302
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1304
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x15

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1305
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1306
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1308
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1309
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1312
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1313
    throw p0
.end method

.method public removeStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1383
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1384
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1385
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1387
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1389
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x19

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1390
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1391
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1393
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1394
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1397
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1398
    throw p0
.end method

.method public requestChipDebugInfo(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestChipDebugInfoCallback;)V
    .registers 6

    .line 1000
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1001
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1003
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1005
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1006
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1007
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1009
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1010
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1011
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;-><init>()V

    .line 1012
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1013
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestChipDebugInfoCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;)V
    :try_end_2f
    .catchall {:try_start_f .. :try_end_2f} :catchall_33

    .line 1015
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_33
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1016
    throw p0
.end method

.method public requestDriverDebugDump(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestDriverDebugDumpCallback;)V
    .registers 6

    .line 1022
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1023
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1025
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1027
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1028
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1029
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1031
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1032
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1033
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt8Vector()Ljava/util/ArrayList;

    move-result-object v0

    .line 1034
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestDriverDebugDumpCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1036
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1037
    throw p0
.end method

.method public requestFirmwareDebugDump(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestFirmwareDebugDumpCallback;)V
    .registers 6

    .line 1043
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1044
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1046
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1048
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1049
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1050
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1052
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1053
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1054
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt8Vector()Ljava/util/ArrayList;

    move-result-object v0

    .line 1055
    invoke-interface {p1, p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestFirmwareDebugDumpCallback;->onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 1057
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1058
    throw p0
.end method

.method public resetTxPowerScenario()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1577
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1578
    const-string v1, "android.hardware.wifi@1.1::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1580
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1582
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x22

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1583
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1584
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1586
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1587
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_29

    .line 1590
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_29
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1591
    throw p0
.end method

.method public selectTxPowerScenario(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1556
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1557
    const-string v1, "android.hardware.wifi@1.1::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1558
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1560
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1562
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x21

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1563
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1564
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1566
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1567
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1570
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1571
    throw p0
.end method

.method public selectTxPowerScenario_1_2(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1598
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1599
    const-string v1, "android.hardware.wifi@1.2::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1600
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1602
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1604
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x23

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1605
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1606
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1608
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1609
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1612
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1613
    throw p0
.end method

.method public setCoexUnsafeChannels(Ljava/util/ArrayList;I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1854
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1855
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1856
    invoke-static {v0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->writeVectorToParcel(Landroid/os/HwParcel;Ljava/util/ArrayList;)V

    .line 1857
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1859
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1861
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p2, 0x2f

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1862
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1863
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1865
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1866
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_2f

    .line 1869
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2f
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1870
    throw p0
.end method

.method public setCountryCode([B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 6

    .line 1876
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1877
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1879
    new-instance v1, Landroid/os/HwBlob;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/os/HwBlob;-><init>(I)V

    if-eqz p1, :cond_41

    .line 1884
    array-length v3, p1

    if-ne v3, v2, :cond_41

    const-wide/16 v2, 0x0

    .line 1888
    invoke-virtual {v1, v2, v3, p1}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 1891
    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 1894
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1896
    :try_start_22
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x30

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1897
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1898
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1900
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1901
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_38
    .catchall {:try_start_22 .. :try_end_38} :catchall_3c

    .line 1904
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_3c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1905
    throw p0

    .line 1885
    :cond_41
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setLatencyMode(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1662
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1663
    const-string v1, "android.hardware.wifi@1.3::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1664
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1666
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1668
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x26

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1669
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1670
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1672
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1673
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1676
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1677
    throw p0
.end method

.method public setMultiStaPrimaryConnection(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1769
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1770
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1771
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1773
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1775
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x2b

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1776
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1777
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1779
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1780
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1783
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1784
    throw p0
.end method

.method public setMultiStaUseCase(B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1790
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1791
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1792
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt8(B)V

    .line 1794
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1796
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x2c

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1797
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1798
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1800
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1801
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1804
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1805
    throw p0
.end method

.method public startLoggingToDebugRingBuffer(Ljava/lang/String;III)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 7

    .line 1447
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1448
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1449
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1450
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1451
    invoke-virtual {v0, p3}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1452
    invoke-virtual {v0, p4}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1454
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1456
    :try_start_1b
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p2, 0x1c

    const/4 p3, 0x0

    invoke-interface {p0, p2, v0, p1, p3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1457
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1458
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1460
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1461
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_31
    .catchall {:try_start_1b .. :try_end_31} :catchall_35

    .line 1464
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_35
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1465
    throw p0
.end method

.method public stopLoggingToDebugRingBuffer()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1492
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1493
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1495
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1497
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x1e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1498
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1499
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1501
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1502
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_29

    .line 1505
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_29
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1506
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 853
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "@Proxy"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_15} :catch_16

    return-object p0

    .line 857
    :catch_16
    const-string p0, "[class or subclass of android.hardware.wifi@1.6::IWifiChip]@Proxy"

    return-object p0
.end method

.method public triggerSubsystemRestart()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    .registers 5

    .line 1935
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1936
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1938
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1940
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x32

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1941
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1942
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1944
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 1945
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_29

    .line 1948
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_29
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1949
    throw p0
.end method
