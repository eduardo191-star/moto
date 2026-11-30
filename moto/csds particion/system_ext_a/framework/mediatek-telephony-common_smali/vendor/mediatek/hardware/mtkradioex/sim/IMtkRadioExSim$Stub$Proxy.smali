.class Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
.super Ljava/lang/Object;
.source "IMtkRadioExSim.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;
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

    .line 728
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 731
    const/4 v0, -0x1

    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedVersion:I

    .line 732
    const-string v0, "-1"

    iput-object v0, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedHash:Ljava/lang/String;

    .line 729
    iput-object p1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 730
    return-void
.end method


# virtual methods
.method public blacklist activateUiccCard(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 759
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 761
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 762
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 763
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 764
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_2b

    .line 765
    .local v1, "_status":Z
    if-eqz v1, :cond_23

    .line 770
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 771
    nop

    .line 772
    return-void

    .line 766
    .restart local v1    # "_status":Z
    :cond_23
    :try_start_23
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method activateUiccCard is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2b

    .line 770
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2b
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 771
    throw v1
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 735
    iget-object v0, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public blacklist deactivateUiccCard(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 775
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 777
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 778
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 779
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 780
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x3

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_2b

    .line 781
    .local v1, "_status":Z
    if-eqz v1, :cond_23

    .line 786
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 787
    nop

    .line 788
    return-void

    .line 782
    .restart local v1    # "_status":Z
    :cond_23
    :try_start_23
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method deactivateUiccCard is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2b

    .line 786
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2b
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 787
    throw v1
.end method

.method public blacklist deleteUPBEntry(IIIII)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "entryType"    # I
    .param p3, "adnIndex"    # I
    .param p4, "entryIndex"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 791
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 793
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 794
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 795
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 796
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 797
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 798
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 799
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_34

    .line 800
    .local v1, "_status":Z
    if-eqz v1, :cond_2c

    .line 805
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 806
    nop

    .line 807
    return-void

    .line 801
    .restart local v1    # "_status":Z
    :cond_2c
    :try_start_2c
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method deleteUPBEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "entryType":I
    .end local p3    # "adnIndex":I
    .end local p4    # "entryIndex":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_34

    .line 805
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "entryType":I
    .restart local p3    # "adnIndex":I
    .restart local p4    # "entryIndex":I
    .restart local p5    # "clientId":I
    :catchall_34
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 806
    throw v1
.end method

.method public blacklist doGeneralSimAuthentication(ILvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;I)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "simAuth"    # Lvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 810
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 812
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 813
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 814
    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 815
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 816
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x5

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 817
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 822
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 823
    nop

    .line 824
    return-void

    .line 818
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method doGeneralSimAuthentication is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "simAuth":Lvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 822
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "simAuth":Lvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 823
    throw v1
.end method

.method public blacklist editUPBEntry(I[Ljava/lang/String;I)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "data"    # [Ljava/lang/String;
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 827
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 829
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 830
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 831
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 832
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 833
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x6

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_2e

    .line 834
    .local v1, "_status":Z
    if-eqz v1, :cond_26

    .line 839
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 840
    nop

    .line 841
    return-void

    .line 835
    .restart local v1    # "_status":Z
    :cond_26
    :try_start_26
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method editUPBEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "data":[Ljava/lang/String;
    .end local p3    # "clientId":I
    throw v2
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_2e

    .line 839
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "data":[Ljava/lang/String;
    .restart local p3    # "clientId":I
    :catchall_2e
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 840
    throw v1
.end method

.method public blacklist getATR(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 844
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 846
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 847
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 848
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 849
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x7

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_2b

    .line 850
    .local v1, "_status":Z
    if-eqz v1, :cond_23

    .line 855
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 856
    nop

    .line 857
    return-void

    .line 851
    .restart local v1    # "_status":Z
    :cond_23
    :try_start_23
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getATR is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2b

    .line 855
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2b
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 856
    throw v1
.end method

.method public blacklist getCurrentUiccCardProvisioningStatus(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 860
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 862
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 863
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 864
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 865
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x8

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 866
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 871
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 872
    nop

    .line 873
    return-void

    .line 867
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getCurrentUiccCardProvisioningStatus is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 871
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 872
    throw v1
.end method

.method public blacklist getIccid(II)V
    .registers 7
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 743
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 745
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 746
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 747
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 748
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v1, v3, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_2a

    .line 749
    .local v1, "_status":Z
    if-eqz v1, :cond_22

    .line 754
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 755
    nop

    .line 756
    return-void

    .line 750
    .restart local v1    # "_status":Z
    :cond_22
    :try_start_22
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getIccid is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_2a

    .line 754
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2a
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 755
    throw v1
.end method

.method public blacklist getInterfaceDescriptor()Ljava/lang/String;
    .registers 2

    .line 739
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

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

    .line 1467
    :try_start_1
    const-string v0, "-1"

    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedHash:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 1468
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1469
    .local v0, "data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_42

    .line 1471
    .local v1, "reply":Landroid/os/Parcel;
    :try_start_17
    sget-object v2, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1472
    iget-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const v3, 0xfffffe

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 1473
    .local v2, "_status":Z
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1474
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedHash:Ljava/lang/String;
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_36

    .line 1476
    .end local v2    # "_status":Z
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1477
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1478
    goto :goto_3e

    .line 1476
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    :catchall_36
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1477
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1478
    throw v2

    .line 1480
    .end local v0    # "data":Landroid/os/Parcel;
    .end local v1    # "reply":Landroid/os/Parcel;
    :cond_3e
    :goto_3e
    iget-object v0, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedHash:Ljava/lang/String;
    :try_end_40
    .catchall {:try_start_2f .. :try_end_40} :catchall_42

    monitor-exit p0

    return-object v0

    .line 1466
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

    .line 1450
    iget v0, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedVersion:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_38

    .line 1451
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1452
    .local v0, "data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1454
    .local v1, "reply":Landroid/os/Parcel;
    :try_start_11
    sget-object v2, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1455
    iget-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const v3, 0xffffff

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 1456
    .local v2, "_status":Z
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 1457
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedVersion:I
    :try_end_29
    .catchall {:try_start_11 .. :try_end_29} :catchall_30

    .line 1459
    .end local v2    # "_status":Z
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1460
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1461
    goto :goto_38

    .line 1459
    :catchall_30
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 1460
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1461
    throw v2

    .line 1463
    .end local v0    # "data":Landroid/os/Parcel;
    .end local v1    # "reply":Landroid/os/Parcel;
    :cond_38
    :goto_38
    iget v0, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mCachedVersion:I

    return v0
.end method

.method public blacklist getPhoneBookMemStorage(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 876
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 878
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 879
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 880
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 881
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x9

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 882
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 887
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 888
    nop

    .line 889
    return-void

    .line 883
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getPhoneBookMemStorage is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 887
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 888
    throw v1
.end method

.method public blacklist getPhoneBookStringsLength(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 892
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 894
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 895
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 896
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 897
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xa

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 898
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 903
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 904
    nop

    .line 905
    return-void

    .line 899
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getPhoneBookStringsLength is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 903
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 904
    throw v1
.end method

.method public blacklist getSimTypeInfo(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1417
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1419
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1420
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1421
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1422
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x28

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1423
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1428
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1429
    nop

    .line 1430
    return-void

    .line 1424
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method getSimTypeInfo is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1428
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1429
    throw v1
.end method

.method public blacklist handleStkCallSetupRequestFromSimWithResCode(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "resultCode"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 908
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 910
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 911
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 912
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 913
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 914
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xb

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 915
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 920
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 921
    nop

    .line 922
    return-void

    .line 916
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method handleStkCallSetupRequestFromSimWithResCode is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "resultCode":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 920
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "resultCode":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 921
    throw v1
.end method

.method public blacklist queryNetworkLock(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "category"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 925
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 927
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 928
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 929
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 930
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 931
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xc

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 932
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 937
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 938
    nop

    .line 939
    return-void

    .line 933
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method queryNetworkLock is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "category":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 937
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "category":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 938
    throw v1
.end method

.method public blacklist queryPhbStorageInfo(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "type"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 942
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 944
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 945
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 946
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 947
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 948
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xd

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 949
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 954
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 955
    nop

    .line 956
    return-void

    .line 950
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method queryPhbStorageInfo is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "type":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 954
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "type":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 955
    throw v1
.end method

.method public blacklist queryUPBAvailable(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "eftype"    # I
    .param p3, "fileIndex"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 959
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 961
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 962
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 963
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 964
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 965
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 966
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xe

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 967
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 972
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 973
    nop

    .line 974
    return-void

    .line 968
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method queryUPBAvailable is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "eftype":I
    .end local p3    # "fileIndex":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 972
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "eftype":I
    .restart local p3    # "fileIndex":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 973
    throw v1
.end method

.method public blacklist queryUPBCapability(II)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1304
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1306
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1307
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1308
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1309
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x21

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

    const-string v3, "Method queryUPBCapability is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "clientId":I
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1315
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "clientId":I
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1316
    throw v1
.end method

.method public blacklist readPhbEntry(IIIII)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "type"    # I
    .param p3, "bIndex"    # I
    .param p4, "eIndex"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 977
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 979
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 980
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 981
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 982
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 983
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 984
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 985
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xf

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 986
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 991
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 992
    nop

    .line 993
    return-void

    .line 987
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readPhbEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "type":I
    .end local p3    # "bIndex":I
    .end local p4    # "eIndex":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 991
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "type":I
    .restart local p3    # "bIndex":I
    .restart local p4    # "eIndex":I
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 992
    throw v1
.end method

.method public blacklist readPhoneBookEntryExt(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "index1"    # I
    .param p3, "index2"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 996
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 998
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 999
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1000
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1001
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1002
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1003
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x10

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1004
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1009
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1010
    nop

    .line 1011
    return-void

    .line 1005
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readPhoneBookEntryExt is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "index1":I
    .end local p3    # "index2":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1009
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "index1":I
    .restart local p3    # "index2":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1010
    throw v1
.end method

.method public blacklist readUPBAasList(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "startIndex"    # I
    .param p3, "endIndex"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1014
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1016
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1017
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1018
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1019
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1020
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1021
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x11

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1022
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1027
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1028
    nop

    .line 1029
    return-void

    .line 1023
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readUPBAasList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "startIndex":I
    .end local p3    # "endIndex":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1027
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "startIndex":I
    .restart local p3    # "endIndex":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1028
    throw v1
.end method

.method public blacklist readUPBAnrEntry(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "fileIndex"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1032
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1034
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1035
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1036
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1037
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1038
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1039
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x12

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1040
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1045
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1046
    nop

    .line 1047
    return-void

    .line 1041
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readUPBAnrEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "adnIndex":I
    .end local p3    # "fileIndex":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1045
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "adnIndex":I
    .restart local p3    # "fileIndex":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1046
    throw v1
.end method

.method public blacklist readUPBEmailEntry(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "fileIndex"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1050
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1052
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1053
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1054
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1055
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1056
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1057
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x13

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1058
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1063
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1064
    nop

    .line 1065
    return-void

    .line 1059
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readUPBEmailEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "adnIndex":I
    .end local p3    # "fileIndex":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1063
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "adnIndex":I
    .restart local p3    # "fileIndex":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1064
    throw v1
.end method

.method public blacklist readUPBGasList(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "startIndex"    # I
    .param p3, "endIndex"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1068
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1070
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1071
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1072
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1073
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1074
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1075
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x14

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1076
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1081
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1082
    nop

    .line 1083
    return-void

    .line 1077
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readUPBGasList is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "startIndex":I
    .end local p3    # "endIndex":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1081
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "startIndex":I
    .restart local p3    # "endIndex":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1082
    throw v1
.end method

.method public blacklist readUPBGrpEntry(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1086
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1088
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1089
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1090
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1091
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1092
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x15

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1093
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1098
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1099
    nop

    .line 1100
    return-void

    .line 1094
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readUPBGrpEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "adnIndex":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1098
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "adnIndex":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1099
    throw v1
.end method

.method public blacklist readUPBSneEntry(IIII)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "fileIndex"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1103
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1105
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1106
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1107
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1108
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1109
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1110
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x16

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1111
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1116
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1117
    nop

    .line 1118
    return-void

    .line 1112
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method readUPBSneEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "adnIndex":I
    .end local p3    # "fileIndex":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1116
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "adnIndex":I
    .restart local p3    # "fileIndex":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1117
    throw v1
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1355
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1357
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1358
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x24

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_26

    .line 1359
    .local v1, "_status":Z
    if-eqz v1, :cond_1e

    .line 1364
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1365
    nop

    .line 1366
    return-void

    .line 1360
    .restart local v1    # "_status":Z
    :cond_1e
    :try_start_1e
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method responseAcknowledgementMtk is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    throw v2
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_26

    .line 1364
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    :catchall_26
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1365
    throw v1
.end method

.method public blacklist sendRsuRequest(ILvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;I)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "rri"    # Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1121
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1123
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1124
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1125
    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1126
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1127
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x17

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_30

    .line 1128
    .local v1, "_status":Z
    if-eqz v1, :cond_28

    .line 1133
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1134
    nop

    .line 1135
    return-void

    .line 1129
    .restart local v1    # "_status":Z
    :cond_28
    :try_start_28
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method sendRsuRequest is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "rri":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;
    .end local p3    # "clientId":I
    throw v2
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_30

    .line 1133
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "rri":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;
    .restart local p3    # "clientId":I
    :catchall_30
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1134
    throw v1
.end method

.method public blacklist sendVsimNotification(IIIII)V
    .registers 11
    .param p1, "serial"    # I
    .param p2, "transactionId"    # I
    .param p3, "eventId"    # I
    .param p4, "simType"    # I
    .param p5, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1138
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1140
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1141
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1142
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1143
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1144
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1145
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1146
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x18

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_35

    .line 1147
    .local v1, "_status":Z
    if-eqz v1, :cond_2d

    .line 1152
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1153
    nop

    .line 1154
    return-void

    .line 1148
    .restart local v1    # "_status":Z
    :cond_2d
    :try_start_2d
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method sendVsimNotification is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "transactionId":I
    .end local p3    # "eventId":I
    .end local p4    # "simType":I
    .end local p5    # "clientId":I
    throw v2
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_35

    .line 1152
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "transactionId":I
    .restart local p3    # "eventId":I
    .restart local p4    # "simType":I
    .restart local p5    # "clientId":I
    :catchall_35
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1153
    throw v1
.end method

.method public blacklist sendVsimOperation(IIIII[BI)V
    .registers 13
    .param p1, "serial"    # I
    .param p2, "transactionId"    # I
    .param p3, "eventId"    # I
    .param p4, "result"    # I
    .param p5, "dataLength"    # I
    .param p6, "data"    # [B
    .param p7, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1157
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1159
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1160
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1161
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1162
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1163
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1164
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1165
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 1166
    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeInt(I)V

    .line 1167
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x19

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_3b

    .line 1168
    .local v1, "_status":Z
    if-eqz v1, :cond_33

    .line 1173
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1174
    nop

    .line 1175
    return-void

    .line 1169
    .restart local v1    # "_status":Z
    :cond_33
    :try_start_33
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method sendVsimOperation is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "transactionId":I
    .end local p3    # "eventId":I
    .end local p4    # "result":I
    .end local p5    # "dataLength":I
    .end local p6    # "data":[B
    .end local p7    # "clientId":I
    throw v2
    :try_end_3b
    .catchall {:try_start_33 .. :try_end_3b} :catchall_3b

    .line 1173
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "transactionId":I
    .restart local p3    # "eventId":I
    .restart local p4    # "result":I
    .restart local p5    # "dataLength":I
    .restart local p6    # "data":[B
    .restart local p7    # "clientId":I
    :catchall_3b
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1174
    throw v1
.end method

.method public blacklist setNetworkLock(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 14
    .param p1, "serial"    # I
    .param p2, "category"    # I
    .param p3, "lockop"    # I
    .param p4, "password"    # Ljava/lang/String;
    .param p5, "data_imsi"    # Ljava/lang/String;
    .param p6, "gid1"    # Ljava/lang/String;
    .param p7, "gid2"    # Ljava/lang/String;
    .param p8, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1178
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1180
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1181
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1182
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1183
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1184
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1185
    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1186
    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1187
    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1188
    invoke-virtual {v0, p8}, Landroid/os/Parcel;->writeInt(I)V

    .line 1189
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1a

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_3e

    .line 1190
    .local v1, "_status":Z
    if-eqz v1, :cond_36

    .line 1195
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1196
    nop

    .line 1197
    return-void

    .line 1191
    .restart local v1    # "_status":Z
    :cond_36
    :try_start_36
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setNetworkLock is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "category":I
    .end local p3    # "lockop":I
    .end local p4    # "password":Ljava/lang/String;
    .end local p5    # "data_imsi":Ljava/lang/String;
    .end local p6    # "gid1":Ljava/lang/String;
    .end local p7    # "gid2":Ljava/lang/String;
    .end local p8    # "clientId":I
    throw v2
    :try_end_3e
    .catchall {:try_start_36 .. :try_end_3e} :catchall_3e

    .line 1195
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "category":I
    .restart local p3    # "lockop":I
    .restart local p4    # "password":Ljava/lang/String;
    .restart local p5    # "data_imsi":Ljava/lang/String;
    .restart local p6    # "gid1":Ljava/lang/String;
    .restart local p7    # "gid2":Ljava/lang/String;
    .restart local p8    # "clientId":I
    :catchall_3e
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1196
    throw v1
.end method

.method public blacklist setPhoneBookMemStorage(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "storage"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1200
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1202
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1203
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1204
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1205
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1206
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1207
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1b

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1208
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1213
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1214
    nop

    .line 1215
    return-void

    .line 1209
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setPhoneBookMemStorage is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "storage":Ljava/lang/String;
    .end local p3    # "password":Ljava/lang/String;
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1213
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "storage":Ljava/lang/String;
    .restart local p3    # "password":Ljava/lang/String;
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1214
    throw v1
.end method

.method public blacklist setPhonebookReady(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "ready"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1218
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1220
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1221
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1222
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1223
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1224
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1c

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1225
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1230
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1231
    nop

    .line 1232
    return-void

    .line 1226
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setPhonebookReady is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "ready":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1230
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "ready":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1231
    throw v1
.end method

.method public blacklist setResponseFunctionsMtk(Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;)V
    .registers 8
    .param p1, "radioResponse"    # Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;
    .param p2, "radioIndication"    # Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1369
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1371
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1372
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1373
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1374
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x25

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1375
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1380
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1381
    nop

    .line 1382
    return-void

    .line 1376
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setResponseFunctionsMtk is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;
    .end local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1380
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;
    .restart local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1381
    throw v1
.end method

.method public blacklist setResponseFunctionsRsu(Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;)V
    .registers 8
    .param p1, "radioResponse"    # Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
    .param p2, "radioIndication"    # Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1385
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1387
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1388
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1389
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1390
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x26

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1391
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1396
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1397
    nop

    .line 1398
    return-void

    .line 1392
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setResponseFunctionsRsu is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
    .end local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1396
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
    .restart local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1397
    throw v1
.end method

.method public blacklist setResponseFunctionsSE(Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;)V
    .registers 8
    .param p1, "radioResponse"    # Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;
    .param p2, "radioIndication"    # Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1401
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1403
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1404
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1405
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1406
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x27

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_2c

    .line 1407
    .local v1, "_status":Z
    if-eqz v1, :cond_24

    .line 1412
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1413
    nop

    .line 1414
    return-void

    .line 1408
    .restart local v1    # "_status":Z
    :cond_24
    :try_start_24
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method setResponseFunctionsSE is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;
    .end local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;
    throw v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2c

    .line 1412
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "radioResponse":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;
    .restart local p2    # "radioIndication":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;
    :catchall_2c
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1413
    throw v1
.end method

.method public blacklist setSimPower(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1235
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1237
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1238
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1239
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1240
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1241
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1d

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

    const-string v3, "Method setSimPower is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1247
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1248
    throw v1
.end method

.method public blacklist supplyDepersonalization(ILjava/lang/String;II)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "netPin"    # Ljava/lang/String;
    .param p3, "type"    # I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1320
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1322
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1323
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1324
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1325
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1326
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1327
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x22

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1328
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1333
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1334
    nop

    .line 1335
    return-void

    .line 1329
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method supplyDepersonalization is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "netPin":Ljava/lang/String;
    .end local p3    # "type":I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1333
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "netPin":Ljava/lang/String;
    .restart local p3    # "type":I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1334
    throw v1
.end method

.method public blacklist supplyDeviceNetworkDepersonalization(ILjava/lang/String;I)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "pwd"    # Ljava/lang/String;
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1338
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1340
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1341
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1342
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1343
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1344
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x23

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1345
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1350
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1351
    nop

    .line 1352
    return-void

    .line 1346
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method supplyDeviceNetworkDepersonalization is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "pwd":Ljava/lang/String;
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1350
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "pwd":Ljava/lang/String;
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1351
    throw v1
.end method

.method public blacklist switchSimType(III)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1433
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1435
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1436
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1437
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1438
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1439
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x29

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_2f

    .line 1440
    .local v1, "_status":Z
    if-eqz v1, :cond_27

    .line 1445
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1446
    nop

    .line 1447
    return-void

    .line 1441
    .restart local v1    # "_status":Z
    :cond_27
    :try_start_27
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method switchSimType is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "mode":I
    .end local p3    # "clientId":I
    throw v2
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_2f

    .line 1445
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "mode":I
    .restart local p3    # "clientId":I
    :catchall_2f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1446
    throw v1
.end method

.method public blacklist writePhbEntry(ILvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;I)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "phbEntry"    # Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1252
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1254
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1255
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1256
    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1257
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1258
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1e

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_30

    .line 1259
    .local v1, "_status":Z
    if-eqz v1, :cond_28

    .line 1264
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1265
    nop

    .line 1266
    return-void

    .line 1260
    .restart local v1    # "_status":Z
    :cond_28
    :try_start_28
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method writePhbEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "phbEntry":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    .end local p3    # "clientId":I
    throw v2
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_30

    .line 1264
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "phbEntry":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    .restart local p3    # "clientId":I
    :catchall_30
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1265
    throw v1
.end method

.method public blacklist writePhoneBookEntryExt(ILvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;I)V
    .registers 9
    .param p1, "serial"    # I
    .param p2, "phbEntryExt"    # Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    .param p3, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1269
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1271
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1272
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1273
    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1274
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1275
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1f

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_30

    .line 1276
    .local v1, "_status":Z
    if-eqz v1, :cond_28

    .line 1281
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1282
    nop

    .line 1283
    return-void

    .line 1277
    .restart local v1    # "_status":Z
    :cond_28
    :try_start_28
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method writePhoneBookEntryExt is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "phbEntryExt":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    .end local p3    # "clientId":I
    throw v2
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_30

    .line 1281
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "phbEntryExt":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    .restart local p3    # "clientId":I
    :catchall_30
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1282
    throw v1
.end method

.method public blacklist writeUPBGrpEntry(II[II)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "grpIds"    # [I
    .param p4, "clientId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1286
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 1288
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_8
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1289
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1290
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1291
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 1292
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1293
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x20

    invoke-interface {v1, v4, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_32

    .line 1294
    .local v1, "_status":Z
    if-eqz v1, :cond_2a

    .line 1299
    .end local v1    # "_status":Z
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1300
    nop

    .line 1301
    return-void

    .line 1295
    .restart local v1    # "_status":Z
    :cond_2a
    :try_start_2a
    new-instance v2, Landroid/os/RemoteException;

    const-string v3, "Method writeUPBGrpEntry is unimplemented."

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_data":Landroid/os/Parcel;
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .end local p1    # "serial":I
    .end local p2    # "adnIndex":I
    .end local p3    # "grpIds":[I
    .end local p4    # "clientId":I
    throw v2
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_32

    .line 1299
    .end local v1    # "_status":Z
    .restart local v0    # "_data":Landroid/os/Parcel;
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    .restart local p1    # "serial":I
    .restart local p2    # "adnIndex":I
    .restart local p3    # "grpIds":[I
    .restart local p4    # "clientId":I
    :catchall_32
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 1300
    throw v1
.end method
