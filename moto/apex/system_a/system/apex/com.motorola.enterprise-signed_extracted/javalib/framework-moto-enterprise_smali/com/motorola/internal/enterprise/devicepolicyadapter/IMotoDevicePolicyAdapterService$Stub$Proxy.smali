.class Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;
.super Ljava/lang/Object;
.source "IMotoDevicePolicyAdapterService.java"

# interfaces
.implements Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub;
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

    .line 2828
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2829
    iput-object p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public whitelist addFolderToAppTray(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5520
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5521
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5523
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5524
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 5525
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x70

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5526
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5529
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5530
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5529
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5530
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5531
    throw p0
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 2833
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object p0
.end method

.method public whitelist createAppShortcut(Ljava/lang/String;IIIZZI)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4185
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4186
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4188
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4189
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4190
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4191
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 4192
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 4193
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4194
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4195
    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeInt(I)V

    .line 4196
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x38

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4197
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_c .. :try_end_31} :catchall_38

    .line 4200
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4201
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_38
    move-exception p0

    .line 4200
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4201
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4202
    throw p0
.end method

.method public whitelist createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4242
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4243
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4245
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4246
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4247
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4248
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 4249
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 4250
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 4251
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4252
    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeInt(I)V

    .line 4253
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3a

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4254
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_c .. :try_end_31} :catchall_38

    .line 4257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_38
    move-exception p0

    .line 4257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4259
    throw p0
.end method

.method public whitelist createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4379
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4380
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4382
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4383
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4384
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4385
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 4386
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 4387
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4388
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4389
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3f

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4390
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2e
    .catchall {:try_start_c .. :try_end_2e} :catchall_35

    .line 4393
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4394
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_35
    move-exception p0

    .line 4393
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4394
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4395
    throw p0
.end method

