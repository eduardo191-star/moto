.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;
.super Ljava/lang/Object;
.source "IHostapd.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;


# instance fields
.field private mRemote:Landroid/os/IHwBinder;


# direct methods
.method public constructor <init>(Landroid/os/IHwBinder;)V
    .registers 2

    .line 596
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 597
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Landroid/os/IHwBinder;

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-void
.end method


# virtual methods
.method public addAccessPoint(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 629
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 630
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 631
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 632
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 634
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 636
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x1

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 637
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 638
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 640
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 641
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 644
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 645
    throw p0
.end method

.method public addAccessPoint_1_1(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 688
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 689
    const-string v1, "android.hardware.wifi.hostapd@1.1::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 690
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 691
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->writeToParcel(Landroid/os/HwParcel;)V

    .line 693
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 695
    :try_start_15
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 p2, 0x4

    const/4 v1, 0x0

    invoke-interface {p0, p2, v0, p1, v1}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 696
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 697
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 699
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 700
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 703
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2e
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 704
    throw p0
.end method

.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 602
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 617
    invoke-static {p0, p1}, Landroid/os/HidlSupport;->interfacesEqual(Landroid/os/IHwInterface;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 622
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public interfaceChain()Ljava/util/ArrayList;
    .registers 5

    .line 732
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 733
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 735
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 737
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf43484e

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 738
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 739
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 741
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 744
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 745
    throw p0
.end method

.method public interfaceDescriptor()Ljava/lang/String;
    .registers 5

    .line 769
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 770
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 772
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 774
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v2, 0xf445343

    const/4 v3, 0x0

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 775
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 776
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 778
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_26

    .line 781
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_26
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 782
    throw p0
.end method

.method public linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 842
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    invoke-interface {p0, p1, p2, p3}, Landroid/os/IHwBinder;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p0

    return p0
.end method

.method public registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 710
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 711
    const-string v1, "android.hardware.wifi.hostapd@1.1::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 712
    :cond_e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 714
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 716
    :try_start_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 717
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 718
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 720
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 721
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_2f
    .catchall {:try_start_1a .. :try_end_2f} :catchall_33

    .line 724
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_33
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 725
    throw p0
.end method

.method public removeAccessPoint(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
    .registers 5

    .line 651
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 652
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 653
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 655
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 657
    :try_start_12
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-interface {p0, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 658
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 659
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 661
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;-><init>()V

    .line 662
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_2b

    .line 665
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    return-object p0

    :catchall_2b
    move-exception p0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 666
    throw p0
.end method

.method public terminate()V
    .registers 5

    .line 672
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 673
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 675
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 677
    :try_start_f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 678
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_1d

    .line 680
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    return-void

    :catchall_1d
    move-exception p0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 681
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 608
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$Proxy;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "@Proxy"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_15} :catch_16

    return-object p0

    .line 612
    :catch_16
    const-string p0, "[class or subclass of android.hardware.wifi.hostapd@1.1::IHostapd]@Proxy"

    return-object p0
.end method
