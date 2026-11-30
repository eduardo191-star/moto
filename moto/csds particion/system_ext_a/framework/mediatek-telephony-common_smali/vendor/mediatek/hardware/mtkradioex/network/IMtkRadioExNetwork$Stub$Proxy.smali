.class Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
.super Ljava/lang/Object;
.source "IMtkRadioExNetwork.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# instance fields
.field private blacklist mCachedHash:Ljava/lang/String;

.field private blacklist mCachedVersion:I

.field private blacklist mRemote:Landroid/os/IBinder;


# direct methods
.method constructor blacklist <init>(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "remote"    # Landroid/os/IBinder;

    .line 1099
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1102
    const/4 v0, -0x1

    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedVersion:I

    .line 1103
    const-string v0, "-1"

    iput-object v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedHash:Ljava/lang/String;

    .line 1100
    iput-object p1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 1101
    return-void
.end method


# virtual methods
.method public blacklist abortFemtocellList(II)V
    .registers 7
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1114
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1116
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1117
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1118
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1119
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v1, v3, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_2a

    .line 1120
    .local v1, "_status":Z
    if-eqz v1, :cond_22

    .line 1125
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1126
    nop

    .line 1127
    return-void

    .line 1121
    .restart local v1    # "_status":Z
    :cond_22
    :try_start_22
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method abortFemtocellList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_2a

    .line 1125
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2a
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1126
    throw v1
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 1106
    iget-object v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public blacklist cancelAvailableNetworks(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1130
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1132
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1133
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1134
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1135
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_2b

    .line 1136
    .local v1, "_status":Z
    if-eqz v1, :cond_23

    .line 1141
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1142
    nop

    .line 1143
    return-void

    .line 1137
    .restart local v1    # "_status":Z
    :cond_23
    :try_start_23
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method cancelAvailableNetworks is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2b

    .line 1141
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2b
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1142
    throw v1
.end method

.method public blacklist cfgA2offset(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "offset"    # I
    .param p3, "threshBound"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1146
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1148
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1149
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1150
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1151
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1152
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1153
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x3

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_31

    .line 1154
    .local v1, "_status":Z
    if-eqz v1, :cond_29

    .line 1159
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1160
    nop

    .line 1161
    return-void

    .line 1155
    .restart local v1    # "_status":Z
    :cond_29
    :try_start_29
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method cfgA2offset is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "offset":I
    .end local p3    # "threshBound":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_31
    .catchall {:try_start_29 .. :try_end_31} :catchall_31

    .line 1159
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "offset":I
    .restart local p3    # "threshBound":I
    .restart local p4    # "clientId":I
    :catchall_31
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1160
    throw v1
.end method

.method public blacklist cfgB1offset(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "offset"    # I
    .param p3, "threshBound"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1164
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1166
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1167
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1168
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1169
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1170
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1171
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_31

    .line 1172
    .local v1, "_status":Z
    if-eqz v1, :cond_29

    .line 1177
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1178
    nop

    .line 1179
    return-void

    .line 1173
    .restart local v1    # "_status":Z
    :cond_29
    :try_start_29
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method cfgB1offset is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "offset":I
    .end local p3    # "threshBound":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_31
    .catchall {:try_start_29 .. :try_end_31} :catchall_31

    .line 1177
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "offset":I
    .restart local p3    # "threshBound":I
    .restart local p4    # "clientId":I
    :catchall_31
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1178
    throw v1
.end method

.method public blacklist clearLteAvailableFile(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1182
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1184
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1185
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1186
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1187
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x5

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_2b

    .line 1188
    .local v1, "_status":Z
    if-eqz v1, :cond_23

    .line 1193
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1194
    nop

    .line 1195
    return-void

    .line 1189
    .restart local v1    # "_status":Z
    :cond_23
    :try_start_23
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method clearLteAvailableFile is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2b

    .line 1193
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2b
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1194
    throw v1
.end method

.method public blacklist deactivateNrScgCommunication(IZZI)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "deactivate"    # Z
    .param p3, "allowSCGAdd"    # Z
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1198
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1200
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1201
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1202
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1203
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1204
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1205
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x6

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_31

    .line 1206
    .local v1, "_status":Z
    if-eqz v1, :cond_29

    .line 1211
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1212
    nop

    .line 1213
    return-void

    .line 1207
    .restart local v1    # "_status":Z
    :cond_29
    :try_start_29
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method deactivateNrScgCommunication is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "deactivate":Z
    .end local p3    # "allowSCGAdd":Z
    .end local p4    # "clientId":I
    throw v2
    :try_end_31
    .catchall {:try_start_29 .. :try_end_31} :catchall_31

    .line 1211
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "deactivate":Z
    .restart local p3    # "allowSCGAdd":Z
    .restart local p4    # "clientId":I
    :catchall_31
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1212
    throw v1
.end method

.method public blacklist enableCAPlusBandWidthFilter(IZI)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1235
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1237
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1238
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1239
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1240
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1241
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x8

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1242
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1247
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1248
    nop

    .line 1249
    return-void

    .line 1243
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method enableCAPlusBandWidthFilter is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "enable":Z
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1247
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "enable":Z
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1248
    throw v1
.end method

.method public blacklist enableSCGfailure(IZIIII)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .param p3, "T1"    # I
    .param p4, "P1"    # I
    .param p5, "T2"    # I
    .param p6, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1252
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1254
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1255
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1256
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1257
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1258
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1259
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1260
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 1261
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x9

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_38

    .line 1262
    .local v1, "_status":Z
    if-eqz v1, :cond_30

    .line 1267
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1268
    nop

    .line 1269
    return-void

    .line 1263
    .restart local v1    # "_status":Z
    :cond_30
    :try_start_30
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method enableSCGfailure is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "enable":Z
    .end local p3    # "T1":I
    .end local p4    # "P1":I
    .end local p5    # "T2":I
    .end local p6    # "clientId":I
    throw v2
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_38

    .line 1267
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "enable":Z
    .restart local p3    # "T1":I
    .restart local p4    # "P1":I
    .restart local p5    # "T2":I
    .restart local p6    # "clientId":I
    :catchall_38
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1268
    throw v1
.end method

.method public blacklist get4x4MimoEnabled(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1272
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1274
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1275
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1276
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1277
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xa

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1278
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1283
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1284
    nop

    .line 1285
    return-void

    .line 1279
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method get4x4MimoEnabled is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1283
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1284
    throw v1
.end method

.method public blacklist getAllBandMode(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1288
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1290
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1291
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1292
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1293
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xb

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1294
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1299
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1300
    nop

    .line 1301
    return-void

    .line 1295
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getAllBandMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1299
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1300
    throw v1
.end method

.method public blacklist getApcInfo(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1304
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1306
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1307
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1308
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1309
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xc

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1310
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1315
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1316
    nop

    .line 1317
    return-void

    .line 1311
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getApcInfo is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1315
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1316
    throw v1
.end method

.method public blacklist getAvailableNetworksWithAct(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1320
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1322
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1323
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1324
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1325
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xd

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1326
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1331
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1332
    nop

    .line 1333
    return-void

    .line 1327
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getAvailableNetworksWithAct is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1331
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1332
    throw v1
.end method

.method public blacklist getBandMode(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1336
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1338
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1339
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1340
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1341
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xe

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1342
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1347
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1348
    nop

    .line 1349
    return-void

    .line 1343
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getBandMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1347
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1348
    throw v1
.end method

.method public blacklist getBandPriorityList(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1352
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1354
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1355
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1356
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1357
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xf

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1358
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1363
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1364
    nop

    .line 1365
    return-void

    .line 1359
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getBandPriorityList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1363
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1364
    throw v1
.end method

.method public blacklist getCALinkCapabilityList(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "linkType"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1368
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1370
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1371
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1372
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1373
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1374
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x10

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1375
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1380
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1381
    nop

    .line 1382
    return-void

    .line 1376
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getCALinkCapabilityList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "linkType":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1380
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "linkType":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1381
    throw v1
.end method

.method public blacklist getCALinkEnableStatus(ILjava/lang/String;II)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "bandsCombo"    # Ljava/lang/String;
    .param p3, "linkType"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1385
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1387
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1388
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1389
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1390
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1391
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1392
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x11

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1393
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1398
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1399
    nop

    .line 1400
    return-void

    .line 1394
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getCALinkEnableStatus is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "bandsCombo":Ljava/lang/String;
    .end local p3    # "linkType":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1398
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "bandsCombo":Ljava/lang/String;
    .restart local p3    # "linkType":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1399
    throw v1
.end method

.method public blacklist getCaBandMode(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "primaryBandId"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1403
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1405
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1406
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1407
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1408
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1409
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x12

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1410
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1415
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1416
    nop

    .line 1417
    return-void

    .line 1411
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getCaBandMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "primaryBandId":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1415
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "primaryBandId":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1416
    throw v1
.end method

.method public blacklist getCampedFemtoCellInfo(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1420
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1422
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1423
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1424
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1425
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x13

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1426
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1431
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1432
    nop

    .line 1433
    return-void

    .line 1427
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getCampedFemtoCellInfo is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1431
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1432
    throw v1
.end method

.method public blacklist getCurrentPOLList(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1436
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1438
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1439
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1440
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1441
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x14

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1442
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1447
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1448
    nop

    .line 1449
    return-void

    .line 1443
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getCurrentPOLList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1447
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1448
    throw v1
.end method

.method public blacklist getDeactivateNrScgCommunication(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1452
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1454
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1455
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1456
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1457
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x15

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1458
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1463
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1464
    nop

    .line 1465
    return-void

    .line 1459
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getDeactivateNrScgCommunication is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1463
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1464
    throw v1
.end method

.method public blacklist getDisable2G(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1468
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1470
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1471
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1472
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1473
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x16

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1474
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1479
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1480
    nop

    .line 1481
    return-void

    .line 1475
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getDisable2G is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1479
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1480
    throw v1
.end method

.method public blacklist getFemtocellList(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1484
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1486
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1487
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1488
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1489
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x17

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1490
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1495
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1496
    nop

    .line 1497
    return-void

    .line 1491
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getFemtocellList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1495
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1496
    throw v1
.end method

.method public blacklist getIWlanRegistrationState(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1500
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1502
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1503
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1504
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1505
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x18

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1506
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1511
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1512
    nop

    .line 1513
    return-void

    .line 1507
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getIWlanRegistrationState is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1511
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1512
    throw v1
.end method

.method public blacklist getInterfaceDescriptor()Ljava/lang/String;
    .registers 2

    .line 1110
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized blacklist getInterfaceHash()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 2261
    :try_start_1
    const-string v0, "-1"

    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedHash:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 2262
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2263
    .local v0, "data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_42

    .line 2265
    .local v1, "reply":Landroid/os/Parcel;
    :try_start_17
    sget-object v2, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2266
    iget-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const v3, 0xfffffe

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 2267
    .local v2, "_status":Z
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2268
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedHash:Ljava/lang/String;
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_36

    .line 2270
    .end local v2    # "_status":Z
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2271
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2272
    goto :goto_3e

    .line 2270
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    :catchall_36
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2271
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2272
    throw v2

    .line 2274
    .end local v0    # "data":Landroid/os/Parcel;
    .end local v1    # "reply":Landroid/os/Parcel;
    :cond_3e
    :goto_3e
    iget-object v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedHash:Ljava/lang/String;
    :try_end_40
    .catchall {:try_start_2f .. :try_end_40} :catchall_42

    monitor-exit p0

    return-object v0

    .line 2260
    :catchall_42
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2244
    iget v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedVersion:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_38

    .line 2245
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2246
    .local v0, "data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2248
    .local v1, "reply":Landroid/os/Parcel;
    :try_start_11
    sget-object v2, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2249
    iget-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const v3, 0xffffff

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 2250
    .local v2, "_status":Z
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2251
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedVersion:I
    :try_end_29
    .catchall {:try_start_11 .. :try_end_29} :catchall_30

    .line 2253
    .end local v2    # "_status":Z
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2254
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2255
    goto :goto_38

    .line 2253
    :catchall_30
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2254
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2255
    throw v2

    .line 2257
    .end local v0    # "data":Landroid/os/Parcel;
    .end local v1    # "reply":Landroid/os/Parcel;
    :cond_38
    :goto_38
    iget v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mCachedVersion:I

    return v0
.end method

.method public blacklist getLte1xRttCellList(IZI)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "available"    # Z
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1516
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1518
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1519
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1520
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1521
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1522
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x19

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1523
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1528
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1529
    nop

    .line 1530
    return-void

    .line 1524
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getLte1xRttCellList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "available":Z
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1528
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "available":Z
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1529
    throw v1
.end method

.method public blacklist getLteBsrTimer(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1533
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1535
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1536
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1537
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1538
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1a

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1539
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1544
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1545
    nop

    .line 1546
    return-void

    .line 1540
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getLteBsrTimer is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1544
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1545
    throw v1
.end method

.method public blacklist getLteData(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1549
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1551
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1552
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1553
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1554
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1b

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1555
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1560
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1561
    nop

    .line 1562
    return-void

    .line 1556
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getLteData is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1560
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1561
    throw v1
.end method

.method public blacklist getLteRRCState(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1565
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1567
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1568
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1569
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1570
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1c

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1571
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1576
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1577
    nop

    .line 1578
    return-void

    .line 1572
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getLteRRCState is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1576
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1577
    throw v1
.end method

.method public blacklist getLteReleaseVersion(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1581
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1583
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1584
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1585
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1586
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1d

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1587
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1592
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1593
    nop

    .line 1594
    return-void

    .line 1588
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getLteReleaseVersion is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1592
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1593
    throw v1
.end method

.method public blacklist getLteScanDuration(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1597
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1599
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1600
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1601
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1602
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1e

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1603
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1608
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1609
    nop

    .line 1610
    return-void

    .line 1604
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getLteScanDuration is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1608
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1609
    throw v1
.end method

.method public blacklist getPOLCapability(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1613
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1615
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1616
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1617
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1618
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1f

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1619
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1624
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1625
    nop

    .line 1626
    return-void

    .line 1620
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getPOLCapability is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1624
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1625
    throw v1
.end method

.method public blacklist getPlmnNameFromSE13Table(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "mcc"    # I
    .param p3, "mnc"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1629
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1631
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1632
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1633
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1634
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1635
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1636
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x20

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1637
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1642
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1643
    nop

    .line 1644
    return-void

    .line 1638
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getPlmnNameFromSE13Table is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mcc":I
    .end local p3    # "mnc":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1642
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mcc":I
    .restart local p3    # "mnc":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1643
    throw v1
.end method

.method public blacklist getQamEnabled(IZI)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "ulOrDl"    # Z
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1647
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1649
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1650
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1651
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1652
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1653
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x21

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1654
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1659
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1660
    nop

    .line 1661
    return-void

    .line 1655
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getQamEnabled is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "ulOrDl":Z
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1659
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "ulOrDl":Z
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1660
    throw v1
.end method

.method public blacklist getRoamingEnable(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "phoneId"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1664
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1666
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1667
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1668
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1669
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1670
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x22

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1671
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1676
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1677
    nop

    .line 1678
    return-void

    .line 1672
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getRoamingEnable is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "phoneId":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1676
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "phoneId":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1677
    throw v1
.end method

.method public blacklist getSignalStrengthWithWcdmaEcio(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1681
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1683
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1684
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1685
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1686
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x23

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1687
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1692
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1693
    nop

    .line 1694
    return-void

    .line 1688
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getSignalStrengthWithWcdmaEcio is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1692
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1693
    throw v1
.end method

.method public blacklist getSmartRatSwitch(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1697
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1699
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1700
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1701
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1702
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1703
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x24

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1704
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1709
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1710
    nop

    .line 1711
    return-void

    .line 1705
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getSmartRatSwitch is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1709
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1710
    throw v1
.end method

.method public blacklist getSuggestedPlmnList(IIIII)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "rat"    # I
    .param p3, "num"    # I
    .param p4, "timer"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1714
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1716
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1717
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1718
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1719
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1720
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1721
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1722
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x25

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 1723
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 1728
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1729
    nop

    .line 1730
    return-void

    .line 1724
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getSuggestedPlmnList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "rat":I
    .end local p3    # "num":I
    .end local p4    # "timer":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 1728
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "rat":I
    .restart local p3    # "num":I
    .restart local p4    # "timer":I
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1729
    throw v1
.end method

.method public blacklist getTOEInfo(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1733
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1735
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1736
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1737
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1738
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x26

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1739
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1744
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1745
    nop

    .line 1746
    return-void

    .line 1740
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getTOEInfo is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1744
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1745
    throw v1
.end method

.method public blacklist getTm9Enabled(IZI)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "fddOrTdd"    # Z
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1749
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1751
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1752
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1753
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1754
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1755
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x27

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1756
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1761
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1762
    nop

    .line 1763
    return-void

    .line 1757
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getTm9Enabled is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "fddOrTdd":Z
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1761
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "fddOrTdd":Z
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1762
    throw v1
.end method

.method public blacklist queryFemtoCellSystemSelectionMode(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1766
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1768
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1769
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1770
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1771
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x28

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1772
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1777
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1778
    nop

    .line 1779
    return-void

    .line 1773
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method queryFemtoCellSystemSelectionMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1777
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1778
    throw v1
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2198
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2200
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2201
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x40

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_26

    .line 2202
    .local v1, "_status":Z
    if-eqz v1, :cond_1e

    .line 2207
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2208
    nop

    .line 2209
    return-void

    .line 2203
    .restart local v1    # "_status":Z
    :cond_1e
    :try_start_1e
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method responseAcknowledgementMtk is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    throw v2
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_26

    .line 2207
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    :catchall_26
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2208
    throw v1
.end method

.method public blacklist selectFemtocell(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "operatorNumeric"    # Ljava/lang/String;
    .param p3, "act"    # Ljava/lang/String;
    .param p4, "csgId"    # Ljava/lang/String;
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1782
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1784
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1785
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1786
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1787
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1788
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1789
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1790
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x29

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 1791
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 1796
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1797
    nop

    .line 1798
    return-void

    .line 1792
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method selectFemtocell is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "operatorNumeric":Ljava/lang/String;
    .end local p3    # "act":Ljava/lang/String;
    .end local p4    # "csgId":Ljava/lang/String;
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 1796
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "operatorNumeric":Ljava/lang/String;
    .restart local p3    # "act":Ljava/lang/String;
    .restart local p4    # "csgId":Ljava/lang/String;
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1797
    throw v1
.end method

.method public blacklist set4x4MimoEnabled(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "enabled_bitmask"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1801
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1803
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1804
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1805
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1806
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1807
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2a

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1808
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1813
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1814
    nop

    .line 1815
    return-void

    .line 1809
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method set4x4MimoEnabled is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "enabled_bitmask":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1813
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "enabled_bitmask":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1814
    throw v1
.end method

.method public blacklist setApcMode(IIIII)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "reportMode"    # I
    .param p4, "interval"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1818
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1820
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1821
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1822
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1823
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1824
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1825
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1826
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2b

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 1827
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 1832
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1833
    nop

    .line 1834
    return-void

    .line 1828
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setApcMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "reportMode":I
    .end local p4    # "interval":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 1832
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "reportMode":I
    .restart local p4    # "interval":I
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1833
    throw v1
.end method

.method public blacklist setBandPriorityList(I[II)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "bandPriList"    # [I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1837
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1839
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1840
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1841
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 1842
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1843
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2c

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1844
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1849
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1850
    nop

    .line 1851
    return-void

    .line 1845
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setBandPriorityList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "bandPriList":[I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1849
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "bandPriList":[I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1850
    throw v1
.end method

.method public blacklist setBgsrchDeltaSleepTimer(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "sleepDuration"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1854
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1856
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1857
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1858
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1859
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1860
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2d

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1861
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1866
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1867
    nop

    .line 1868
    return-void

    .line 1862
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setBgsrchDeltaSleepTimer is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "sleepDuration":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1866
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "sleepDuration":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1867
    throw v1
.end method

.method public blacklist setCALinkEnableStatus(IZLjava/lang/String;II)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "status"    # Z
    .param p3, "bandsCombo"    # Ljava/lang/String;
    .param p4, "linkType"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1871
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1873
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1874
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1875
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1876
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1877
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1878
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1879
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2e

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 1880
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 1885
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1886
    nop

    .line 1887
    return-void

    .line 1881
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setCALinkEnableStatus is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "status":Z
    .end local p3    # "bandsCombo":Ljava/lang/String;
    .end local p4    # "linkType":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 1885
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "status":Z
    .restart local p3    # "bandsCombo":Ljava/lang/String;
    .restart local p4    # "linkType":I
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1886
    throw v1
.end method

.method public blacklist setCarrierAggregationMode(IIIII)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "option"    # I
    .param p4, "linkType"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1216
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1218
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1219
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1220
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1221
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1222
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1223
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1224
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x7

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_34

    .line 1225
    .local v1, "_status":Z
    if-eqz v1, :cond_2c

    .line 1230
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1231
    nop

    .line 1232
    return-void

    .line 1226
    .restart local v1    # "_status":Z
    :cond_2c
    :try_start_2c
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setCarrierAggregationMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "option":I
    .end local p4    # "linkType":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_34

    .line 1230
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "option":I
    .restart local p4    # "linkType":I
    .restart local p5    # "clientId":I
    :catchall_34
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1231
    throw v1
.end method

.method public blacklist setDisable2G(IZI)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "mode"    # Z
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1890
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1892
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1893
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1894
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1895
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1896
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2f

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1897
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1902
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1903
    nop

    .line 1904
    return-void

    .line 1898
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setDisable2G is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":Z
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1902
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":Z
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1903
    throw v1
.end method

.method public blacklist setFemtoCellSystemSelectionMode(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1907
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1909
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1910
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1911
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1912
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1913
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x30

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1914
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1919
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1920
    nop

    .line 1921
    return-void

    .line 1915
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setFemtoCellSystemSelectionMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1919
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1920
    throw v1
.end method

.method public blacklist setLteBandEnableStatus(IIZI)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "bandId"    # I
    .param p3, "status"    # Z
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1924
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1926
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1927
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1928
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1929
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1930
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1931
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x31

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1932
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1937
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1938
    nop

    .line 1939
    return-void

    .line 1933
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setLteBandEnableStatus is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "bandId":I
    .end local p3    # "status":Z
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1937
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "bandId":I
    .restart local p3    # "status":Z
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1938
    throw v1
.end method

.method public blacklist setLteBsrTimer(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "timer"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1942
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1944
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1945
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1946
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1947
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1948
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x32

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1949
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1954
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1955
    nop

    .line 1956
    return-void

    .line 1950
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setLteBsrTimer is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "timer":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1954
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "timer":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1955
    throw v1
.end method

.method public blacklist setLteReleaseVersion(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1959
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1961
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1962
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1963
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1964
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1965
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x33

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1966
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1971
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1972
    nop

    .line 1973
    return-void

    .line 1967
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setLteReleaseVersion is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1971
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1972
    throw v1
.end method

.method public blacklist setLteScanDuration(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "duration"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1976
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1978
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1979
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1980
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1981
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1982
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x34

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1983
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1988
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1989
    nop

    .line 1990
    return-void

    .line 1984
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setLteScanDuration is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "duration":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1988
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "duration":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1989
    throw v1
.end method

.method public blacklist setNROption(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "option"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1993
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1995
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1996
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1997
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1998
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1999
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x35

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 2000
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 2005
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2006
    nop

    .line 2007
    return-void

    .line 2001
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setNROption is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "option":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 2005
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "option":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2006
    throw v1
.end method

.method public blacklist setNetworkSelectionModeManualWithAct(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "operatorNumeric"    # Ljava/lang/String;
    .param p3, "act"    # Ljava/lang/String;
    .param p4, "mode"    # Ljava/lang/String;
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2010
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2012
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2013
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2014
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2015
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2016
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2017
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 2018
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x36

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 2019
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 2024
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2025
    nop

    .line 2026
    return-void

    .line 2020
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setNetworkSelectionModeManualWithAct is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "operatorNumeric":Ljava/lang/String;
    .end local p3    # "act":Ljava/lang/String;
    .end local p4    # "mode":Ljava/lang/String;
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 2024
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "operatorNumeric":Ljava/lang/String;
    .restart local p3    # "act":Ljava/lang/String;
    .restart local p4    # "mode":Ljava/lang/String;
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2025
    throw v1
.end method

.method public blacklist setNrBandMode(I[I[I[I[II)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "saEnable"    # [I
    .param p3, "saDisable"    # [I
    .param p4, "nsaEnable"    # [I
    .param p5, "nsaDisable"    # [I
    .param p6, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2029
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2031
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2032
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2033
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2034
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2035
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2036
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2037
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 2038
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x37

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_38

    .line 2039
    .local v1, "_status":Z
    if-eqz v1, :cond_30

    .line 2044
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2045
    nop

    .line 2046
    return-void

    .line 2040
    .restart local v1    # "_status":Z
    :cond_30
    :try_start_30
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setNrBandMode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "saEnable":[I
    .end local p3    # "saDisable":[I
    .end local p4    # "nsaEnable":[I
    .end local p5    # "nsaDisable":[I
    .end local p6    # "clientId":I
    throw v2
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_38

    .line 2044
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "saEnable":[I
    .restart local p3    # "saDisable":[I
    .restart local p4    # "nsaEnable":[I
    .restart local p5    # "nsaDisable":[I
    .restart local p6    # "clientId":I
    :catchall_38
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2045
    throw v1
.end method

.method public blacklist setPOLEntry(IILjava/lang/String;II)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "index"    # I
    .param p3, "numeric"    # Ljava/lang/String;
    .param p4, "nAct"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2049
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2051
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2052
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2053
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2054
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2055
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2056
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 2057
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x38

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 2058
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 2063
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2064
    nop

    .line 2065
    return-void

    .line 2059
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setPOLEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "index":I
    .end local p3    # "numeric":Ljava/lang/String;
    .end local p4    # "nAct":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 2063
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "index":I
    .restart local p3    # "numeric":Ljava/lang/String;
    .restart local p4    # "nAct":I
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2064
    throw v1
.end method

.method public blacklist setQamEnabled(IZZI)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "ulOrDl"    # Z
    .param p3, "enabled"    # Z
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2068
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2070
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2071
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2072
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2073
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2074
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2075
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x39

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 2076
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 2081
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2082
    nop

    .line 2083
    return-void

    .line 2077
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setQamEnabled is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "ulOrDl":Z
    .end local p3    # "enabled":Z
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 2081
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "ulOrDl":Z
    .restart local p3    # "enabled":Z
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2082
    throw v1
.end method

.method public blacklist setResponseFunctionsMtk(Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;)V
    .registers 8
    .param p1, "radioResponse"    # Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;
    .param p2, "radioIndication"    # Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2212
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2214
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2215
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 2216
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 2217
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x41

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 2218
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 2223
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2224
    nop

    .line 2225
    return-void

    .line 2219
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setResponseFunctionsMtk is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;
    .end local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 2223
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;
    .restart local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2224
    throw v1
.end method

.method public blacklist setResponseFunctionsSmartRatSwitch(Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;)V
    .registers 8
    .param p1, "radioResponse"    # Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;
    .param p2, "radioIndication"    # Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2228
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2230
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2231
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 2232
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 2233
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x42

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 2234
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 2239
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2240
    nop

    .line 2241
    return-void

    .line 2235
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setResponseFunctionsSmartRatSwitch is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;
    .end local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 2239
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;
    .restart local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2240
    throw v1
.end method

.method public blacklist setRoamingEnable(I[II)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "config"    # [I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2181
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2183
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2184
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2185
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2186
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2187
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x3f

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 2188
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 2193
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2194
    nop

    .line 2195
    return-void

    .line 2189
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setRoamingEnable is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "config":[I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 2193
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "config":[I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2194
    throw v1
.end method

.method public blacklist setSearchRat(I[II)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "rat"    # [I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2086
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2088
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2089
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2090
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2091
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2092
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x3a

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 2093
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 2098
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2099
    nop

    .line 2100
    return-void

    .line 2094
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setSearchRat is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "rat":[I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 2098
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "rat":[I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2099
    throw v1
.end method

.method public blacklist setSearchStoredFreqInfo(IIII[II)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "operation"    # I
    .param p3, "plmn_id"    # I
    .param p4, "rat"    # I
    .param p5, "freq"    # [I
    .param p6, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2103
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2105
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2106
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2107
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2108
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2109
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2110
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2111
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 2112
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x3b

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_38

    .line 2113
    .local v1, "_status":Z
    if-eqz v1, :cond_30

    .line 2118
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2119
    nop

    .line 2120
    return-void

    .line 2114
    .restart local v1    # "_status":Z
    :cond_30
    :try_start_30
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setSearchStoredFreqInfo is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "operation":I
    .end local p3    # "plmn_id":I
    .end local p4    # "rat":I
    .end local p5    # "freq":[I
    .end local p6    # "clientId":I
    throw v2
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_38

    .line 2118
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "operation":I
    .restart local p3    # "plmn_id":I
    .restart local p4    # "rat":I
    .restart local p5    # "freq":[I
    .restart local p6    # "clientId":I
    :catchall_38
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2119
    throw v1
.end method

.method public blacklist setServiceStateToModem(IIIIIIII)V
    .registers 14
    .param p1, "serial"    # I
    .param p2, "voiceRegState"    # I
    .param p3, "dataRegState"    # I
    .param p4, "voiceRoamingType"    # I
    .param p5, "dataRoamingType"    # I
    .param p6, "rilVoiceRegState"    # I
    .param p7, "rilDataRegState"    # I
    .param p8, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2123
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2125
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2126
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2127
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2128
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2129
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2130
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 2131
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 2132
    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeInt(I)V

    .line 2133
    invoke-virtual {v0, p8}, Landroid/os/Parcel;->writeInt(I)V

    .line 2134
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x3c

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_3e

    .line 2135
    .local v1, "_status":Z
    if-eqz v1, :cond_36

    .line 2140
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2141
    nop

    .line 2142
    return-void

    .line 2136
    .restart local v1    # "_status":Z
    :cond_36
    :try_start_36
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setServiceStateToModem is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "voiceRegState":I
    .end local p3    # "dataRegState":I
    .end local p4    # "voiceRoamingType":I
    .end local p5    # "dataRoamingType":I
    .end local p6    # "rilVoiceRegState":I
    .end local p7    # "rilDataRegState":I
    .end local p8    # "clientId":I
    throw v2
    :try_end_3e
    .catchall {:try_start_36 .. :try_end_3e} :catchall_3e

    .line 2140
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "voiceRegState":I
    .restart local p3    # "dataRegState":I
    .restart local p4    # "voiceRoamingType":I
    .restart local p5    # "dataRoamingType":I
    .restart local p6    # "rilVoiceRegState":I
    .restart local p7    # "rilDataRegState":I
    .restart local p8    # "clientId":I
    :catchall_3e
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2141
    throw v1
.end method

.method public blacklist setTm9Enabled(IZZI)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "fddOrTdd"    # Z
    .param p3, "enabled"    # Z
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2145
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2147
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2148
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2149
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2150
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2151
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2152
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x3d

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 2153
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 2158
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2159
    nop

    .line 2160
    return-void

    .line 2154
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setTm9Enabled is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "fddOrTdd":Z
    .end local p3    # "enabled":Z
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 2158
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "fddOrTdd":Z
    .restart local p3    # "enabled":Z
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2159
    throw v1
.end method

.method public blacklist smartRatSwitch(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "rat"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2163
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2165
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2166
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2167
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2168
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2169
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2170
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x3e

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 2171
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 2176
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2177
    nop

    .line 2178
    return-void

    .line 2172
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method smartRatSwitch is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "rat":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 2176
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "rat":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2177
    throw v1
.end method