.method public whitelist createPermanentThinkshieldRules([I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3717
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3718
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3720
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3721
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 3722
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x25

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3723
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3726
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3727
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3726
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3727
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3728
    throw p0
.end method

.method public whitelist createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4317
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4318
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4320
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4321
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4322
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4323
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 4324
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 4325
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 4326
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 4327
    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeInt(I)V

    .line 4328
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3d

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4329
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_c .. :try_end_31} :catchall_38

    .line 4332
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4333
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_38
    move-exception p0

    .line 4332
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4333
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4334
    throw p0
.end method

.method public whitelist deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4213
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4214
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4216
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4217
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4218
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4219
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 4220
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x39

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4221
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 4224
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4225
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 4224
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4225
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4226
    throw p0
.end method

.method public whitelist deleteBookmarkShortcut(Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4269
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4270
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4272
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4273
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4274
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4275
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3b

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4276
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 4279
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 4279
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4281
    throw p0
.end method

.method public whitelist deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4346
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4347
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4349
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4350
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4351
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4352
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 4353
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3e

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4354
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 4357
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4358
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 4357
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4358
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4359
    throw p0
.end method

.method public whitelist getActionDeviceOwnerChangedName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3075
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3076
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3079
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3080
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3081
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3082
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3085
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3086
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3085
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3086
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3087
    throw p0
.end method

.method public whitelist getActionProfileOwnerChangedName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3098
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3099
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3102
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3103
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3104
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3105
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3108
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3109
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3108
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3109
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3110
    throw p0
.end method

.method public whitelist getAddDeviceAdminComponentName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3120
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3121
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3124
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3125
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xd

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3126
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3127
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3130
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3131
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3130
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3131
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3132
    throw p0
.end method

.method public whitelist getAirplaneModeCustomPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2847
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2848
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2851
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2852
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2853
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2854
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 2857
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2858
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    .line 2857
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2858
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2859
    throw p0
.end method

.method public whitelist getAirplaneModeGooglePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2870
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2871
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2874
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2875
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2876
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2877
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 2880
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2881
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    .line 2880
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2881
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2882
    throw p0
.end method

.method public whitelist getAvailableDisplayDensityValues()[I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5387
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5388
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5391
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5392
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x6a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5393
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5394
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5397
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5398
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5397
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5398
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5399
    throw p0
.end method

.method public whitelist getAvailableFontSizeValues()[Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5409
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5410
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5413
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5414
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x6b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5415
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5416
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5419
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5420
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5419
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5420
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5421
    throw p0
.end method

.method public whitelist getBusinessEditionFlagCustomPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2893
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2894
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2897
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2898
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2899
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2900
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 2903
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2904
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    .line 2903
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2904
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2905
    throw p0
.end method

.method public whitelist getCallAndMessageCustomPropertyName(I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5543
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5544
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5547
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5548
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5549
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x71

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5550
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5551
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 5554
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5555
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    .line 5554
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5555
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5556
    throw p0
.end method

.method public whitelist getClipboardProperty()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4908
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4909
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4912
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4913
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x56

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4914
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4915
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4918
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4919
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4918
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4919
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4920
    throw p0
.end method

.method public whitelist getDefaultCell()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4064
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4065
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4068
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4069
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x33

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4070
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4071
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4074
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4075
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4074
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4075
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4076
    throw p0
.end method

.method public whitelist getDefaultHotSeatIndex()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4155
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4156
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4159
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4160
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x37

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4161
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4162
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4165
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4166
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4165
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4166
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4167
    throw p0
.end method

.method public whitelist getDefaultScreen()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4133
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4134
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4137
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4138
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x36

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4139
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4140
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4143
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4144
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4143
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4144
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4145
    throw p0
.end method

.method public whitelist getDefaultSpan()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4110
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4111
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4114
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4115
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x35

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4116
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4117
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4120
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4121
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4120
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4121
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4122
    throw p0
.end method

.method public whitelist getDesktopMaxScreenTimeoutPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4724
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4725
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4728
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4729
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4730
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4731
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4734
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4735
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4734
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4735
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4736
    throw p0
.end method

.method public whitelist getDesktopModePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4770
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4771
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4774
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4775
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4776
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4777
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4780
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4781
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4780
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4781
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4782
    throw p0
.end method

.method public whitelist getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3320
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3321
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3324
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3325
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x15

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3326
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3327
    sget-object p0, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_2b

    .line 3330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2b
    move-exception p0

    .line 3330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3332
    throw p0
.end method

.method public whitelist getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3448
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3449
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3452
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3453
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x1a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3454
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3455
    sget-object p0, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_2b

    .line 3458
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3459
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2b
    move-exception p0

    .line 3458
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3459
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3460
    throw p0
.end method

.method public whitelist getDeviceOwnerUserId()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3401
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3402
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3405
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3406
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x18

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3407
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3408
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3411
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3412
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3411
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3412
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3413
    throw p0
.end method

.method public whitelist getDisableRecentAppsPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5476
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5477
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5480
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5481
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x6e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5482
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5483
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5486
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5487
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5486
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5487
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5488
    throw p0
.end method

.method public whitelist getDisallowBatterySaverPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3008
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3009
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3012
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3013
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3014
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3015
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3018
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3019
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3018
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3019
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3020
    throw p0
.end method

.method public whitelist getDisallowBluetoothSharingCustomPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2962
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2963
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2966
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2967
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2968
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2969
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 2972
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2973
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    .line 2972
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2973
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2974
    throw p0
.end method

.method public whitelist getDisallowBluetoothSharingGooglePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2985
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2986
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2989
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2990
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2991
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2992
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 2995
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2996
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    .line 2995
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2996
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2997
    throw p0
.end method

.method public whitelist getDisplayPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4609
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4610
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4613
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4614
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x49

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

.method public whitelist getDomainAccountsControlToastString()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5432
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5433
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5436
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5437
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x6c

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5438
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5439
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5442
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5443
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5442
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5443
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5444
    throw p0
.end method

.method public whitelist getDomesticDataRoamingProperty()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5611
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5612
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5615
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5616
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x74

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5617
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5618
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5621
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5622
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5621
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5622
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5623
    throw p0
.end method

.method public whitelist getExemptPackages()Ljava/util/List;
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

    .line 3694
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3695
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3698
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3699
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x24

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3700
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3701
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3704
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3705
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3704
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3705
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3706
    throw p0
.end method

.method public whitelist getFdrCustomPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3605
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3606
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3609
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3610
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x20

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3611
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3612
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3615
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3616
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3615
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3616
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3617
    throw p0
.end method

.method public whitelist getFdrGooglePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3628
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3629
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3632
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3633
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x21

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3634
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3635
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3638
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3639
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3638
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3639
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3640
    throw p0
.end method

.method public whitelist getFdrProtection()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3672
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3673
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3676
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3677
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x23

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3678
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3679
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3682
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3683
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3682
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3683
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3684
    throw p0
.end method

.method public whitelist getFileTransferPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4655
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4656
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4659
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4660
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4661
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4662
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4665
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4666
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4665
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4666
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4667
    throw p0
.end method

.method public whitelist getFotaProtection()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3798
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3799
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3802
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3803
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x28

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3804
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3805
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3808
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3809
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3808
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3809
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3810
    throw p0
.end method

.method public whitelist getGameModePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4839
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4840
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4843
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4844
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x53

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4845
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4846
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4849
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4850
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4849
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4850
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4851
    throw p0
.end method

.method public whitelist getGlobalSettingInt(Ljava/lang/String;I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3846
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3847
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3850
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3851
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3852
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3853
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2a

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3854
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3855
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 3858
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3859
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 3858
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3859
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3860
    throw p0
.end method

.method public whitelist getGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3871
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3872
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3875
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3876
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3877
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3878
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2b

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3879
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3880
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 3883
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3884
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2d
    move-exception p0

    .line 3883
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3884
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3885
    throw p0
.end method

.method public whitelist getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3924
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3925
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3928
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3929
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3930
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2d

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3931
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3932
    sget-object p0, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    .line 3935
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3936
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2e
    move-exception p0

    .line 3935
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3936
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3937
    throw p0
.end method

.method public whitelist getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4041
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4042
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4045
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4046
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x32

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4047
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4048
    sget-object p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_2b

    .line 4051
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4052
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2b
    move-exception p0

    .line 4051
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4052
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4053
    throw p0
.end method

.method public whitelist getHotspotSecuritySecurePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3996
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3997
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4000
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4001
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x30

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4002
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4003
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4006
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4007
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4006
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4007
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4008
    throw p0
.end method

.method public blacklist getInterfaceDescriptor()Ljava/lang/String;
    .registers 1

    .line 2837
    const-string p0, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    return-object p0
.end method

.method public whitelist getInternationalDataRoamingProperty()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5634
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5635
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5638
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5639
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x75

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5640
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5641
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5644
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5645
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5644
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5645
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5646
    throw p0
.end method

.method public whitelist getInvalidCell()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4087
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4088
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4091
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4092
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x34

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4093
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4094
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4097
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4098
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4097
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4098
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4099
    throw p0
.end method

.method public whitelist getKeyRemappingSecurePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4019
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4020
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4023
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4024
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x31

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4025
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4026
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4029
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4030
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4029
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4030
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4031
    throw p0
.end method

.method public whitelist getMajorVersion()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5252
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5253
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5256
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5257
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5258
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5259
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5262
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5263
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_27
    move-exception p0

    .line 5262
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5263
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5264
    throw p0
.end method

.method public whitelist getMinorVersion()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5274
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5275
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5278
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5279
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x65

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5280
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5281
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5284
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5285
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_27
    move-exception p0

    .line 5284
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5285
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5286
    throw p0
.end method

.method public whitelist getMirrorModePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4885
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4886
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4889
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4890
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x55

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4891
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4892
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4895
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4896
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4895
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4896
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4897
    throw p0
.end method

.method public whitelist getOptzChargControlPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2939
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2940
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2943
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2944
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2945
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2946
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 2949
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2950
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    .line 2949
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2950
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2951
    throw p0
.end method

.method public whitelist getOverChargProtControlPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2916
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 2917
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2920
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2921
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2922
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2923
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 2926
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2927
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    .line 2926
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2927
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2928
    throw p0
.end method

.method public whitelist getPatchVersion()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5296
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5297
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5300
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5301
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x66

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5302
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5303
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5306
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5307
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_27
    move-exception p0

    .line 5306
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5307
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5308
    throw p0
.end method

.method public whitelist getPhishingDetectionCustomPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4405
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4406
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4409
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4410
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x40

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4411
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4412
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4415
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4416
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4415
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4416
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4417
    throw p0
.end method

.method public whitelist getPinScrambleSystemPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4428
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4429
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4432
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4433
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x41

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4434
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4435
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4438
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4439
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4438
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4439
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4440
    throw p0
.end method

.method public whitelist getPolicyDisabledState()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3030
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3031
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3034
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3035
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3036
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3037
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3040
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3041
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3040
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3041
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3042
    throw p0
.end method

.method public whitelist getPolicyEnabledState()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3052
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3053
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3056
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3057
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xa

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3058
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3059
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3062
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3063
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3062
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3063
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3064
    throw p0
.end method

.method public whitelist getPowerOffCustomPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4451
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4452
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4455
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4456
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x42

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4457
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4458
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4461
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4462
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4461
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4462
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4463
    throw p0
.end method

.method public whitelist getPowerOffGooglePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4474
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4475
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4478
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4479
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x43

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4480
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4481
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4484
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4485
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4484
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4485
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4486
    throw p0
.end method

.method public whitelist getPowerSaveSecMaxPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4701
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4702
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4705
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4706
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4d

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4707
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4708
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4711
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4712
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4711
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4712
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4713
    throw p0
.end method

.method public whitelist getProfileOwner()Landroid/content/ComponentName;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3298
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3299
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3302
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3303
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x14

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3304
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3305
    sget-object p0, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_2b

    .line 3308
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3309
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2b
    move-exception p0

    .line 3308
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3309
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3310
    throw p0
.end method

.method public whitelist getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3272
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3273
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3276
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 3277
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3278
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x13

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3279
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3280
    sget-object p0, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    .line 3283
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3284
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2e
    move-exception p0

    .line 3283
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3284
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3285
    throw p0
.end method

.method public whitelist getProtectedLockScreenSecurePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4518
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4519
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4522
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4523
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x45

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4524
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4525
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4528
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4529
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4528
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4529
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4530
    throw p0
.end method

.method public whitelist getProtectedPackages()Ljava/util/List;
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

    .line 4541
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4542
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4545
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4546
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x46

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4547
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4548
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4551
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4552
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4551
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4552
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4553
    throw p0
.end method

.method public whitelist getRDPPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4632
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4633
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4636
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4637
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4638
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4639
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4642
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4643
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4642
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4643
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4644
    throw p0
.end method

.method public whitelist getReadyForAllProperty()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4931
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4932
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4935
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4936
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x57

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4937
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4938
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4941
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4942
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4941
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4942
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4943
    throw p0
.end method

.method public whitelist getReadyForCrossControlProperty()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4977
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4978
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4981
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4982
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x59

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4983
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4984
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4987
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4988
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4987
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4988
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4989
    throw p0
.end method

.method public whitelist getReadyForPcLockProperty()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4954
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4955
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4958
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4959
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x58

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4960
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4961
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4964
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4965
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4964
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4965
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4966
    throw p0
.end method

.method public whitelist getSafeModeCustomPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5000
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5001
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5004
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5005
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x5a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5006
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5007
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5010
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5011
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5010
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5011
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5012
    throw p0
.end method

.method public whitelist getSafeModeGooglePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5023
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5024
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5027
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5028
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x5b

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5029
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5030
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5033
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5034
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5033
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5034
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5035
    throw p0
.end method

.method public whitelist getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5047
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5048
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5051
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5052
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5053
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5c

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5054
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5055
    sget-object p0, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    .line 5058
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5059
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2e
    move-exception p0

    .line 5058
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5059
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5060
    throw p0
.end method

.method public whitelist getSerialNumber()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3973
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3974
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3977
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3978
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x2f

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3979
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3980
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3983
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3984
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 3983
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3984
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3985
    throw p0
.end method

.method public whitelist getServiceProxyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5230
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5231
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5234
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5235
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x63

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5236
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5237
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5240
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5241
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5240
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5241
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5242
    throw p0
.end method

.method public whitelist getShareMobileDataPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4678
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4679
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4682
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4683
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4c

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4684
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4685
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4688
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4689
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4688
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4689
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4690
    throw p0
.end method

.method public whitelist getStreamingPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4747
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4748
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4751
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4752
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x4f

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4753
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4754
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4757
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4758
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4757
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4758
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4759
    throw p0
.end method

.method public whitelist getSystemSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5145
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5146
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5149
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5150
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5151
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x60

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5152
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5153
    sget-object p0, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    .line 5156
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5157
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2e
    move-exception p0

    .line 5156
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5157
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5158
    throw p0
.end method

.method public whitelist getTvModePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4793
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4794
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4797
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4798
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x51

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4799
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4800
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4803
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4804
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4803
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4804
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4805
    throw p0
.end method

.method public whitelist getVideoChatModePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4816
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4817
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4820
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4821
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x52

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4822
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4823
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4826
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4827
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4826
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4827
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4828
    throw p0
.end method

.method public whitelist getW365ModePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4862
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4863
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4866
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4867
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x54

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4868
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4869
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4872
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4873
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4872
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4873
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4874
    throw p0
.end method

.method public whitelist getWebcamPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4586
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4587
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4590
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4591
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x48

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4592
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4593
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4596
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4597
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 4596
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4597
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4598
    throw p0
.end method

.method public whitelist getWifiBlocklistGlobalPropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5319
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5320
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5323
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5324
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x67

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5325
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5326
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5329
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5330
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5329
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5330
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5331
    throw p0
.end method

.method public whitelist getWifiCallingTilesToBeHidden()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5566
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5567
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5570
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5571
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x72

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5572
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5573
    sget-object p0, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5576
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5577
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_29
    move-exception p0

    .line 5576
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5577
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5578
    throw p0
.end method

.method public whitelist getWifiSecuritySecurePropertyName()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5365
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5366
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5369
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5370
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x69

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5371
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5372
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5375
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5376
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_27
    move-exception p0

    .line 5375
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5376
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5377
    throw p0
.end method

.method public whitelist isDeviceManaged()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3426
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3427
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3430
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3431
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x19

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3432
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3433
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3436
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3437
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3436
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3437
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3438
    throw p0
.end method

.method public whitelist isDeviceOwnerApp(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3378
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3379
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3382
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3383
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3384
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x17

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3385
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3386
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 3389
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3390
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 3389
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3390
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3391
    throw p0
.end method

.method public whitelist isEnhancedDataRoamingEnabled()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5588
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5589
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5592
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5593
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x73

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5594
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 5595
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 5598
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5599
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 5598
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5599
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5600
    throw p0
.end method

.method public whitelist isOrganizationOwnedDeviceWithManagedProfile()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3247
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3248
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3251
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3252
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x12

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3253
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3254
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 3257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 3257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3259
    throw p0
.end method

.method public whitelist isProfileOwnerApp(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3345
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3346
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3349
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3350
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3351
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x16

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3352
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3353
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_2a

    .line 3356
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3357
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2a
    move-exception p0

    .line 3356
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3357
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3358
    throw p0
.end method

.method public whitelist isSecureHardware()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3949
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3950
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3953
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3954
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x2e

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

.method public whitelist isSupported()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4563
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4564
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4567
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4568
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x47

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4569
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 4570
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 4573
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4574
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_27
    move-exception p0

    .line 4573
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4574
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4575
    throw p0
.end method

.method public whitelist putGlobalSettingInt(Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3823
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3824
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3826
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3827
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3828
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3829
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x29

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3830
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 3833
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3834
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 3833
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3834
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3835
    throw p0
.end method

.method public whitelist putGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3898
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3899
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3902
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3903
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3904
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3905
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2c

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3906
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3907
    invoke-virtual {v1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2d

    .line 3910
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3911
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_2d
    move-exception p0

    .line 3910
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3911
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3912
    throw p0
.end method

.method public whitelist putSecureSettingInt(Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5100
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5101
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5103
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5104
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5105
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5106
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5e

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5107
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5110
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5110
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5112
    throw p0
.end method

.method public whitelist putSecureSettingIntForUser(Ljava/lang/String;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5075
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5076
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5078
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5079
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5080
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5081
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 5082
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5d

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5083
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 5086
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5087
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 5086
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5087
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5088
    throw p0
.end method

.method public whitelist putSecureSettingString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5122
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5123
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5125
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5126
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5127
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5128
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x5f

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5129
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5132
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5133
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5132
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5133
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5134
    throw p0
.end method

.method public whitelist putSystemSettingIntForUser(Ljava/lang/String;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5173
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5174
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5176
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5177
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5178
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 5179
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 5180
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x61

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5181
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 5184
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5185
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 5184
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5185
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5186
    throw p0
.end method

.method public whitelist redirectTcpTraffic(ZLjava/lang/String;I[II)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5202
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5203
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5205
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5206
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5207
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5208
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 5209
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 5210
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 5211
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x62

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5212
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2b
    .catchall {:try_start_c .. :try_end_2b} :catchall_32

    .line 5215
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5216
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_32
    move-exception p0

    .line 5215
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5216
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5217
    throw p0
.end method

.method public whitelist resetMinimumRequiredWifiSecurityLevelByMotoDpms()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3585
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3586
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3588
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3589
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x1f

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3590
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 3593
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3594
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 3593
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3594
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3595
    throw p0
.end method

.method public whitelist resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3225
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3226
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3228
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3229
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3230
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x11

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3231
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3234
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3235
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3234
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3235
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3236
    throw p0
.end method

.method public whitelist resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3202
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3203
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3205
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3206
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3207
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x10

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3208
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3211
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3212
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3211
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3212
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3213
    throw p0
.end method

.method public whitelist resetWifiSsidPolicyByMotoDpms()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3530
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3531
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3533
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3534
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x1d

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3535
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_23

    .line 3538
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3539
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_23
    move-exception p0

    .line 3538
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3539
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3540
    throw p0
.end method

.method public whitelist setActiveAdmin(Landroid/content/ComponentName;ZI)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3472
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3473
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3475
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 3476
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3477
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3478
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 3479
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1b

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3480
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 3483
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3484
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 3483
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3484
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3485
    throw p0
.end method

.method public whitelist setAppConnectionRestrictions(II[IZI)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3752
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3753
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3755
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3756
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3757
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3758
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 3759
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3760
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 3761
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x26

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3762
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2b
    .catchall {:try_start_c .. :try_end_2b} :catchall_32

    .line 3765
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3766
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_32
    move-exception p0

    .line 3765
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3766
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3767
    throw p0
.end method

.method public whitelist setFdrProtection(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3651
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3652
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3654
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3655
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3656
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x22

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3657
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3660
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3661
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3660
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3661
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3662
    throw p0
.end method

.method public whitelist setFotaProtection(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3777
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3778
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3780
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3781
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3782
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x27

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3783
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3786
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3787
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3786
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3787
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3788
    throw p0
.end method

.method public whitelist setGridLayout(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5498
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5499
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5501
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5502
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5503
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x6f

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5504
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5507
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5508
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5507
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5508
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5509
    throw p0
.end method

.method public whitelist setHomeScreenLock(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4291
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4292
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4294
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4295
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4296
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x3c

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4297
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4300
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4301
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4300
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4301
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4302
    throw p0
.end method

.method public whitelist setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3562
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3563
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3565
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3566
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3567
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1e

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3568
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3571
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3572
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3571
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3572
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3573
    throw p0
.end method

.method public whitelist setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3176
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3177
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3179
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3180
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3181
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3182
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3183
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xf

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3184
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 3187
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 3187
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3189
    throw p0
.end method

.method public whitelist setPowerOff(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4497
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 4498
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 4500
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 4501
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4502
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x44

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 4503
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 4506
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4507
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 4506
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 4507
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 4508
    throw p0
.end method

.method public whitelist setProfileTabNamesInLauncher(Landroid/os/Bundle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5455
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5456
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5458
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5459
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 5460
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x6d

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5461
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 5464
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5465
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 5464
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5465
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5466
    throw p0
.end method

.method public whitelist setUidBlockedOnUnsecureNetworks(IZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5343
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 5344
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 5346
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 5347
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5348
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5349
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x68

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 5350
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_29

    .line 5353
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5354
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_29
    move-exception p0

    .line 5353
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 5354
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5355
    throw p0
.end method

.method public whitelist setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3148
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3149
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3151
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3152
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3153
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3154
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3155
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xe

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3156
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_2c

    .line 3159
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3160
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p0

    .line 3159
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3160
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3161
    throw p0
.end method

.method public whitelist setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3502
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 3503
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3505
    :try_start_c
    const-string v2, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 3506
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3507
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1c

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 3508
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_26

    .line 3511
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3512
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_26
    move-exception p0

    .line 3511
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3512
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3513
    throw p0
.end method
