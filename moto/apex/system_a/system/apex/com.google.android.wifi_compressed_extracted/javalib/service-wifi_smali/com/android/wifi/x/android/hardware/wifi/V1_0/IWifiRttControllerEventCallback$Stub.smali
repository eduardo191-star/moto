.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;
.super Landroid/os/HwBinder;
.source "IWifiRttControllerEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 433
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

    .line 486
    new-instance p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 487
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->pid:I

    const-wide/16 v0, 0x0

    .line 488
    iput-wide v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->ptr:J

    const/4 v0, 0x0

    .line 489
    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->arch:I

    return-object p0
.end method

.method public final getHashChain()Ljava/util/ArrayList;
    .registers 3

    .line 461
    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0x20

    new-array v1, v0, [B

    fill-array-data v1, :array_1a

    new-array v0, v0, [B

    fill-array-data v0, :array_2e

    filled-new-array {v1, v0}, [[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    :array_1a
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

    :array_2e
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
    .registers 3

    .line 441
    new-instance p0, Ljava/util/ArrayList;

    const-string v0, "android.hardware.wifi@1.0::IWifiRttControllerEventCallback"

    const-string v1, "android.hidl.base@1.0::IBase"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public final interfaceDescriptor()Ljava/lang/String;
    .registers 1

    .line 455
    const-string p0, "android.hardware.wifi@1.0::IWifiRttControllerEventCallback"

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

    .line 496
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 11

    const/4 p4, 0x0

    .line 526
    const-string v0, "android.hidl.base@1.0::IBase"

    sparse-switch p1, :sswitch_data_cc

    return-void

    .line 641
    :sswitch_7
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 643
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->notifySyspropsChanged()V

    return-void

    .line 630
    :sswitch_e
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 632
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->getDebugInfo()Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    move-result-object p0

    .line 633
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 634
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 635
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 620
    :sswitch_1f
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 622
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->ping()V

    .line 623
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 624
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 607
    :sswitch_2c
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 609
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->setHALInstrumentation()V

    return-void

    .line 573
    :sswitch_33
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 575
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 576
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 578
    new-instance p1, Landroid/os/HwBlob;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Landroid/os/HwBlob;-><init>(I)V

    .line 580
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const-wide/16 v0, 0x8

    .line 581
    invoke-virtual {p1, v0, v1, p2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc

    .line 582
    invoke-virtual {p1, v0, v1, p4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 583
    new-instance v0, Landroid/os/HwBlob;

    mul-int/lit8 v1, p2, 0x20

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    :goto_59
    if-ge p4, p2, :cond_77

    mul-int/lit8 v1, p4, 0x20

    int-to-long v1, v1

    .line 587
    invoke-virtual {p0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-eqz v3, :cond_71

    .line 589
    array-length v4, v3

    const/16 v5, 0x20

    if-ne v4, v5, :cond_71

    .line 593
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_59

    .line 590
    :cond_71
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_77
    const-wide/16 v1, 0x0

    .line 597
    invoke-virtual {p1, v1, v2, v0}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 599
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 601
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 562
    :sswitch_83
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 564
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p0

    .line 565
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 566
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 567
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 550
    :sswitch_94
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 552
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 553
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 554
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 555
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 556
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 539
    :sswitch_a9
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 541
    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 542
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 543
    invoke-virtual {p3, p0}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 544
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    return-void

    .line 529
    :sswitch_ba
    const-string p1, "android.hardware.wifi@1.0::IWifiRttControllerEventCallback"

    invoke-virtual {p2, p1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 531
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 532
    invoke-static {p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;

    move-result-object p2

    .line 533
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback;->onResults(ILjava/util/ArrayList;)V

    return-void

    nop

    :sswitch_data_cc
    .sparse-switch
        0x1 -> :sswitch_ba
        0xf43484e -> :sswitch_a9
        0xf444247 -> :sswitch_94
        0xf445343 -> :sswitch_83
        0xf485348 -> :sswitch_33
        0xf494e54 -> :sswitch_2c
        0xf504e47 -> :sswitch_1f
        0xf524546 -> :sswitch_e
        0xf535953 -> :sswitch_7
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 0
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 508
    const-string v0, "android.hardware.wifi@1.0::IWifiRttControllerEventCallback"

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

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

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
