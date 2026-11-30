.class Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;
.super Ljava/lang/Object;
.source "IMotoDevicePolicyManagerService.java"

# interfaces
.implements Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# instance fields
.field private blacklist mRemote:Landroid/os/IBinder;


# direct methods
.method constructor blacklist <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 3516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3517
    iput-object p1, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public whitelist addFoldersToAppTray([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6889
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6890
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6892
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6893
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 6894
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xce

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6895
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6898
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6899
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6898
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6899
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6900
    throw p0
.end method

.method public whitelist applySimPinLockPolicy(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4319
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4320
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4323
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4324
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4325
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x31

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4326
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4327
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 4330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 4330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4332
    throw p0
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 3521
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object p0
.end method

.method public whitelist canStopService(Landroid/content/pm/ApplicationInfo;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6149
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6150
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6153
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6154
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6155
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6156
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa1

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6157
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6158
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 6161
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6162
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 6161
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6162
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6163
    throw p0
.end method

.method public whitelist clearLicensedPackageName()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3642
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3643
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3645
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3646
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3647
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 3650
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3651
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 3650
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3651
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3652
    throw p0
.end method

.method public whitelist createMotoAdminSupportIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3738
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3739
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3742
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3743
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3744
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xe

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3745
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3746
    sget-object p0, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    .line 3749
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3750
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2e
    move-exception p0

    .line 3749
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3750
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3751
    throw p0
.end method

.method public whitelist deleteLauncherItems([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4337
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4338
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4340
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4341
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 4342
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x32

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4343
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4346
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4347
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4346
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4347
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4348
    throw p0
.end method

.method public whitelist deleteLauncherItemsByCustomization([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4352
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4353
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4355
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4356
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 4357
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x33

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4358
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4361
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4362
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4361
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4362
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4363
    throw p0
.end method

.method public whitelist disableMacAddressRandomization([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5899
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5900
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5902
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5903
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 5904
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x92

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5905
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5908
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5909
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5908
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5909
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5910
    throw p0
.end method

.method public whitelist disableSimCards(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6036
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6037
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6039
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6040
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6041
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x9a

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6042
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6045
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6046
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6045
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6046
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6047
    throw p0
.end method

.method public whitelist disallowClearCacheForPackages(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6183
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6184
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6186
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6187
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6188
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa3

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6189
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6192
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6193
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6192
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6193
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6194
    throw p0
.end method

.method public whitelist disallowClearDataForPackages(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6168
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6169
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6171
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6172
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6173
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa2

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6174
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6177
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6178
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6177
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6178
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6179
    throw p0
.end method

.method public whitelist disallowDeviceSettingsChange(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4937
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4938
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4940
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4941
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4942
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x57

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4943
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4946
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4947
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4946
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4947
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4948
    throw p0
.end method

.method public whitelist disallowLockScreenCustomization(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5551
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5552
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5554
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5555
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5556
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x7d

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5557
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5560
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5561
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5560
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5561
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5562
    throw p0
.end method

.method public whitelist disallowQuickSettingsOnLockScreen(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5583
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5584
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5586
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5587
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5588
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x7f

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5589
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5592
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5593
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5592
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5593
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5594
    throw p0
.end method

.method public whitelist disallowRecentApps(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6844
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6845
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6847
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6848
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6849
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xcb

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6850
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6853
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6854
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6853
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6854
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6855
    throw p0
.end method

.method public whitelist doEnterpriseDoublePressAction()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4626
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4627
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4629
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4630
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x44

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4631
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 4634
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4635
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 4634
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4635
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4636
    throw p0
.end method

.method public whitelist doEnterpriseDoublePressRedKeyAction()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5229
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5230
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5232
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5233
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x69

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5234
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 5237
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5238
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 5237
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5238
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5239
    throw p0
.end method

.method public whitelist doEnterpriseLongPressAction()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4640
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4641
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4643
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4644
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x45

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4645
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 4648
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4649
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 4648
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4649
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4650
    throw p0
.end method

.method public whitelist doEnterpriseLongPressRedKeyAction()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5215
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5216
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5218
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5219
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x68

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5220
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 5223
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5224
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 5223
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5224
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5225
    throw p0
.end method

.method public whitelist doEnterpriseSideKeyAction()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4654
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4655
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4657
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4658
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x46

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4659
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 4662
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4663
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 4662
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4663
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4664
    throw p0
.end method

.method public whitelist doEnterpriseSinglePressRedKeyAction()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5201
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5202
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5204
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5205
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x67

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5206
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 5209
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5210
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 5209
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5210
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5211
    throw p0
.end method

.method public whitelist enforceLicense(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3612
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3613
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3615
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3616
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 3617
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x6

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3618
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_25

    .line 3621
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3622
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    .line 3621
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3622
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3623
    throw p0
.end method

.method public whitelist enroll(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3597
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3598
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3600
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3601
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3602
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x5

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3603
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_25

    .line 3606
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3607
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    .line 3606
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3607
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3608
    throw p0
.end method

.method public whitelist getAutoRotationPolicyType()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6494
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6495
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6498
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6499
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xb6

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6500
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6501
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6504
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6505
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6504
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6505
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6506
    throw p0
.end method

.method public whitelist getBlockedBtProfiles()[I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4494
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4495
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4498
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4499
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x3c

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4500
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4501
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4504
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4505
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4504
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4505
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4506
    throw p0
.end method

.method public whitelist getBrightnessLevel()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5453
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5454
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5457
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5458
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x77

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5459
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5460
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5463
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5464
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5463
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5464
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5465
    throw p0
.end method

.method public whitelist getBrightnessPriority()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5436
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5437
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5440
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5441
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x76

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5442
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5443
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5446
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5447
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5446
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5447
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5448
    throw p0
.end method

.method public whitelist getChargingControl(I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5712
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5713
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5716
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5717
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5718
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x87

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5719
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5720
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 5723
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5724
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 5723
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5724
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5725
    throw p0
.end method

.method public whitelist getCustomShutdownLogoFilePath()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4609
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4610
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4613
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4614
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x43

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4615
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4616
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4619
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4620
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4619
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4620
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4621
    throw p0
.end method

.method public whitelist getFDRPreventionState()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3656
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3657
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3660
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3661
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3662
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3663
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3666
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3667
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3666
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3667
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3668
    throw p0
.end method

.method public whitelist getFOTAPreventionState()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3949
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3950
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3953
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3954
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x1b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3955
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3956
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3959
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3960
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3959
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3960
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3961
    throw p0
.end method

.method public whitelist getGlobalProxyType()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5054
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5055
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5058
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5059
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x5e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5060
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5061
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5064
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5065
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5064
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5065
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5066
    throw p0
.end method

.method public whitelist getInterceptionIntentIfHasRestriction(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6826
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6827
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6830
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6831
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6832
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xca

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6833
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6834
    sget-object p0, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    .line 6837
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6838
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2e
    move-exception p0

    .line 6837
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6838
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6839
    throw p0
.end method

.method public blacklist getInterfaceDescriptor()Ljava/lang/String;
    .registers 1

    .line 3525
    const-string p0, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    return-object p0
.end method

.method public whitelist getLockScreenFeatureCustomizationStatus(I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5631
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5632
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5635
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5636
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5637
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x82

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5638
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5639
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 5642
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5643
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 5642
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5643
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5644
    throw p0
.end method

.method public whitelist getLongPressPowerKeyCustomAction()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6955
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6956
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6959
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6960
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xd2

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6961
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6962
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6965
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6966
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 6965
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6966
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6967
    throw p0
.end method

.method public whitelist getMajor()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3546
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3547
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3550
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3551
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3552
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3553
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3556
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3557
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_26
    move-exception p0

    .line 3556
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3557
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3558
    throw p0
.end method

.method public whitelist getMinor()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3563
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3564
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3567
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3568
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3569
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3570
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3573
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3574
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_26
    move-exception p0

    .line 3573
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3574
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3575
    throw p0
.end method

.method public whitelist getNFCState()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3688
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3689
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3692
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3693
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3694
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3695
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3698
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3699
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3698
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3699
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3700
    throw p0
.end method

.method public whitelist getNonBatteryOptimizedAppList()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3915
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3916
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3919
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3920
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x19

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3921
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3922
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3925
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3926
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3925
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3926
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3927
    throw p0
.end method

.method public whitelist getPersonalProfileTabName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6300
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6301
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6304
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6305
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xaa

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6306
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6307
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6310
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6311
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 6310
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6311
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6312
    throw p0
.end method

.method public whitelist getPoliciesAnalyticsValue()Landroid/os/Bundle;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6904
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6905
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6908
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6909
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xcf

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6910
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6911
    sget-object p0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Bundle;
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_2b

    .line 6914
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6915
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2b
    move-exception p0

    .line 6914
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6915
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6916
    throw p0
.end method

.method public whitelist getProvisioningType()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4199
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4200
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4203
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4204
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x2a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4205
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4206
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4209
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4210
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4209
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4210
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4211
    throw p0
.end method

.method public whitelist getQuickSettingsTilesListToBeHidden()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4869
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4870
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4873
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4874
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x53

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4875
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4876
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4879
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4880
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4879
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4880
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4881
    throw p0
.end method

.method public whitelist getQuickSettingsTilesListToBeShown()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4886
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4887
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4890
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4891
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x54

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4892
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4893
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4896
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4897
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4896
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4897
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4898
    throw p0
.end method

.method public whitelist getReadyForScreenTimeout()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3996
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3997
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4000
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4001
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x1e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4002
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4003
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4006
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4007
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4006
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4007
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4008
    throw p0
.end method

.method public whitelist getRestriction(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4247
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4248
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4251
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4252
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4253
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2d

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4254
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4255
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 4258
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4259
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 4258
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4259
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4260
    throw p0
.end method

.method public whitelist getRevision()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3580
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3581
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3584
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3585
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3586
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3587
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3590
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3591
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_26
    move-exception p0

    .line 3590
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3591
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3592
    throw p0
.end method

.method public whitelist getSerialNumber()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5799
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5800
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5803
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5804
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x8c

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5805
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5806
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5809
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5810
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5809
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5810
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5811
    throw p0
.end method

.method public whitelist getSettingsString(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5932
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5933
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5936
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5937
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5938
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x94

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5939
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5940
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 5943
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5944
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    .line 5943
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5944
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5945
    throw p0
.end method

.method public whitelist getThinkshieldMobileVersion()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4182
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4183
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4186
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4187
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x29

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4188
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4189
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4192
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4193
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4192
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4193
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4194
    throw p0
.end method

.method public whitelist getVersion()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3529
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3530
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3533
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3534
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3535
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3536
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3539
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3540
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_26
    move-exception p0

    .line 3539
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3540
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3541
    throw p0
.end method

.method public whitelist getWorkProfileTabName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6317
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6318
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6321
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6322
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xab

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6323
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6324
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6327
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6328
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 6327
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6328
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6329
    throw p0
.end method

.method public whitelist hasUserRestriction(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3720
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3721
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3724
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3725
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3726
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xd

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3727
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3728
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 3731
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3732
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 3731
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3732
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3733
    throw p0
.end method

.method public whitelist injectKeyEvent(II)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4109
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4110
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4113
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4114
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4115
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4116
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x25

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4117
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4118
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 4121
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4122
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 4121
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4122
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4123
    throw p0
.end method

.method public whitelist injectKeyInput(Landroid/view/KeyEvent;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4128
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4129
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4132
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4133
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 4134
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x26

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4135
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4136
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 4139
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4140
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 4139
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4140
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4141
    throw p0
.end method

.method public whitelist injectKeyMotion(Landroid/view/MotionEvent;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4146
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4147
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4150
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4151
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 4152
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x27

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4153
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4154
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 4157
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4158
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 4157
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4158
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4159
    throw p0
.end method

.method public whitelist isAirplaneModeDisallowed()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5120
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5121
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5124
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5125
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x62

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5126
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5127
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5130
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5131
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5130
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5131
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5132
    throw p0
.end method

.method public whitelist isAllFilesAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6594
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6595
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6598
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6599
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6600
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6601
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xbc

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6602
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6603
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 6606
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6607
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 6606
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6607
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6608
    throw p0
.end method

.method public whitelist isApnPolicyEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4557
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4558
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4561
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4562
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x40

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4563
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4564
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4567
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4568
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4567
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4568
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4569
    throw p0
.end method

.method public whitelist isAutoBootOnChargeEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6445
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6446
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6449
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6450
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xb3

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6451
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6452
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6455
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6456
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6455
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6456
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6457
    throw p0
.end method

.method public whitelist isAutoPowerOffEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6413
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6414
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6417
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6418
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xb1

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6419
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6420
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6423
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6424
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6423
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6424
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6425
    throw p0
.end method

.method public whitelist isAutoRotationPolicyEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6477
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6478
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6481
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6482
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xb5

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6483
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6484
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6487
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6488
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6487
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6488
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6489
    throw p0
.end method

.method public whitelist isBatterySaverDisallowed()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4834
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4835
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4838
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4839
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x51

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4840
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4841
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4844
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4845
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4844
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4845
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4846
    throw p0
.end method

.method public whitelist isBrightnessUserRestricted()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5419
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5420
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5423
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5424
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x75

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5425
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5426
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5429
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5430
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5429
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5430
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5431
    throw p0
.end method

.method public whitelist isDeviceAdminPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4984
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4985
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4988
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4989
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x5a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4990
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4991
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4994
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4995
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4994
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4995
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4996
    throw p0
.end method

.method public whitelist isDeviceAdminPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5001
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5002
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5005
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5006
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5007
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5008
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5b

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5009
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5010
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 5013
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5014
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 5013
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5014
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5015
    throw p0
.end method

.method public whitelist isDeviceSettingsChangeDisabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4952
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4953
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4956
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4957
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x58

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4958
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4959
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4962
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4963
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4962
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4963
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4964
    throw p0
.end method

.method public whitelist isDisableWifiQRCodeSharingEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6083
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6084
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6087
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6088
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x9d

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6089
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6090
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6093
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6094
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6093
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6094
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6095
    throw p0
.end method

.method public whitelist isDisallowedQuickSettingsOnLockScreen()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5598
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5599
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5602
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5603
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x80

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5604
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5605
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5608
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5609
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5608
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5609
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5610
    throw p0
.end method

.method public whitelist isDisplayAlwaysOnWhileChargingPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6681
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6682
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6685
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6686
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xc1

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6687
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6688
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6691
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6692
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6691
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6692
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6693
    throw p0
.end method

.method public whitelist isDisplayOverTheOtherAppsPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5863
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5864
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5867
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5868
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x90

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5869
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5870
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5873
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5874
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5873
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5874
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5875
    throw p0
.end method

.method public whitelist isDisplayOverTheOtherAppsPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5880
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5881
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5884
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5885
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5886
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5887
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x91

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5888
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5889
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 5892
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5893
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 5892
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5893
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5894
    throw p0
.end method

.method public whitelist isDndControlUserRestricted()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5519
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5520
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5523
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5524
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x7b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5525
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5526
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5529
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5530
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5529
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5530
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5531
    throw p0
.end method

.method public whitelist isEmergencyDialerDisabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3851
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3852
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3855
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3856
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x15

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3857
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3858
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3861
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3862
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3861
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3862
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3863
    throw p0
.end method

.method public whitelist isEsimOneProfileEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6649
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6650
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6653
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6654
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xbf

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6655
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6656
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6659
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6660
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6659
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6660
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6661
    throw p0
.end method

.method public whitelist isEsimOnlyEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6349
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6350
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6353
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6354
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xad

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6355
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6356
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6359
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6360
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6359
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6360
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6361
    throw p0
.end method

.method public whitelist isEsimOnlyRestrictionEnabledForSlot(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6366
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6367
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6370
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6371
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 6372
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xae

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6373
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6374
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 6377
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6378
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 6377
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6378
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6379
    throw p0
.end method

.method public whitelist isFdrOnCopePolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5679
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5680
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5683
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5684
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x85

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5685
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5686
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5689
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5690
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5689
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5690
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5691
    throw p0
.end method

.method public whitelist isFotaAutoUpdateOverAnyDataNetworkEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4060
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4061
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4064
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4065
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x22

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4066
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4067
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4070
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4071
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4070
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4071
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4072
    throw p0
.end method

.method public whitelist isHotspotSecurityPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5354
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5355
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5358
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5359
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x71

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5360
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5361
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5364
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5365
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5364
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5365
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5366
    throw p0
.end method

.method public whitelist isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5914
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5915
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5918
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5919
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5920
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x93

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5921
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5922
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 5925
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5926
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 5925
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5926
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5927
    throw p0
.end method

.method public whitelist isMobileDataAlwaysOffEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4768
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4769
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4772
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4773
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4d

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4774
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4775
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4778
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4779
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4778
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4779
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4780
    throw p0
.end method

.method public whitelist isMobileDataAlwaysOnEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4751
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4752
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4755
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4756
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4c

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4757
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4758
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4761
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4762
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4761
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4762
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4763
    throw p0
.end method

.method public whitelist isMobileDataRestrictionEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4717
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4718
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4721
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4722
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4723
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4724
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4727
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4728
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4727
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4728
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4729
    throw p0
.end method

.method public whitelist isMobileDataSecurityPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5290
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5291
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5294
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5295
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x6d

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5296
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5297
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5300
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5301
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5300
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5301
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5302
    throw p0
.end method

.method public whitelist isModifySystemSettingsPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6526
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6527
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6530
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6531
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6532
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6533
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xb8

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6534
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6535
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 6538
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6539
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 6538
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6539
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6540
    throw p0
.end method

.method public whitelist isOtaUpdateDisabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4028
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4029
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4032
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4033
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x20

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4034
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4035
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4038
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4039
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4038
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4039
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4040
    throw p0
.end method

.method public whitelist isPermissionStateLockedForPackage(IILjava/lang/String;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6613
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6614
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6617
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6618
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 6619
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6620
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6621
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 6622
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xbd

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6623
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6624
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_2c
    .catchall {:try_start_c .. :try_end_2c} :catchall_33

    .line 6627
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6628
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_33
    move-exception p0

    .line 6627
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6628
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6629
    throw p0
.end method

.method public whitelist isPersonalProfileTabNameEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6266
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6267
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6270
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6271
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xa8

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6272
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6273
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6276
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6277
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6276
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6277
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6278
    throw p0
.end method

.method public whitelist isPhishingDetectionEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5831
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5832
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5835
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5836
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x8e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5837
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5838
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5841
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5842
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5841
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5842
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5843
    throw p0
.end method

.method public whitelist isPinScramblePolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5152
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5153
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5156
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5157
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5158
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5159
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5162
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5163
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5162
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5163
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5164
    throw p0
.end method

.method public whitelist isPlayAllSoundsOnSpeakerEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6743
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6744
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6747
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6748
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xc5

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6749
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6750
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6753
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6754
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6753
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6754
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6755
    throw p0
.end method

.method public whitelist isPowerOffDisabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3819
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3820
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3823
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3824
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x13

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3825
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3826
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3829
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3830
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3829
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3830
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3831
    throw p0
.end method

.method public whitelist isProtectedLockScreenPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5184
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5185
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5188
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5189
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x66

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5190
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5191
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5194
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5195
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5194
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5195
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5196
    throw p0
.end method

.method public whitelist isProtectedPackage(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5086
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5087
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5090
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5091
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5092
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5093
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x60

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5094
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5095
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 5098
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5099
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 5098
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5099
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5100
    throw p0
.end method

.method public whitelist isQuickSettingsAllowUserEditEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4920
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4921
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4924
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4925
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x56

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4926
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4927
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4930
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4931
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4930
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4931
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4932
    throw p0
.end method

.method public whitelist isQuickSettingsTilesPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4903
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4904
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4907
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4908
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x55

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4909
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4910
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4913
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4914
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4913
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4914
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4915
    throw p0
.end method

.method public whitelist isReadyForSupported()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5730
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5731
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5734
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5735
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x88

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5736
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5737
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5740
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5741
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5740
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5741
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5742
    throw p0
.end method

.method public whitelist isRedKeyDisabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5258
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5259
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5262
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5263
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x6b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5264
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5265
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5268
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5269
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5268
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5269
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5270
    throw p0
.end method

.method public whitelist isSafeModeDisabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3883
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3884
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3887
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3888
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x17

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3889
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3890
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3893
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3894
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3893
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3894
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3895
    throw p0
.end method

.method public whitelist isSecureHardware()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5782
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5783
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5786
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5787
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x8b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5788
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5789
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5792
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5793
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5792
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5793
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5794
    throw p0
.end method

.method public whitelist isSimCardsRestrictionEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6051
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6052
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6055
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6056
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x9b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6057
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6058
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6061
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6062
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6061
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6062
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6063
    throw p0
.end method

.method public whitelist isSimDisableForSlot(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6775
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6776
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6779
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6780
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 6781
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc7

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6782
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6783
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 6786
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6787
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 6786
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6787
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6788
    throw p0
.end method

.method public whitelist isSoundControlUserRestricted()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5485
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5486
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5489
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5490
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x79

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5491
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5492
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5495
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5496
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5495
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5496
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5497
    throw p0
.end method

.method public whitelist isSubscriptionLockedByEnterprise(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6793
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6794
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6797
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6798
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 6799
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc8

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6800
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6801
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 6804
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6805
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 6804
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6805
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6806
    throw p0
.end method

.method public whitelist isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6921
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6922
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6925
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6926
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 6927
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6928
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xd0

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6929
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6930
    invoke-virtual {v1}, Landroid/os/Parcel;->createBooleanArray()[Z

    move-result-object p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 6933
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6934
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2d
    move-exception p0

    .line 6933
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6934
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6935
    throw p0
.end method

.method public whitelist isUnderSingleSimSlotPolicy()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4444
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4445
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4448
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4449
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x39

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4450
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4451
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4454
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4455
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4454
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4455
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4456
    throw p0
.end method

.method public whitelist isUnderSingleSimSlotPolicyForSlot(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4461
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4462
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4465
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4466
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4467
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3a

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4468
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4469
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 4472
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4473
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 4472
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4473
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4474
    throw p0
.end method

.method public whitelist isUnsecureNetworksAllowed()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3787
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3788
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3791
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3792
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3793
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3794
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3797
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3798
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3797
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3798
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3799
    throw p0
.end method

.method public whitelist isUsageAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6560
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6561
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6564
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6565
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6566
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6567
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xba

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6568
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6569
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 6572
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6573
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 6572
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6573
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6574
    throw p0
.end method

.method public whitelist isUserDisallowedToChangeLockScreen()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5566
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5567
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5570
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5571
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x7e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5572
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5573
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5576
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5577
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5576
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5577
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5578
    throw p0
.end method

.method public whitelist isUserDisallowedToClearCache(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6198
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6199
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6202
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6203
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6204
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6205
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa4

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6206
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6207
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 6210
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6211
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 6210
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6211
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6212
    throw p0
.end method

.method public whitelist isUserDisallowedToClearData(Ljava/lang/String;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6217
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6218
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6221
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6222
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6223
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 6224
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa5

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6225
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6226
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 6229
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6230
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 6229
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6230
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6231
    throw p0
.end method

.method public whitelist isVibrationControlUserRestricted()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5502
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5503
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5506
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5507
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x7a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5508
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5509
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5512
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5513
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5512
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5513
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5514
    throw p0
.end method

.method public whitelist isWifiAlwaysOffEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4802
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4803
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4806
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4807
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4f

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4808
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4809
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4812
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4813
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4812
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4813
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4814
    throw p0
.end method

.method public whitelist isWifiAlwaysOnEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4785
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4786
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4789
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4790
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4791
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4792
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4795
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4796
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4795
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4796
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4797
    throw p0
.end method

.method public whitelist isWifiBlocklistPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5387
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5388
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5391
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5392
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x73

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5393
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5394
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5397
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5398
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5397
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5398
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5399
    throw p0
.end method

.method public whitelist isWifiRestrictionEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4734
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4735
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4738
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4739
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4740
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4741
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4744
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4745
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4744
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4745
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4746
    throw p0
.end method

.method public whitelist isWifiSecurityPolicyEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5322
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5323
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5326
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5327
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x6f

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5328
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5329
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5332
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5333
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5332
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5333
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5334
    throw p0
.end method

.method public whitelist isWorkProfileTabNameEnforced()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6283
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6284
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6287
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6288
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xa9

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6289
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6290
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 6293
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6294
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 6293
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6294
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6295
    throw p0
.end method

.method public whitelist manageApps([Landroid/os/Bundle;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5969
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5970
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5972
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5973
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 5974
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5975
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x96

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5976
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5979
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5980
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5979
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5980
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5981
    throw p0
.end method

.method public whitelist putSettingsString(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5950
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5951
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5954
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5955
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5956
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5957
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x95

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5958
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5959
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 5962
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5963
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 5962
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5963
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5964
    throw p0
.end method

.method public whitelist remoteControlServiceBindCheck(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4164
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4165
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4168
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4169
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4170
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x28

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4171
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4172
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 4175
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4176
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 4175
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4176
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4177
    throw p0
.end method

.method public whitelist removePreloadedPackage(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5985
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5986
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5989
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5990
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5991
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x97

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5992
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5993
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 5996
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5997
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 5996
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5997
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5998
    throw p0
.end method

.method public whitelist removeShortcuts([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4414
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4415
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4417
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4418
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 4419
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x37

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4420
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4423
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4424
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4423
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4424
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4425
    throw p0
.end method

.method public whitelist setAllFilesAccess([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6579
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6580
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6582
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6583
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 6584
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xbb

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6585
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6588
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6589
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6588
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6589
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6590
    throw p0
.end method

.method public whitelist setApnPolicyEnforced(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4542
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4543
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4545
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4546
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4547
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3f

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4548
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4551
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4552
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4551
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4552
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4553
    throw p0
.end method

.method public whitelist setApnRestrictions([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4511
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4512
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4514
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4515
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 4516
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3d

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4517
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4520
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4521
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4520
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4521
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4522
    throw p0
.end method

.method public whitelist setAppAutoLaunchPolicy(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6236
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6237
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6239
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6240
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6241
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa6

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6242
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6245
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6246
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6245
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6246
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6247
    throw p0
.end method

.method public whitelist setAutoBootOnCharge(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6430
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6431
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6433
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6434
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6435
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xb2

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6436
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6439
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6440
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6439
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6440
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6441
    throw p0
.end method

.method public whitelist setAutoPowerOff(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6398
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6399
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6401
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6402
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6403
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xb0

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6404
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6407
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6408
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6407
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6408
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6409
    throw p0
.end method

.method public whitelist setAutoRotationPolicy(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6462
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6463
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6465
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6466
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 6467
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xb4

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6468
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6471
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6472
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6471
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6472
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6473
    throw p0
.end method

.method public whitelist setBlockedBtProfiles([I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4479
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4480
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4482
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4483
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 4484
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3b

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4485
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4488
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4489
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4488
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4489
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4490
    throw p0
.end method

.method public whitelist setBookmarks(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6811
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6812
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6814
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6815
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6816
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc9

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6817
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6820
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6821
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6820
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6821
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6822
    throw p0
.end method

.method public whitelist setBrightnessState(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5404
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5405
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5407
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5408
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 5409
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x74

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5410
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5413
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5414
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5413
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5414
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5415
    throw p0
.end method

.method public whitelist setChargingControl(II)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5696
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5697
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5699
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5700
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5701
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5702
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x86

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5703
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5706
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5707
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5706
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5707
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5708
    throw p0
.end method

.method public whitelist setContacts([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6698
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6699
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6701
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6702
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 6703
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc2

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6704
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6707
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6708
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6707
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6708
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6709
    throw p0
.end method

.method public whitelist setContactsByCustomization([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6713
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6714
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6716
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6717
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 6718
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc3

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6719
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6722
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6723
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6722
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6723
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6724
    throw p0
.end method

.method public whitelist setCustomLogo(Landroid/net/Uri;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4574
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4575
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4577
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4578
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 4579
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4580
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x41

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4581
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 4584
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4585
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 4584
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4585
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4586
    throw p0
.end method

.method public whitelist setCustomLogoByCustomization(Landroid/net/Uri;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4590
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4591
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4594
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4595
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 4596
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4597
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x42

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4598
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4599
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 4602
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4603
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 4602
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4603
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4604
    throw p0
.end method

.method public whitelist setDeviceAdmin([Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4969
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4970
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4972
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4973
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 4974
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x59

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4975
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4978
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4979
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4978
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4979
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4980
    throw p0
.end method

.method public whitelist setDeviceLanguage(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4216
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4217
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4219
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4220
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4221
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2b

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4222
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4225
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4226
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4225
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4226
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4227
    throw p0
.end method

.method public whitelist setDisableWifiQRCodeSharing(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6068
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6069
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6071
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6072
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6073
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x9c

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6074
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6077
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6078
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6077
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6078
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6079
    throw p0
.end method

.method public whitelist setDisallowAirplaneMode(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5105
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5106
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5108
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5109
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5110
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x61

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5111
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5114
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5115
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5114
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5115
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5116
    throw p0
.end method

.method public whitelist setDisallowBatterySaver(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4819
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4820
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4822
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4823
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4824
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x50

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4825
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4828
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4829
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4828
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4829
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4830
    throw p0
.end method

.method public whitelist setDisallowUnsecureNetworks(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3772
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3773
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3775
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3776
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3777
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x10

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3778
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3781
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3782
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3781
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3782
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3783
    throw p0
.end method

.method public whitelist setDisplayAlwaysOnWhileCharging(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6666
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6667
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6669
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6670
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6671
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc0

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6672
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6675
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6676
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6675
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6676
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6677
    throw p0
.end method

.method public whitelist setDisplayAndText(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6021
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6022
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6024
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6025
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6026
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x99

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6027
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6030
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6031
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6030
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6031
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6032
    throw p0
.end method

.method public whitelist setDisplayOverTheOtherApps(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5848
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5849
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5851
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5852
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 5853
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x8f

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5854
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5857
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5858
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5857
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5858
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5859
    throw p0
.end method

.method public whitelist setDomainAccountsControl(ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6100
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6101
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6103
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6104
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 6105
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 6106
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x9e

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6107
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 6110
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 6110
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6112
    throw p0
.end method

.method public whitelist setDumpsysState(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6874
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6875
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6877
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6878
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6879
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xcd

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6880
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6883
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6884
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6883
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6884
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6885
    throw p0
.end method

.method public whitelist setEmergencyDialerDisabled(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3836
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3837
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3839
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3840
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3841
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x14

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3842
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3845
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3846
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3845
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3846
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3847
    throw p0
.end method

.method public whitelist setEnterpriseKeyRemapping(IILjava/lang/String;Ljava/lang/String;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4668
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4669
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4671
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4672
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4673
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4674
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4675
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4676
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 4677
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x47

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4678
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2b
    .catchall {:try_start_c .. :try_end_2b} :catchall_32

    .line 4681
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4682
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_32
    move-exception p0

    .line 4681
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4682
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4683
    throw p0
.end method

.method public whitelist setEsimOneProfile(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6634
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6635
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6637
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6638
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6639
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xbe

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6640
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6643
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6644
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6643
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6644
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6645
    throw p0
.end method

.method public whitelist setEsimOnly(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6334
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6335
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6337
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6338
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6339
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xac

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6340
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6343
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6344
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6343
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6344
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6345
    throw p0
.end method

.method public whitelist setFDRPreventionState(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3673
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3674
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3676
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3677
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3678
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3679
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3682
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3683
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3682
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3683
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3684
    throw p0
.end method

.method public whitelist setFOTAPreventionState(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3966
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3967
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3969
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3970
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3971
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1c

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3972
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3975
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3976
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3975
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3976
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3977
    throw p0
.end method

.method public whitelist setFirewallByAppConnection(IILjava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3932
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3933
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3935
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3936
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3937
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3938
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 3939
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1a

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3940
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 3943
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3944
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 3943
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3944
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3945
    throw p0
.end method

.method public whitelist setFirewallByUrl(ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5020
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5021
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5023
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5024
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5025
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 5026
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5c

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5027
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5030
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5031
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5030
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5031
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5032
    throw p0
.end method

.method public whitelist setFirewallByUrlByApp([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5071
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5072
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5074
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5075
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 5076
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5f

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5077
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5080
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5081
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5080
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5081
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5082
    throw p0
.end method

.method public whitelist setForceStopControlPolicy(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6134
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6135
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6137
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6138
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 6139
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa0

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6140
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6143
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6144
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6143
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6144
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6145
    throw p0
.end method

.method public whitelist setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4045
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4046
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4048
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4049
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4050
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x21

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4051
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4054
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4055
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4054
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4055
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4056
    throw p0
.end method

.method public whitelist setGlobalProxy(ILjava/lang/String;ILjava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5036
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5037
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5039
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5040
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5041
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5042
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 5043
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5044
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5d

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5045
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_28
    .catchall {:try_start_c .. :try_end_28} :catchall_2f

    .line 5048
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5049
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2f
    move-exception p0

    .line 5048
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5049
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5050
    throw p0
.end method

.method public whitelist setGridLayout(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6859
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6860
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6862
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6863
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 6864
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xcc

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6865
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6868
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6869
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6868
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6869
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6870
    throw p0
.end method

.method public whitelist setHomeScreenLock(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4367
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4368
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4370
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4371
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4372
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x34

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4373
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4376
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4377
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4376
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4377
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4378
    throw p0
.end method

.method public whitelist setHotspotSecurityPolicy(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5339
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5340
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5342
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5343
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5344
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x70

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5345
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5348
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5349
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5348
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5349
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5350
    throw p0
.end method

.method public whitelist setLockScreenCustomization(II)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5615
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5616
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5618
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5619
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5620
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5621
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x81

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5622
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5625
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5626
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5625
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5626
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5627
    throw p0
.end method

.method public whitelist setLockSimByCarrier(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6760
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6761
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6763
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6764
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6765
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc6

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6766
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6769
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6770
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6769
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6770
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6771
    throw p0
.end method

.method public whitelist setMobileDataSecurityPolicy(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5275
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5276
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5278
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5279
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5280
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x6c

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5281
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5284
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5285
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5284
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5285
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5286
    throw p0
.end method

.method public whitelist setMobileDataState(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4687
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4688
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4690
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4691
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4692
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x48

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4693
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4696
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4697
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4696
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4697
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4698
    throw p0
.end method

.method public whitelist setModifySystemSettings([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6511
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6512
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6514
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6515
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 6516
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xb7

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6517
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6520
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6521
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6520
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6521
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6522
    throw p0
.end method

.method public whitelist setNFCState(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3705
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3706
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3708
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3709
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3710
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3711
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3714
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3715
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3714
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3715
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3716
    throw p0
.end method

.method public whitelist setNavigationModePolicy(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5536
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5537
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5539
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5540
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5541
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x7c

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5542
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5545
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5546
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5545
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5546
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5547
    throw p0
.end method

.method public whitelist setNonBatteryOptimizedAppList(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3900
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3901
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3903
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3904
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 3905
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x18

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3906
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3909
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3910
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3909
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3910
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3911
    throw p0
.end method

.method public whitelist setOtaUpdateDisabled(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4013
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4014
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4016
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4017
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4018
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1f

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4019
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4022
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4023
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4022
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4023
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4024
    throw p0
.end method

.method public whitelist setPhishingDetectionState(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5816
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5817
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5819
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5820
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5821
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x8d

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5822
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5825
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5826
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5825
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5826
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5827
    throw p0
.end method

.method public whitelist setPinScramblePolicy(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5137
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5138
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5140
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5141
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5142
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x63

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5143
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5146
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5147
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5146
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5147
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5148
    throw p0
.end method

.method public whitelist setPlayAllSoundsOnSpeakerState(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6728
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6729
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6731
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6732
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 6733
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xc4

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6734
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6737
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6738
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6737
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6738
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6739
    throw p0
.end method

.method public whitelist setPolicy(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6940
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6941
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6943
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6944
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6945
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xd1

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6946
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6949
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6950
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6949
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6950
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6951
    throw p0
.end method

.method public whitelist setPowerOffDisabled(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3804
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3805
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3807
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3808
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3809
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x12

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3810
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3813
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3814
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3813
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3814
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3815
    throw p0
.end method

.method public whitelist setPreferredApn(Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4526
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4527
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4529
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4530
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4531
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4532
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3e

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4533
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 4536
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4537
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 4536
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4537
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4538
    throw p0
.end method

.method public whitelist setProfileTabNames(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6251
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6252
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6254
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6255
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6256
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa7

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6257
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6260
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6261
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6260
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6261
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6262
    throw p0
.end method

.method public whitelist setProtectedLockScreenPolicy(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5169
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5170
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5172
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5173
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5174
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x65

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5175
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5178
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5179
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5178
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5179
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5180
    throw p0
.end method

.method public whitelist setProtectedPackages([Landroid/os/Bundle;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6003
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6004
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6007
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6008
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 6009
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x98

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6010
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6011
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 6014
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6015
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 6014
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6015
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6016
    throw p0
.end method

.method public whitelist setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4851
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4852
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4854
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4855
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4856
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 4857
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 4858
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4859
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x52

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4860
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_28
    .catchall {:try_start_c .. :try_end_28} :catchall_2f

    .line 4863
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4864
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2f
    move-exception p0

    .line 4863
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4864
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4865
    throw p0
.end method

.method public whitelist setReadyForScreenTimeout(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3981
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3982
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3984
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3985
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3986
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1d

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3987
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3990
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3991
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3990
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3991
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3992
    throw p0
.end method

.method public whitelist setRedKeyDisabled(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5243
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5244
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5246
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5247
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5248
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x6a

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5249
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5252
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5253
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5252
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5253
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5254
    throw p0
.end method

.method public whitelist setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4092
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4093
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4095
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4096
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4097
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4098
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4099
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x24

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4100
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 4103
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4104
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 4103
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4104
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4105
    throw p0
.end method

.method public whitelist setRestriction(IZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4231
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4232
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4234
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4235
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4236
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4237
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2c

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4238
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 4241
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4242
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 4241
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4242
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4243
    throw p0
.end method

.method public whitelist setRestrictionState(II)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4265
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4266
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4268
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4269
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4270
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4271
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2e

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4272
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 4275
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4276
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 4275
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4276
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4277
    throw p0
.end method

.method public whitelist setSafeModeDisabled(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3868
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3869
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3871
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3872
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3873
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x16

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3874
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3877
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3878
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3877
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3878
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3879
    throw p0
.end method

.method public whitelist setShortcuts([Landroid/os/Bundle;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4382
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4383
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4385
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4386
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 4387
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4388
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x35

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4389
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 4392
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4393
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 4392
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4393
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4394
    throw p0
.end method

.method public whitelist setShortcutsByCustomization([Landroid/os/Bundle;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4398
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4399
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4401
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 4402
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 4403
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4404
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x36

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4405
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 4408
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4409
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 4408
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4409
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4410
    throw p0
.end method

.method public whitelist setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4281
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4282
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4285
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4286
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4287
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4288
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4289
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2f

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4290
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4291
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_30

    .line 4294
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4295
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_30
    move-exception p0

    .line 4294
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4295
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4296
    throw p0
.end method

.method public whitelist setSimPinUnlock(I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4301
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4302
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4305
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4306
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4307
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x30

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4308
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4309
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 4312
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4313
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 4312
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4313
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4314
    throw p0
.end method

.method public whitelist setSingleSimSlot(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4429
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4430
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4432
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4433
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4434
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x38

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4435
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4438
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4439
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4438
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4439
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4440
    throw p0
.end method

.method public whitelist setSoftwareUpdatePreventionForAsc(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4077
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4078
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4080
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4081
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4082
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x23

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4083
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4086
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4087
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4086
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4087
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4088
    throw p0
.end method

.method public whitelist setSoundAndVibration(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5470
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5471
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5473
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5474
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 5475
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x78

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5476
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5479
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5480
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5479
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5480
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5481
    throw p0
.end method

.method public whitelist setTimeFormat(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5664
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5665
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5667
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5668
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5669
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x84

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5670
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5673
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5674
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5673
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5674
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5675
    throw p0
.end method

.method public whitelist setTimeZone(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5649
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5650
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5652
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5653
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5654
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x83

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5655
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5658
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5659
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5658
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5659
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5660
    throw p0
.end method

.method public whitelist setUsageAccess([Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6545
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6546
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6548
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6549
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 6550
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xb9

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6551
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 6554
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6555
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 6554
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6555
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6556
    throw p0
.end method

.method public whitelist setWallpaper(Landroid/net/Uri;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5747
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5748
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5750
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5751
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 5752
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5753
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x89

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5754
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5757
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5758
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5757
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5758
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5759
    throw p0
.end method

.method public whitelist setWallpaperByCustomization(Landroid/net/Uri;I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5763
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5764
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5767
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5768
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 5769
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5770
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x8a

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5771
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5772
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 5775
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5776
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 5775
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5776
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5777
    throw p0
.end method

.method public whitelist setWifiBlocklistPolicy(I[Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5371
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5372
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5374
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5375
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5376
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 5377
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x72

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5378
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5381
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5382
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5381
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5382
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5383
    throw p0
.end method

.method public whitelist setWifiRestrictionBySsid(ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3756
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3757
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3759
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3760
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3761
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 3762
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xf

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3763
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 3766
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3767
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 3766
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3767
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3768
    throw p0
.end method

.method public whitelist setWifiSecurityPolicy(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5307
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5308
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5310
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5311
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5312
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x6e

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5313
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5316
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5317
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5316
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5317
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5318
    throw p0
.end method

.method public whitelist setWifiState(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4702
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4703
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4705
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4706
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4707
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x49

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4708
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4711
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4712
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4711
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4712
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4713
    throw p0
.end method

.method public whitelist shutdown()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6384
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6385
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6387
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 6388
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xaf

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6389
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 6392
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6393
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 6392
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6393
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6394
    throw p0
.end method

.method public whitelist storeLicensedPackageName(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3627
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3628
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3630
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3631
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3632
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x7

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3633
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_25

    .line 3636
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3637
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    .line 3636
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3637
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3638
    throw p0
.end method

.method public whitelist verifyThinkShieldDomainControl(Landroid/accounts/Account;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6116
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 6117
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 6120
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 6121
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 6122
    iget-object p0, p0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x9f

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 6123
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 6124
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 6127
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6128
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 6127
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 6128
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 6129
    throw p0
.end method
