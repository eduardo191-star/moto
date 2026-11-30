.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;
.super Ljava/lang/Object;
.source "IHostapd.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;


# instance fields
.field private mRemote:Landroid/os/IHwBinder;


# direct methods
.method public constructor <init>(Landroid/os/IHwBinder;)V
    .registers 2

    .line 1044
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1045
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Landroid/os/IHwBinder;

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-void
.end method


# virtual methods
.method public addAccessPoint(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 1077
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1078
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1079
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1080
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1082
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1084
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x1

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1085
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1086
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1088
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 1089
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 1092
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1093
    throw p0
.end method

.method public addAccessPoint_1_1(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 1136
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1137
    const-string v1, "android.hardware.wifi.hostapd@1.1::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1138
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1139
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1141
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1143
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x4

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1144
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1145
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1147
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 1148
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 1151
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1152
    throw p0
.end method

.method public addAccessPoint_1_2(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 5

    .line 1180
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1181
    const-string v1, "android.hardware.wifi.hostapd@1.2::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1182
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1183
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1185
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1187
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x6

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1188
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1189
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1191
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 1192
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 1195
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1196
    throw p0
.end method

.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 1050
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1065
    invoke-static {p0, p1}, Landroid/os/HidlSupport;->interfacesEqual(Landroid/os/IHwInterface;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public forceClientDisconnect(Ljava/lang/String;[BS)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 7

    .line 1202
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1203
    const-string v1, "android.hardware.wifi.hostapd@1.2::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1204
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1206
    new-instance p1, Landroid/os/HwBlob;

    const/4 v1, 0x6

    invoke-direct {p1, v1}, Landroid/os/HwBlob;-><init>(I)V

    if-eqz p2, :cond_46

    .line 1211
    array-length v2, p2

    if-ne v2, v1, :cond_46

    const-wide/16 v1, 0x0

    .line 1215
    invoke-virtual {p1, v1, v2, p2}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 1218
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 1220
    invoke-virtual {v0, p3}, Landroid/os/HwParcel;->writeInt16(S)V

    .line 1222
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1224
    :try_start_28
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x7

    const/4 p3, 0x0

    invoke-interface {p0, p2, v0, p1, p3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1225
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1226
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1228
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 1229
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_3d
    .catchall {:try_start_28 .. :try_end_3d} :catchall_41

    .line 1232
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_41
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1233
    throw p0

    .line 1212
    :cond_46
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1070
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public interfaceChain()Ljava/util/ArrayList;
    .registers 5

    .line 1261
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1262
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1264
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1266
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf43484e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1267
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1268
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1270
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 1273
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1274
    throw p0
.end method

.method public interfaceDescriptor()Ljava/lang/String;
    .registers 5

    .line 1298
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1299
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1301
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1303
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf445343

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1304
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1305
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1307
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 1310
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1311
    throw p0
.end method

.method public linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 1371
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    invoke-interface {p0, p1, p2, p3}, Landroid/os/IHwBinder;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p0

    return p0
.end method

.method public registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 1158
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1159
    const-string v1, "android.hardware.wifi.hostapd@1.1::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 1160
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 1162
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1164
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1165
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1166
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1168
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 1169
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2f
    .catchall {:try_start_1a .. :try_end_2f} :catchall_33

    .line 1172
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_33
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1173
    throw p0
.end method

.method public removeAccessPoint(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 1099
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1100
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1101
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1103
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1105
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1106
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1107
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1109
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 1110
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_2b

    .line 1113
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2b
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1114
    throw p0
.end method

.method public setDebugParams(I)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;
    .registers 5

    .line 1239
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1240
    const-string v1, "android.hardware.wifi.hostapd@1.2::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1241
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1243
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 1245
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1246
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 1247
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 1249
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;-><init>()V

    .line 1250
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_2c

    .line 1253
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 1254
    throw p0
.end method

.method public terminate()V
    .registers 5

    .line 1120
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 1121
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1123
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 1125
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 1126
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_1d

    .line 1128
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_1d
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 1129
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 1056
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$Proxy;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "@Proxy"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_15} :catch_16

    return-object p0

    .line 1060
    :catch_16
    const-string p0, "[class or subclass of android.hardware.wifi.hostapd@1.2::IHostapd]@Proxy"

    return-object p0
.end method
