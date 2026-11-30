.class public abstract Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;
.super Landroid/os/HwBinder;
.source "IHostapdCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 525
    invoke-direct {p0}, Landroid/os/HwBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V
    .registers 3

    .line 0
    return-void
.end method

.method public final getDebugInfo()Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;
    .registers 3

    .line 580
    new-instance p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 581
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->pid:I

    const-wide/16 v0, 0x0

    .line 582
    iput-wide v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->ptr:J

    const/4 v0, 0x0

    .line 583
    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->arch:I

    return-object p0
.end method

.method public final getHashChain()Ljava/util/ArrayList;
    .registers 4

    .line 554
    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0x20

    new-array v1, v0, [B

    fill-array-data v1, :array_20

    new-array v2, v0, [B

    fill-array-data v2, :array_34

    new-array v0, v0, [B

    fill-array-data v0, :array_48

    filled-new-array {v1, v2, v0}, [[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    nop

    :array_20
    .array-data 1
        0x6at
        0x31t
        0x52t
        -0x22t
        0x16t
        -0x21t
        -0x59t
        0x1bt
        0x6t
        0x5ct
        0x68t
        0x6et
        -0x7ct
        -0x32t
        -0x75t
        -0x7bt
        0x31t
        0x77t
        0x45t
        -0x40t
        -0x47t
        -0x23t
        -0x71t
        0x47t
        -0x70t
        0x0t
        -0x62t
        -0x3at
        -0x6bt
        0xdt
        -0x6at
        -0x38t
    .end array-data

    :array_34
    .array-data 1
        -0x6ft
        0x3et
        0x66t
        -0x28t
        0x79t
        0xct
        0x4et
        0x49t
        0x49t
        0x50t
        -0xft
        -0x35t
        -0x3et
        0x59t
        0x17t
        0x3bt
        0x45t
        -0x27t
        -0x19t
        -0x41t
        -0x61t
        0x1et
        -0x71t
        -0x40t
        -0x3at
        -0x5dt
        0x62t
        0x31t
        0x28t
        0x29t
        0xft
        0x4dt
    .end array-data

    :array_48
    .array-data 1
        -0x14t
        0x7ft
        -0x29t
        -0x62t
        -0x30t
        0x2dt
        -0x6t
        -0x7bt
        -0x44t
        0x49t
        -0x6ct
        0x26t
        -0x53t
        -0x52t
        0x3et
        -0x42t
        0x23t
        -0x11t
        0x5t
        0x24t
        -0xdt
        -0x33t
        0x69t
        0x57t
        0x13t
        -0x6dt
        0x24t
        -0x48t
        0x3bt
        0x18t
        -0x36t
        0x4ct
    .end array-data
.end method

.method public final interfaceChain()Ljava/util/ArrayList;
    .registers 4

    .line 533
    new-instance p0, Ljava/util/ArrayList;

    const-string v0, "android.hardware.wifi.hostapd@1.1::IHostapdCallback"

    const-string v1, "android.hidl.base@1.0::IBase"

    const-string v2, "android.hardware.wifi.hostapd@1.3::IHostapdCallback"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public final interfaceDescriptor()Ljava/lang/String;
    .registers 1

    .line 548
    const-string p0, "android.hardware.wifi.hostapd@1.3::IHostapdCallback"

    return-object p0
.end method

.method public final linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final notifySyspropsChanged()V
    .registers 1

    .line 590
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 14

    const/4 p4, 0x1

    if-eq p1, p4, :cond_10d

    const/4 p4, 0x2

    const-wide/16 v0, 0x6

    .line 620
    const-string v2, "android.hardware.wifi.hostapd@1.3::IHostapdCallback"

    const-wide/16 v3, 0x0

    const/4 v5, 0x6

    if-eq p1, p4, :cond_e4

    const/4 p4, 0x3

    if-eq p1, p4, :cond_c8

    const/4 p4, 0x0

    const-string v0, "android.hidl.base@1.0::IBase"

    sparse-switch p1, :sswitch_data_11c

    return-void

    .line 776
    :sswitch_17
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 778
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->notifySyspropsChanged()V

    return-void

    .line 765
    :sswitch_1e
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 767
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->getDebugInfo()Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    move-result-object p0

    .line 768
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 769
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 770
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 755
    :sswitch_2f
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 757
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->ping()V

    .line 758
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 759
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 742
    :sswitch_3c
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 744
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->setHALInstrumentation()V

    return-void

    .line 708
    :sswitch_43
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 710
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 711
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 713
    new-instance p1, Landroid/os/HwBlob;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Landroid/os/HwBlob;-><init>(I)V

    .line 715
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const-wide/16 v0, 0x8

    .line 716
    invoke-virtual {p1, v0, v1, p2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc

    .line 717
    invoke-virtual {p1, v0, v1, p4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 718
    new-instance v0, Landroid/os/HwBlob;

    mul-int/lit8 v1, p2, 0x20

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    :goto_69
    if-ge p4, p2, :cond_87

    mul-int/lit8 v1, p4, 0x20

    int-to-long v1, v1

    .line 722
    invoke-virtual {p0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_81

    .line 724
    array-length v6, v5

    const/16 v7, 0x20

    if-ne v6, v7, :cond_81

    .line 728
    invoke-virtual {v0, v1, v2, v5}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_69

    .line 725
    :cond_81
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 732
    :cond_87
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 734
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 736
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 697
    :sswitch_91
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 699
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    .line 700
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 701
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 702
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 685
    :sswitch_a2
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 687
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 688
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 689
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 690
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 691
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 674
    :sswitch_b7
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 676
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 677
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 678
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 679
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 654
    :cond_c8
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 656
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 657
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p3

    .line 658
    new-array p4, v5, [B

    .line 660
    invoke-virtual {p2, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    .line 663
    invoke-virtual {v0, v3, v4, p4, v5}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 667
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p2

    .line 668
    invoke-interface {p0, p1, p3, p4, p2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;->onConnectedClientsChanged(Ljava/lang/String;Ljava/lang/String;[BZ)V

    return-void

    .line 632
    :cond_e4
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    move-wide p3, v0

    .line 634
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 635
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    move-wide v6, v3

    .line 636
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result v3

    .line 637
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result v4

    move p1, v5

    .line 638
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result v5

    move-wide v7, v6

    .line 639
    new-array v6, p1, [B

    .line 641
    invoke-virtual {p2, p3, p4}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object p2

    .line 644
    invoke-virtual {p2, v7, v8, v6, p1}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    move-object v0, p0

    .line 648
    invoke-interface/range {v0 .. v6}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;->onApInstanceInfoChanged(Ljava/lang/String;Ljava/lang/String;III[B)V

    return-void

    :cond_10d
    move-object v0, p0

    .line 623
    const-string p0, "android.hardware.wifi.hostapd@1.1::IHostapdCallback"

    invoke-virtual {p2, p0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 625
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 626
    invoke-interface {v0, p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;->onFailure(Ljava/lang/String;)V

    return-void

    nop

    :sswitch_data_11c
    .sparse-switch
        0xf43484e -> :sswitch_b7
        0xf444247 -> :sswitch_a2
        0xf445343 -> :sswitch_91
        0xf485348 -> :sswitch_43
        0xf494e54 -> :sswitch_3c
        0xf504e47 -> :sswitch_2f
        0xf524546 -> :sswitch_1e
        0xf535953 -> :sswitch_17
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 0
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 602
    const-string v0, "android.hardware.wifi.hostapd@1.3::IHostapdCallback"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public final setHALInstrumentation()V
    .registers 1

    .line 0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "@Stub"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method
