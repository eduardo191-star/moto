.class Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;


# instance fields
.field private mCachedHash:Ljava/lang/String;

.field private mCachedVersion:I

.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 3

    .line 1386
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1389
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mCachedVersion:I

    .line 1390
    const-string v0, "-1"

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mCachedHash:Ljava/lang/String;

    .line 1387
    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 1393
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object p0
.end method

.method public configureChip(I)V
    .registers 5

    .line 1422
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1423
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1425
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1426
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1427
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x1

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_26

    .line 1431
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_24

    .line 1434
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1435
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_24
    move-exception p0

    goto :goto_2e

    .line 1429
    :cond_26
    :try_start_26
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method configureChip is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_24

    .line 1434
    :goto_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1435
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1436
    throw p0
.end method

.method public createApIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
    .registers 5

    .line 1458
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1459
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1462
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1463
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 1464
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_21

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_3d

    :cond_21
    :goto_21
    if-eqz p0, :cond_35

    .line 1468
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1469
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_1f

    .line 1472
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1473
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 1466
    :cond_35
    :try_start_35
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method createApIface is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_1f

    .line 1472
    :goto_3d
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1473
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1474
    throw p0
.end method

.method public createApOrBridgedApIface(I[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
    .registers 6

    .line 3010
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 3011
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3014
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3015
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x0

    .line 3016
    invoke-virtual {v0, p2, p1}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 3017
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p2, 0x32

    invoke-interface {p0, p2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 3018
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x21

    if-lt p1, p2, :cond_28

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_28

    :catchall_26
    move-exception p0

    goto :goto_44

    :cond_28
    :goto_28
    if-eqz p0, :cond_3c

    .line 3022
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3023
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p0
    :try_end_35
    .catchall {:try_start_8 .. :try_end_35} :catchall_26

    .line 3026
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3027
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 3020
    :cond_3c
    :try_start_3c
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method createApOrBridgedApIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_44
    .catchall {:try_start_3c .. :try_end_44} :catchall_26

    .line 3026
    :goto_44
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3027
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3028
    throw p0
.end method

.method public createApOrBridgedApIfaceWithParams(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
    .registers 5

    .line 3083
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 3084
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3087
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 3088
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3089
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x34

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 3090
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt p1, v2, :cond_25

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_41

    :cond_25
    :goto_25
    if-eqz p0, :cond_39

    .line 3094
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 3095
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p0
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_23

    .line 3098
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3099
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 3092
    :cond_39
    :try_start_39
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method createApOrBridgedApIfaceWithParams is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_23

    .line 3098
    :goto_41
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3099
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3100
    throw p0
.end method

.method public createBridgedApIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
    .registers 5

    .line 1497
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1498
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1501
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1502
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 1503
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_21

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_3d

    :cond_21
    :goto_21
    if-eqz p0, :cond_35

    .line 1507
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1508
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_1f

    .line 1511
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1512
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 1505
    :cond_35
    :try_start_35
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method createBridgedApIface is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_1f

    .line 1511
    :goto_3d
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1512
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1513
    throw p0
.end method

.method public createNanIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;
    .registers 5

    .line 1533
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1534
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1537
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1538
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 1539
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_21

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_3d

    :cond_21
    :goto_21
    if-eqz p0, :cond_35

    .line 1543
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1544
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_1f

    .line 1547
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1548
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 1541
    :cond_35
    :try_start_35
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method createNanIface is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_1f

    .line 1547
    :goto_3d
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1548
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1549
    throw p0
.end method

.method public createP2pIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;
    .registers 5

    .line 1569
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1570
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1573
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1574
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 1575
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_21

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_3d

    :cond_21
    :goto_21
    if-eqz p0, :cond_35

    .line 1579
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1580
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_1f

    .line 1583
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1584
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 1577
    :cond_35
    :try_start_35
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method createP2pIface is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_1f

    .line 1583
    :goto_3d
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1584
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1585
    throw p0
.end method

.method public createRttController(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;)Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;
    .registers 5

    .line 1604
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1605
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1608
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1609
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1610
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x6

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 1611
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt p1, v2, :cond_24

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_24

    :catchall_22
    move-exception p0

    goto :goto_40

    :cond_24
    :goto_24
    if-eqz p0, :cond_38

    .line 1615
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1616
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    move-result-object p0
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_22

    .line 1619
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1620
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 1613
    :cond_38
    :try_start_38
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method createRttController is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_40
    .catchall {:try_start_38 .. :try_end_40} :catchall_22

    .line 1619
    :goto_40
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1620
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1621
    throw p0
.end method

.method public createStaIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;
    .registers 5

    .line 1641
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1642
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1645
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1646
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 1647
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_21

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_3d

    :cond_21
    :goto_21
    if-eqz p0, :cond_35

    .line 1651
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1652
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_1f

    .line 1655
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1656
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 1649
    :cond_35
    :try_start_35
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method createStaIface is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_1f

    .line 1655
    :goto_3d
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1656
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1657
    throw p0
.end method

.method public enableDebugErrorAlerts(Z)V
    .registers 5

    .line 1674
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1675
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1677
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1678
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1679
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x8

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 1683
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 1686
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1687
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 1681
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method enableDebugErrorAlerts is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 1686
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1687
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1688
    throw p0
.end method

.method public enableStaChannelForPeerNetwork(I)V
    .registers 5

    .line 2943
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2944
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2946
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2947
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2948
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x30

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2952
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2955
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2956
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2950
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method enableStaChannelForPeerNetwork is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2955
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2956
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2957
    throw p0
.end method

.method public flushRingBufferToFile()V
    .registers 5

    .line 1701
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1702
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1704
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1705
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_24

    .line 1709
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_22

    .line 1712
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1713
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_22
    move-exception p0

    goto :goto_2c

    .line 1707
    :cond_24
    :try_start_24
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method flushRingBufferToFile is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_22

    .line 1712
    :goto_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1713
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1714
    throw p0
.end method

.method public forceDumpToDebugRingBuffer(Ljava/lang/String;)V
    .registers 5

    .line 1732
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1733
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1735
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1736
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1737
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xa

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 1741
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 1744
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1745
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 1739
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method forceDumpToDebugRingBuffer is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 1744
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1745
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1746
    throw p0
.end method

.method public getApIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
    .registers 5

    .line 1761
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1762
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1765
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1766
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1767
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0xb

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 1768
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt p1, v2, :cond_25

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_41

    :cond_25
    :goto_25
    if-eqz p0, :cond_39

    .line 1772
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1773
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p0
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_23

    .line 1776
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1777
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 1770
    :cond_39
    :try_start_39
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method getApIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_23

    .line 1776
    :goto_41
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1777
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1778
    throw p0
.end method

.method public getApIfaceNames()[Ljava/lang/String;
    .registers 5

    .line 1792
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1793
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1796
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1797
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 1801
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1802
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 1805
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1806
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 1799
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getApIfaceNames is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 1805
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1806
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1807
    throw p0
.end method

.method public getAvailableModes()[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;
    .registers 5

    .line 1819
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1820
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1823
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1824
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xd

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 1828
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1829
    sget-object p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_2a

    .line 1832
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1833
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    goto :goto_34

    .line 1826
    :cond_2c
    :try_start_2c
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getAvailableModes is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    .line 1832
    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1833
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1834
    throw p0
.end method

.method public getDebugHostWakeReasonStats()Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;
    .registers 5

    .line 1881
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1882
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1885
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1886
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xf

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 1890
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1891
    sget-object p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_2a

    .line 1894
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1895
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    goto :goto_34

    .line 1888
    :cond_2c
    :try_start_2c
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getDebugHostWakeReasonStats is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    .line 1894
    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1895
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1896
    throw p0
.end method

.method public getDebugRingBuffersStatus()[Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;
    .registers 5

    .line 1933
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1934
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1937
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1938
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x10

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 1942
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1943
    sget-object p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_2a

    .line 1946
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1947
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    goto :goto_34

    .line 1940
    :cond_2c
    :try_start_2c
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getDebugRingBuffersStatus is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    .line 1946
    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1947
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1948
    throw p0
.end method

.method public getFeatureSet()I
    .registers 5

    .line 1848
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1849
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1852
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1853
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0xe

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 1857
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1858
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 1861
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1862
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 1855
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getFeatureSet is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 1861
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1862
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1863
    throw p0
.end method

.method public getId()I
    .registers 5

    .line 1960
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1961
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1964
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1965
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 1969
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1970
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 1973
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1974
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 1967
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getId is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 1973
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1974
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1975
    throw p0
.end method

.method public getMode()I
    .registers 5

    .line 1988
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 1989
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1992
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1993
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x12

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 1997
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1998
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 2001
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2002
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 1995
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getMode is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 2001
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2002
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2003
    throw p0
.end method

.method public getNanIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;
    .registers 5

    .line 2019
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2020
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2023
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2024
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2025
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x13

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 2026
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt p1, v2, :cond_25

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_41

    :cond_25
    :goto_25
    if-eqz p0, :cond_39

    .line 2030
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2031
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    move-result-object p0
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_23

    .line 2034
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2035
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 2028
    :cond_39
    :try_start_39
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method getNanIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_23

    .line 2034
    :goto_41
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2035
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2036
    throw p0
.end method

.method public getNanIfaceNames()[Ljava/lang/String;
    .registers 5

    .line 2050
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2051
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2054
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2055
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x14

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 2059
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2060
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 2063
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2064
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 2057
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getNanIfaceNames is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 2063
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2064
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2065
    throw p0
.end method

.method public getP2pIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;
    .registers 5

    .line 2081
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2082
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2085
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2086
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2087
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x15

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 2088
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt p1, v2, :cond_25

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_41

    :cond_25
    :goto_25
    if-eqz p0, :cond_39

    .line 2092
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2093
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    move-result-object p0
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_23

    .line 2096
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2097
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 2090
    :cond_39
    :try_start_39
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method getP2pIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_23

    .line 2096
    :goto_41
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2097
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2098
    throw p0
.end method

.method public getP2pIfaceNames()[Ljava/lang/String;
    .registers 5

    .line 2112
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2113
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2116
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2117
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x16

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 2121
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2122
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 2125
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2126
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 2119
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getP2pIfaceNames is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 2125
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2126
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2127
    throw p0
.end method

.method public getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;
    .registers 5

    .line 2143
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2144
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2147
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2148
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2149
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x17

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 2150
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt p1, v2, :cond_25

    invoke-virtual {v1}, Landroid/os/Parcel;->setPropagateAllowBlocking()V

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_41

    :cond_25
    :goto_25
    if-eqz p0, :cond_39

    .line 2154
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2155
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    move-result-object p0
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_23

    .line 2158
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2159
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 2152
    :cond_39
    :try_start_39
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method getStaIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_23

    .line 2158
    :goto_41
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2159
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2160
    throw p0
.end method

.method public getStaIfaceNames()[Ljava/lang/String;
    .registers 5

    .line 2174
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2175
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2178
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2179
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x18

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 2183
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2184
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 2187
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 2181
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getStaIfaceNames is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 2187
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2189
    throw p0
.end method

.method public getSupportedRadioCombinations()[Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;
    .registers 5

    .line 2218
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2219
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2222
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2223
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x19

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 2227
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2228
    sget-object p0, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_2a

    .line 2231
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2232
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    goto :goto_34

    .line 2225
    :cond_2c
    :try_start_2c
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getSupportedRadioCombinations is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    .line 2231
    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2232
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2233
    throw p0
.end method

.method public getUsableChannels(III)[Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;
    .registers 7

    .line 2302
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2303
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2306
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2307
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2308
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2309
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2310
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1b

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_35

    .line 2314
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2315
    sget-object p0, Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_33

    .line 2318
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2319
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_33
    move-exception p0

    goto :goto_3d

    .line 2312
    :cond_35
    :try_start_35
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method getUsableChannels is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_33

    .line 2318
    :goto_3d
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2319
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2320
    throw p0
.end method

.method public getWifiChipCapabilities()Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;
    .registers 5

    .line 2247
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2248
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2251
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2252
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x1a

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 2256
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2257
    sget-object p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_2a

    .line 2260
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2261
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    goto :goto_34

    .line 2254
    :cond_2c
    :try_start_2c
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method getWifiChipCapabilities is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    .line 2260
    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2261
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2262
    throw p0
.end method

.method public registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;)V
    .registers 5

    .line 2360
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2361
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2363
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2364
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 2365
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1d

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2369
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2372
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2373
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2367
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method registerEventCallback is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2372
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2373
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2374
    throw p0
.end method

.method public removeApIface(Ljava/lang/String;)V
    .registers 5

    .line 2388
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2389
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2391
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2392
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2393
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1e

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2397
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2400
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2401
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2395
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method removeApIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2400
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2401
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2402
    throw p0
.end method

.method public removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 2420
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2421
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2423
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2424
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2425
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2426
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1f

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 2430
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_28

    .line 2433
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2434
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_28
    move-exception p0

    goto :goto_32

    .line 2428
    :cond_2a
    :try_start_2a
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method removeIfaceInstanceFromBridgedApIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_28

    .line 2433
    :goto_32
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2434
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2435
    throw p0
.end method

.method public removeNanIface(Ljava/lang/String;)V
    .registers 5

    .line 2449
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2450
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2452
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2453
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2454
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x20

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2458
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2461
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2462
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2456
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method removeNanIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2461
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2462
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2463
    throw p0
.end method

.method public removeP2pIface(Ljava/lang/String;)V
    .registers 5

    .line 2477
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2478
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2480
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2481
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2482
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x21

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2486
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2489
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2490
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2484
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method removeP2pIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2489
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2490
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2491
    throw p0
.end method

.method public removeStaIface(Ljava/lang/String;)V
    .registers 5

    .line 2505
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2506
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2508
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2509
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2510
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x22

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2514
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2517
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2518
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2512
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method removeStaIface is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2517
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2518
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2519
    throw p0
.end method

.method public requestChipDebugInfo()Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;
    .registers 5

    .line 2532
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2533
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2536
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2537
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x23

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 2541
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2542
    sget-object p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_2a

    .line 2545
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2546
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_2a
    move-exception p0

    goto :goto_34

    .line 2539
    :cond_2c
    :try_start_2c
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method requestChipDebugInfo is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    .line 2545
    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2546
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2547
    throw p0
.end method

.method public requestDriverDebugDump()[B
    .registers 5

    .line 2561
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2562
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2565
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2566
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x24

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 2570
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2571
    invoke-virtual {v1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 2574
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2575
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 2568
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method requestDriverDebugDump is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 2574
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2575
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2576
    throw p0
.end method

.method public requestFirmwareDebugDump()[B
    .registers 5

    .line 2590
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2591
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2594
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2595
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x25

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 2599
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 2600
    invoke-virtual {v1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_26

    .line 2603
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2604
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_26
    move-exception p0

    goto :goto_30

    .line 2597
    :cond_28
    :try_start_28
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method requestFirmwareDebugDump is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_26

    .line 2603
    :goto_30
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2604
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2605
    throw p0
.end method

.method public resetTxPowerScenario()V
    .registers 5

    .line 2621
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2622
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2624
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2625
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x26

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_24

    .line 2629
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_22

    .line 2632
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2633
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_22
    move-exception p0

    goto :goto_2c

    .line 2627
    :cond_24
    :try_start_24
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method resetTxPowerScenario is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_22

    .line 2632
    :goto_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2633
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2634
    throw p0
.end method

.method public selectTxPowerScenario(I)V
    .registers 5

    .line 2654
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2655
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2657
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2658
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2659
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x27

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2663
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2666
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2667
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2661
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method selectTxPowerScenario is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2666
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2667
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2668
    throw p0
.end method

.method public setAfcChannelAllowance(Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;)V
    .registers 5

    .line 2331
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2332
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2334
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 2335
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2336
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x1c

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2340
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2343
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2344
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2338
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setAfcChannelAllowance is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2343
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2344
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2345
    throw p0
.end method

.method public setCoexUnsafeChannels([Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;I)V
    .registers 6

    .line 2691
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2692
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2694
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 2695
    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 2696
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2697
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x28

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 2701
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_28

    .line 2704
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2705
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_28
    move-exception p0

    goto :goto_32

    .line 2699
    :cond_2a
    :try_start_2a
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setCoexUnsafeChannels is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_28

    .line 2704
    :goto_32
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2705
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2706
    throw p0
.end method

.method public setCountryCode([B)V
    .registers 6

    .line 2721
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2722
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2724
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x2

    .line 2725
    filled-new-array {v2}, [I

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 2726
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x29

    invoke-interface {p0, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 2730
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_2a

    .line 2733
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2734
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2a
    move-exception p0

    goto :goto_34

    .line 2728
    :cond_2c
    :try_start_2c
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setCountryCode is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    .line 2733
    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2734
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2735
    throw p0
.end method

.method public setLatencyMode(I)V
    .registers 5

    .line 2751
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2752
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2754
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2755
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2756
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2a

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2760
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2763
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2764
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2758
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setLatencyMode is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2763
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2764
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2765
    throw p0
.end method

.method public setMloMode(I)V
    .registers 5

    .line 2970
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2971
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2973
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2974
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2975
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x31

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2979
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2982
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2983
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2977
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setMloMode is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2982
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2983
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2984
    throw p0
.end method

.method public setMultiStaPrimaryConnection(Ljava/lang/String;)V
    .registers 5

    .line 2786
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2787
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2789
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2790
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2791
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2b

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2795
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2798
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2799
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2793
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setMultiStaPrimaryConnection is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2798
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2799
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2800
    throw p0
.end method

.method public setMultiStaUseCase(B)V
    .registers 5

    .line 2814
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2815
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2817
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2818
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeByte(B)V

    .line 2819
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2c

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 2823
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 2826
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2827
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 2821
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setMultiStaUseCase is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 2826
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2827
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2828
    throw p0
.end method

.method public setVoipMode(I)V
    .registers 5

    .line 3050
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 3051
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 3053
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 3054
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3055
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x33

    const/4 v2, 0x0

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 3059
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_25

    .line 3062
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3063
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 3057
    :cond_27
    :try_start_27
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method setVoipMode is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_25

    .line 3062
    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 3063
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 3064
    throw p0
.end method

.method public startLoggingToDebugRingBuffer(Ljava/lang/String;III)V
    .registers 8

    .line 2849
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2850
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2852
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2853
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2854
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2855
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2856
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2857
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 p1, 0x2d

    const/4 p2, 0x0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_30

    .line 2861
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_2e

    .line 2864
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2865
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2e
    move-exception p0

    goto :goto_38

    .line 2859
    :cond_30
    :try_start_30
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method startLoggingToDebugRingBuffer is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_2e

    .line 2864
    :goto_38
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2865
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2866
    throw p0
.end method

.method public stopLoggingToDebugRingBuffer()V
    .registers 5

    .line 2879
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2880
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2882
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2883
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x2e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_24

    .line 2887
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_22

    .line 2890
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2891
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_22
    move-exception p0

    goto :goto_2c

    .line 2885
    :cond_24
    :try_start_24
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method stopLoggingToDebugRingBuffer is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_22

    .line 2890
    :goto_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2891
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2892
    throw p0
.end method

.method public triggerSubsystemRestart()V
    .registers 5

    .line 2913
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 2914
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 2916
    :try_start_8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2917
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v2, 0x2f

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_24

    .line 2921
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_22

    .line 2924
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2925
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_22
    move-exception p0

    goto :goto_2c

    .line 2919
    :cond_24
    :try_start_24
    new-instance p0, Landroid/os/RemoteException;

    const-string v2, "Method triggerSubsystemRestart is unimplemented."

    invoke-direct {p0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_22

    .line 2924
    :goto_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 2925
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 2926
    throw p0
.end method
