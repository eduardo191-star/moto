.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;
.super Landroid/os/HwBinder;
.source "IWifiEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 474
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

    .line 529
    new-instance p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 530
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->pid:I

    const-wide/16 v0, 0x0

    .line 531
    iput-wide v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->ptr:J

    const/4 v0, 0x0

    .line 532
    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->arch:I

    return-object p0
.end method

.method public final getHashChain()Ljava/util/ArrayList;
    .registers 4

    .line 503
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
        -0x29t
        -0x71t
        0x1ct
        0x16t
        -0x64t
        -0x9t
        -0x17t
        0x2dt
        -0x21t
        0x49t
        -0x20t
        -0x4at
        -0x5et
        -0x4at
        -0x2bt
        0x56t
        0x67t
        0x30t
        -0x18t
        0x8t
        0x5at
        0x56t
        -0x52t
        -0x3t
        -0x6ft
        0x40t
        -0x39t
        0x6bt
        0x10t
        0x7bt
        -0x4dt
        0x5dt
    .end array-data

    :array_34
    .array-data 1
        0x5et
        -0x2at
        0x76t
        0xct
        -0x19t
        0x7et
        -0x7ct
        -0x44t
        0x6ct
        0x49t
        -0x2ft
        -0x54t
        -0x4dt
        -0x9t
        -0x28t
        0x11t
        0x7ct
        -0x6ft
        0x76t
        -0x4dt
        -0x10t
        0x65t
        0x14t
        -0x44t
        0x44t
        -0x53t
        0x3at
        -0x8t
        0x4ct
        -0x80t
        -0x24t
        -0x2t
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

    .line 482
    new-instance p0, Ljava/util/ArrayList;

    const-string v0, "android.hardware.wifi@1.0::IWifiEventCallback"

    const-string v1, "android.hidl.base@1.0::IBase"

    const-string v2, "android.hardware.wifi@1.5::IWifiEventCallback"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public final interfaceDescriptor()Ljava/lang/String;
    .registers 1

    .line 497
    const-string p0, "android.hardware.wifi@1.5::IWifiEventCallback"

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

    .line 539
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 11

    const/4 p4, 0x1

    .line 569
    const-string v0, "android.hardware.wifi@1.0::IWifiEventCallback"

    if-eq p1, p4, :cond_ef

    const/4 p4, 0x2

    if-eq p1, p4, :cond_e8

    const/4 p4, 0x3

    if-eq p1, p4, :cond_d9

    const/4 p4, 0x4

    if-eq p1, p4, :cond_c8

    const/4 p4, 0x0

    const-string v0, "android.hidl.base@1.0::IBase"

    sparse-switch p1, :sswitch_data_f6

    return-void

    .line 710
    :sswitch_15
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 712
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->notifySyspropsChanged()V

    return-void

    .line 699
    :sswitch_1c
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 701
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->getDebugInfo()Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    move-result-object p0

    .line 702
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 703
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 704
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 689
    :sswitch_2d
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 691
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->ping()V

    .line 692
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 693
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 676
    :sswitch_3a
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 678
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->setHALInstrumentation()V

    return-void

    .line 642
    :sswitch_41
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 644
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 645
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 647
    new-instance p1, Landroid/os/HwBlob;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Landroid/os/HwBlob;-><init>(I)V

    .line 649
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const-wide/16 v0, 0x8

    .line 650
    invoke-virtual {p1, v0, v1, p2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc

    .line 651
    invoke-virtual {p1, v0, v1, p4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 652
    new-instance v0, Landroid/os/HwBlob;

    mul-int/lit8 v1, p2, 0x20

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    :goto_67
    if-ge p4, p2, :cond_85

    mul-int/lit8 v1, p4, 0x20

    int-to-long v1, v1

    .line 656
    invoke-virtual {p0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-eqz v3, :cond_7f

    .line 658
    array-length v4, v3

    const/16 v5, 0x20

    if-ne v4, v5, :cond_7f

    .line 662
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_67

    .line 659
    :cond_7f
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_85
    const-wide/16 v1, 0x0

    .line 666
    invoke-virtual {p1, v1, v2, v0}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 668
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 670
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 631
    :sswitch_91
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 633
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    .line 634
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 635
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 636
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 619
    :sswitch_a2
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 621
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 622
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 623
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 624
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 625
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 608
    :sswitch_b7
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 610
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 611
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 612
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 613
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 598
    :cond_c8
    const-string p1, "android.hardware.wifi@1.5::IWifiEventCallback"

    invoke-virtual {p2, p1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 600
    new-instance p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 601
    invoke-virtual {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 602
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback;->onSubsystemRestart(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V

    return-void

    .line 588
    :cond_d9
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 590
    new-instance p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    invoke-direct {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;-><init>()V

    .line 591
    invoke-virtual {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 592
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;->onFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V

    return-void

    .line 580
    :cond_e8
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 582
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;->onStop()V

    return-void

    .line 572
    :cond_ef
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 574
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;->onStart()V

    return-void

    :sswitch_data_f6
    .sparse-switch
        0xf43484e -> :sswitch_b7
        0xf444247 -> :sswitch_a2
        0xf445343 -> :sswitch_91
        0xf485348 -> :sswitch_41
        0xf494e54 -> :sswitch_3a
        0xf504e47 -> :sswitch_2d
        0xf524546 -> :sswitch_1c
        0xf535953 -> :sswitch_15
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 0
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 551
    const-string v0, "android.hardware.wifi@1.5::IWifiEventCallback"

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

    .line 563
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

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
