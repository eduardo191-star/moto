.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;
.super Ljava/lang/Object;
.source "IHostapd.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;


# instance fields
.field private mRemote:Landroid/os/IHwBinder;


# direct methods
.method public constructor <init>(Landroid/os/IHwBinder;)V
    .registers 2

    .line 832
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 833
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Landroid/os/IHwBinder;

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-void
.end method


# virtual methods
.method public addAccessPoint(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 865
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 866
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 867
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 868
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 870
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 872
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x1

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 873
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 874
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 876
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 877
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 880
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 881
    throw p0
.end method

.method public addAccessPoint_1_1(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 924
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 925
    const-string v1, "android.hardware.wifi.hostapd@1.1::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 926
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 927
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 929
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 931
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x4

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 932
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 933
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 935
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 936
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 939
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 940
    throw p0
.end method

.method public addAccessPoint_1_2(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 5

    .line 968
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 969
    const-string v1, "android.hardware.wifi.hostapd@1.2::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 970
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 971
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 973
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 975
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x6

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 976
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 977
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 979
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 980
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 983
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 984
    throw p0
.end method

.method public addAccessPoint_1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 5

    .line 1049
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1050
    const-string v1, "android.hardware.wifi.hostapd@1.3::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1051
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1052
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1054
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1056
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p2, 0x9

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1057
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1058
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1060
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 1061
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_2f

    .line 1064
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2f
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1065
    throw p0
.end method

.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 838
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 853
    invoke-static {p0, p1}, Landroid/os/HidlSupport;->interfacesEqual(Landroid/os/IHwInterface;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public forceClientDisconnect(Ljava/lang/String;[BS)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 7

    .line 990
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 991
    const-string v1, "android.hardware.wifi.hostapd@1.2::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 992
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 994
    new-instance p1, Landroid/os/HwBlob;

    const/4 v1, 0x6

    invoke-direct {p1, v1}, Landroid/os/HwBlob;-><init>(I)V

    if-eqz p2, :cond_46

    .line 999
    array-length v2, p2

    if-ne v2, v1, :cond_46

    const-wide/16 v1, 0x0

    .line 1003
    invoke-virtual {p1, v1, v2, p2}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 1006
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 1008
    invoke-virtual {v0, p3}, Landroid/os/HwParcel;->writeInt16(S)V

    .line 1010
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1012
    :try_start_28
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x7

    const/4 p3, 0x0

    invoke-interface {p0, p2, v0, p1, p3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1013
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1014
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1016
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 1017
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_3d
    .catchall {:try_start_28 .. :try_end_3d} :catchall_41

    .line 1020
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_41
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1021
    throw p0

    .line 1000
    :cond_46
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final hashCode()I
    .registers 1

    .line 858
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public interfaceChain()Ljava/util/ArrayList;
    .registers 5

    .line 1093
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1094
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1096
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1098
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf43484e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1099
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1100
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1102
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 1105
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1106
    throw p0
.end method

.method public interfaceDescriptor()Ljava/lang/String;
    .registers 5

    .line 1130
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1131
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1133
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1135
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf445343

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1136
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1137
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1139
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 1142
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1143
    throw p0
.end method

.method public linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 1203
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    invoke-interface {p0, p1, p2, p3}, Landroid/os/IHwBinder;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p0

    return p0
.end method

.method public registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 946
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 947
    const-string v1, "android.hardware.wifi.hostapd@1.1::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 948
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 950
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 952
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 953
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 954
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 956
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 957
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2f
    .catchall {:try_start_1a .. :try_end_2f} :catchall_33

    .line 960
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_33
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 961
    throw p0
.end method

.method public registerCallback_1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 5

    .line 1071
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1072
    const-string v1, "android.hardware.wifi.hostapd@1.3::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 1073
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 1075
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1077
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1078
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1079
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1081
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 1082
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_30
    .catchall {:try_start_1a .. :try_end_30} :catchall_34

    .line 1085
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_34
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1086
    throw p0
.end method

.method public removeAccessPoint(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 887
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 888
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 889
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 891
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 893
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 894
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 895
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 897
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 898
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_2b

    .line 901
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2b
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 902
    throw p0
.end method

.method public setDebugParams(I)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 5

    .line 1027
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1028
    const-string v1, "android.hardware.wifi.hostapd@1.2::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1029
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1031
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1033
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1034
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1035
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1037
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 1038
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1041
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1042
    throw p0
.end method

.method public terminate()V
    .registers 5

    .line 908
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 909
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 911
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 913
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 914
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_1d

    .line 916
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_1d
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 917
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 844
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$Proxy;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "@Proxy"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_15} :catch_16

    return-object p0

    .line 848
    :catch_16
    const-string p0, "[class or subclass of android.hardware.wifi.hostapd@1.3::IHostapd]@Proxy"

    return-object p0
.end method
