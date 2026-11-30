.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;
.super Landroid/os/HwBinder;
.source "IWifiRttControllerEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 469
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

    .line 526
    new-instance p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 527
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->pid:I

    const-wide/16 v0, 0x0

    .line 528
    iput-wide v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->ptr:J

    const/4 v0, 0x0

    .line 529
    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->arch:I

    return-object p0
.end method

.method public final getHashChain()Ljava/util/ArrayList;
    .registers 5

    .line 499
    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0x20

    new-array v1, v0, [B

    fill-array-data v1, :array_24

    new-array v2, v0, [B

    fill-array-data v2, :array_38

    new-array v3, v0, [B

    fill-array-data v3, :array_4c

    new-array v0, v0, [B

    fill-array-data v0, :array_60

    filled-new-array {v1, v2, v3, v0}, [[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    :array_24
    .array-data 1
        0x53t
        0x7ft
        0xbt
        -0x31t
        -0x51t
        -0x63t
        -0x6ft
        -0x4dt
        0x13t
        0x69t
        -0x7ct
        -0xbt
        -0x18t
        0x5dt
        0x6et
        -0x5bt
        0x59t
        0x77t
        0x17t
        0x26t
        -0x2at
        0x62t
        0x4at
        0x1dt
        0x17t
        -0x3ft
        0x51t
        -0x47t
        -0x37t
        -0xct
        -0x4et
        -0x7t
    .end array-data

    :array_38
    .array-data 1
        -0x4t
        -0x27t
        0x2at
        0x4ct
        -0x77t
        -0x7dt
        0x60t
        0x18t
        0x5dt
        -0x2at
        0x59t
        -0x10t
        -0x5ft
        -0x1dt
        0x0t
        0x1ct
        0x25t
        -0x15t
        0x40t
        -0x4bt
        -0x64t
        0x34t
        0x57t
        -0x3t
        0x23t
        0x5at
        -0x31t
        0x3at
        -0x74t
        0x40t
        0x75t
        0x25t
    .end array-data

    :array_4c
    .array-data 1
        0x72t
        -0x55t
        0x6ft
        0x3et
        0x12t
        0xct
        -0x41t
        0x7t
        -0x56t
        0x6ft
        -0x72t
        -0x79t
        -0x36t
        -0x77t
        0x11t
        0x2bt
        -0x22t
        -0x4dt
        0x6bt
        0x7ft
        -0x45t
        -0x6at
        -0x44t
        -0x1bt
        -0x51t
        0x37t
        0x12t
        0x32t
        0x3at
        -0x48t
        -0x48t
        -0x1at
    .end array-data

    :array_60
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
    .registers 5

    .line 477
    new-instance p0, Ljava/util/ArrayList;

    const-string v0, "android.hardware.wifi@1.0::IWifiRttControllerEventCallback"

    const-string v1, "android.hidl.base@1.0::IBase"

    const-string v2, "android.hardware.wifi@1.6::IWifiRttControllerEventCallback"

    const-string v3, "android.hardware.wifi@1.4::IWifiRttControllerEventCallback"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public final interfaceDescriptor()Ljava/lang/String;
    .registers 1

    .line 493
    const-string p0, "android.hardware.wifi@1.6::IWifiRttControllerEventCallback"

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

    .line 536
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 11

    const/4 p4, 0x1

    if-eq p1, p4, :cond_e5

    const/4 p4, 0x2

    if-eq p1, p4, :cond_d4

    const/4 p4, 0x3

    if-eq p1, p4, :cond_c3

    const/4 p4, 0x0

    .line 566
    const-string v0, "android.hidl.base@1.0::IBase"

    sparse-switch p1, :sswitch_data_f6

    return-void

    .line 701
    :sswitch_10
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 703
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->notifySyspropsChanged()V

    return-void

    .line 690
    :sswitch_17
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 692
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->getDebugInfo()Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    move-result-object p0

    .line 693
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 694
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 695
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 680
    :sswitch_28
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 682
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->ping()V

    .line 683
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 684
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 667
    :sswitch_35
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 669
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->setHALInstrumentation()V

    return-void

    .line 633
    :sswitch_3c
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 635
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 636
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 638
    new-instance p1, Landroid/os/HwBlob;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Landroid/os/HwBlob;-><init>(I)V

    .line 640
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const-wide/16 v0, 0x8

    .line 641
    invoke-virtual {p1, v0, v1, p2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc

    .line 642
    invoke-virtual {p1, v0, v1, p4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 643
    new-instance v0, Landroid/os/HwBlob;

    mul-int/lit8 v1, p2, 0x20

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    :goto_62
    if-ge p4, p2, :cond_80

    mul-int/lit8 v1, p4, 0x20

    int-to-long v1, v1

    .line 647
    invoke-virtual {p0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-eqz v3, :cond_7a

    .line 649
    array-length v4, v3

    const/16 v5, 0x20

    if-ne v4, v5, :cond_7a

    .line 653
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_62

    .line 650
    :cond_7a
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_80
    const-wide/16 v1, 0x0

    .line 657
    invoke-virtual {p1, v1, v2, v0}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 659
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 661
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 622
    :sswitch_8c
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 624
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    .line 625
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 626
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 627
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 610
    :sswitch_9d
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 612
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 613
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 614
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 615
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 616
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 599
    :sswitch_b2
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 601
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 602
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 603
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 604
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 589
    :cond_c3
    const-string p1, "android.hardware.wifi@1.6::IWifiRttControllerEventCallback"

    invoke-virtual {p2, p1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 591
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 592
    invoke-static {p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object p2

    .line 593
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback;->onResults_1_6(ILjava/util/ArrayList;)V

    return-void

    .line 579
    :cond_d4
    const-string p1, "android.hardware.wifi@1.4::IWifiRttControllerEventCallback"

    invoke-virtual {p2, p1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 581
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 582
    invoke-static {p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object p2

    .line 583
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttControllerEventCallback;->onResults_1_4(ILjava/util/ArrayList;)V

    return-void

    .line 569
    :cond_e5
    const-string p1, "android.hardware.wifi@1.0::IWifiRttControllerEventCallback"

    invoke-virtual {p2, p1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 571
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 572
    invoke-static {p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object p2

    .line 573
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback;->onResults(ILjava/util/ArrayList;)V

    return-void

    :sswitch_data_f6
    .sparse-switch
        0xf43484e -> :sswitch_b2
        0xf444247 -> :sswitch_9d
        0xf445343 -> :sswitch_8c
        0xf485348 -> :sswitch_3c
        0xf494e54 -> :sswitch_35
        0xf504e47 -> :sswitch_28
        0xf524546 -> :sswitch_17
        0xf535953 -> :sswitch_10
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 0
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 548
    const-string v0, "android.hardware.wifi@1.6::IWifiRttControllerEventCallback"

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

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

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
