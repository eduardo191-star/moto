.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;
.super Landroid/os/HwBinder;
.source "ISupplicantP2pIfaceCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1083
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

    .line 1138
    new-instance p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 1139
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->pid:I

    const-wide/16 v0, 0x0

    .line 1140
    iput-wide v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->ptr:J

    const/4 v0, 0x0

    .line 1141
    iput v0, p0, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->arch:I

    return-object p0
.end method

.method public final getHashChain()Ljava/util/ArrayList;
    .registers 4

    .line 1112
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
        -0x16t
        0x46t
        0x59t
        0x70t
        -0x17t
        0x6dt
        -0x6at
        0x5t
        -0x12t
        0x6ft
        0x67t
        0x6t
        -0x4dt
        -0x4bt
        0x12t
        0x72t
        0x6ct
        0x66t
        -0x2et
        0x64t
        0x47t
        0x38t
        -0x53t
        -0x22t
        -0x27t
        0x12t
        -0x74t
        0x73t
        -0x61t
        -0x71t
        -0x75t
        0xct
    .end array-data

    :array_34
    .array-data 1
        -0x75t
        0x63t
        -0xbt
        -0x11t
        -0x5et
        -0x1dt
        -0x42t
        0x3at
        0x7ct
        -0x48t
        -0x5ct
        0x28t
        0x76t
        0xdt
        -0x7et
        0x28t
        0x5at
        0x4at
        -0x49t
        -0x65t
        -0x35t
        -0x22t
        -0x5at
        -0x11t
        -0x70t
        -0x56t
        0x54t
        0x75t
        0x55t
        -0x1bt
        -0x7et
        -0x2ct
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

    .line 1091
    new-instance p0, Ljava/util/ArrayList;

    const-string v0, "android.hardware.wifi.supplicant@1.0::ISupplicantP2pIfaceCallback"

    const-string v1, "android.hidl.base@1.0::IBase"

    const-string v2, "android.hardware.wifi.supplicant@1.4::ISupplicantP2pIfaceCallback"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public final interfaceDescriptor()Ljava/lang/String;
    .registers 1

    .line 1106
    const-string p0, "android.hardware.wifi.supplicant@1.4::ISupplicantP2pIfaceCallback"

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

    .line 1148
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-wide/16 v3, 0x8

    const/16 v5, 0x8

    const/16 v6, 0x20

    .line 1178
    const-string v7, "android.hardware.wifi.supplicant@1.0::ISupplicantP2pIfaceCallback"

    const-wide/16 v8, 0x6

    const-wide/16 v10, 0x0

    const/4 v12, 0x6

    packed-switch p1, :pswitch_data_2b6

    const/4 v5, 0x0

    const-string v7, "android.hidl.base@1.0::IBase"

    sparse-switch p1, :sswitch_data_2de

    return-void

    .line 1664
    :sswitch_1d
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1666
    invoke-virtual {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->notifySyspropsChanged()V

    return-void

    .line 1653
    :sswitch_24
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1655
    invoke-virtual {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->getDebugInfo()Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;

    move-result-object v0

    .line 1656
    invoke-virtual {v2, v5}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1657
    invoke-virtual {v0, v2}, Lcom/android/wifi/x/android/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1658
    invoke-virtual {v2}, Landroid/os/HwParcel;->send()V

    return-void

    .line 1643
    :sswitch_35
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1645
    invoke-virtual {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->ping()V

    .line 1646
    invoke-virtual {v2, v5}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1647
    invoke-virtual {v2}, Landroid/os/HwParcel;->send()V

    return-void

    .line 1630
    :sswitch_42
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1632
    invoke-virtual {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->setHALInstrumentation()V

    return-void

    .line 1596
    :sswitch_49
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1598
    invoke-virtual {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object v0

    .line 1599
    invoke-virtual {v2, v5}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1601
    new-instance v1, Landroid/os/HwBlob;

    const/16 v7, 0x10

    invoke-direct {v1, v7}, Landroid/os/HwBlob;-><init>(I)V

    .line 1603
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 1604
    invoke-virtual {v1, v3, v4, v7}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0xc

    .line 1605
    invoke-virtual {v1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 1606
    new-instance v3, Landroid/os/HwBlob;

    mul-int/lit8 v4, v7, 0x20

    invoke-direct {v3, v4}, Landroid/os/HwBlob;-><init>(I)V

    :goto_6d
    if-ge v5, v7, :cond_89

    mul-int/lit8 v4, v5, 0x20

    int-to-long v8, v4

    .line 1610
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_83

    .line 1612
    array-length v12, v4

    if-ne v12, v6, :cond_83

    .line 1616
    invoke-virtual {v3, v8, v9, v4}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_6d

    .line 1613
    :cond_83
    const-string v0, "Array element is not of the expected length"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1620
    :cond_89
    invoke-virtual {v1, v10, v11, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 1622
    invoke-virtual {v2, v1}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 1624
    invoke-virtual {v2}, Landroid/os/HwParcel;->send()V

    return-void

    .line 1585
    :sswitch_93
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1587
    invoke-virtual {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object v0

    .line 1588
    invoke-virtual {v2, v5}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1589
    invoke-virtual {v2, v0}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1590
    invoke-virtual {v2}, Landroid/os/HwParcel;->send()V

    return-void

    .line 1573
    :sswitch_a4
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1575
    invoke-virtual {v1}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object v3

    .line 1576
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object v1

    .line 1577
    invoke-virtual {v0, v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 1578
    invoke-virtual {v2, v5}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1579
    invoke-virtual {v2}, Landroid/os/HwParcel;->send()V

    return-void

    .line 1562
    :sswitch_b9
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1564
    invoke-virtual {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object v0

    .line 1565
    invoke-virtual {v2, v5}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1566
    invoke-virtual {v2, v0}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 1567
    invoke-virtual {v2}, Landroid/os/HwParcel;->send()V

    return-void

    .line 1505
    :pswitch_ca
    const-string v2, "android.hardware.wifi.supplicant@1.4::ISupplicantP2pIfaceCallback"

    invoke-virtual {v1, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1507
    new-array v2, v12, [B

    .line 1509
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v6

    .line 1512
    invoke-virtual {v6, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    move-object v6, v2

    .line 1516
    new-array v2, v12, [B

    .line 1518
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v7

    .line 1521
    invoke-virtual {v7, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1525
    new-array v7, v5, [B

    .line 1527
    invoke-virtual {v1, v3, v4}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v3

    .line 1530
    invoke-virtual {v3, v10, v11, v7, v5}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1534
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 1535
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt16()S

    move-result v5

    move-object v3, v6

    .line 1536
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt8()B

    move-result v6

    move-object v13, v3

    move-object v3, v7

    .line 1537
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v7

    .line 1538
    new-array v14, v12, [B

    .line 1540
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v8

    .line 1543
    invoke-virtual {v8, v10, v11, v14, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    const/4 v8, 0x2

    .line 1547
    new-array v9, v8, [B

    move-object/from16 p1, v2

    move-object/from16 p3, v3

    const-wide/16 v2, 0x2

    .line 1549
    invoke-virtual {v1, v2, v3}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 1552
    invoke-virtual {v1, v10, v11, v9, v8}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object v1, v13

    move-object v8, v14

    .line 1556
    invoke-interface/range {v0 .. v9}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback;->onR2DeviceFound([B[B[BLjava/lang/String;SBI[B[B)V

    return-void

    .line 1479
    :pswitch_121
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1481
    new-array v2, v12, [B

    .line 1483
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v3

    .line 1486
    invoke-virtual {v3, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1490
    new-array v3, v12, [B

    .line 1492
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 1495
    invoke-virtual {v1, v10, v11, v3, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1499
    invoke-interface {v0, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onStaDeauthorized([B[B)V

    return-void

    .line 1453
    :pswitch_13a
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1455
    new-array v2, v12, [B

    .line 1457
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v3

    .line 1460
    invoke-virtual {v3, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1464
    new-array v3, v12, [B

    .line 1466
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 1469
    invoke-virtual {v1, v10, v11, v3, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1473
    invoke-interface {v0, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onStaAuthorized([B[B)V

    return-void

    .line 1434
    :pswitch_153
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1436
    new-array v2, v12, [B

    .line 1438
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v3

    .line 1441
    invoke-virtual {v3, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1445
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt16()S

    move-result v3

    .line 1446
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt8Vector()Ljava/util/ArrayList;

    move-result-object v1

    .line 1447
    invoke-interface {v0, v2, v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onServiceDiscoveryResponse([BSLjava/util/ArrayList;)V

    return-void

    .line 1413
    :pswitch_16b
    invoke-virtual {v1, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1415
    new-array v2, v12, [B

    .line 1417
    invoke-virtual {v1, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v3

    .line 1420
    invoke-virtual {v3, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    move-object v13, v1

    move-object v1, v2

    .line 1424
    invoke-virtual {v13}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 1425
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt8()B

    move-result v3

    .line 1426
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt16()S

    move-result v4

    .line 1427
    invoke-virtual {v13}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 1428
    invoke-interface/range {v0 .. v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onProvisionDiscoveryCompleted([BZBSLjava/lang/String;)V

    return-void

    :pswitch_18d
    move-object v13, v1

    .line 1395
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1397
    new-array v1, v12, [B

    .line 1399
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v2

    .line 1402
    invoke-virtual {v2, v10, v11, v1, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1406
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 1407
    invoke-interface {v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onInvitationResult([BI)V

    return-void

    :pswitch_1a2
    move-object v13, v1

    .line 1358
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1360
    new-array v1, v12, [B

    .line 1362
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v2

    .line 1365
    invoke-virtual {v2, v10, v11, v1, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1369
    new-array v2, v12, [B

    .line 1371
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v3

    .line 1374
    invoke-virtual {v3, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1378
    new-array v3, v12, [B

    .line 1380
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v4

    .line 1383
    invoke-virtual {v4, v10, v11, v3, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1387
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v4

    .line 1388
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v5

    .line 1389
    invoke-interface/range {v0 .. v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onInvitationReceived([B[B[BII)V

    return-void

    :pswitch_1cd
    move-object v13, v1

    .line 1348
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1350
    invoke-virtual {v13}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1351
    invoke-virtual {v13}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 1352
    invoke-interface {v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onGroupRemoved(Ljava/lang/String;Z)V

    return-void

    :pswitch_1dd
    move-object v13, v1

    .line 1316
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1318
    invoke-virtual {v13}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1319
    invoke-virtual {v13}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 1320
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt8Vector()Ljava/util/ArrayList;

    move-result-object v3

    .line 1321
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v4

    .line 1322
    new-array v5, v6, [B

    const-wide/16 v14, 0x20

    .line 1324
    invoke-virtual {v13, v14, v15}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v7

    .line 1327
    invoke-virtual {v7, v10, v11, v5, v6}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1331
    invoke-virtual {v13}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 1332
    new-array v7, v12, [B

    .line 1334
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v8

    .line 1337
    invoke-virtual {v8, v10, v11, v7, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1341
    invoke-virtual {v13}, Landroid/os/HwParcel;->readBool()Z

    move-result v8

    .line 1342
    invoke-interface/range {v0 .. v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onGroupStarted(Ljava/lang/String;ZLjava/util/ArrayList;I[BLjava/lang/String;[BZ)V

    return-void

    :pswitch_211
    move-object v13, v1

    .line 1307
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1309
    invoke-virtual {v13}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1310
    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onGroupFormationFailure(Ljava/lang/String;)V

    return-void

    :pswitch_21d
    move-object v13, v1

    .line 1299
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1301
    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onGroupFormationSuccess()V

    return-void

    :pswitch_225
    move-object v13, v1

    .line 1290
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1292
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v1

    .line 1293
    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onGoNegotiationCompleted(I)V

    return-void

    :pswitch_231
    move-object v13, v1

    .line 1272
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1274
    new-array v1, v12, [B

    .line 1276
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v2

    .line 1279
    invoke-virtual {v2, v10, v11, v1, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1283
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt16()S

    move-result v2

    .line 1284
    invoke-interface {v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onGoNegotiationRequest([BS)V

    return-void

    :pswitch_246
    move-object v13, v1

    .line 1264
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1266
    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onFindStopped()V

    return-void

    :pswitch_24e
    move-object v13, v1

    .line 1247
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1249
    new-array v1, v12, [B

    .line 1251
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v2

    .line 1254
    invoke-virtual {v2, v10, v11, v1, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1258
    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onDeviceLost([B)V

    return-void

    :pswitch_25f
    move-object v13, v1

    .line 1199
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1201
    new-array v1, v12, [B

    .line 1203
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v2

    .line 1206
    invoke-virtual {v2, v10, v11, v1, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1210
    new-array v2, v12, [B

    .line 1212
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v6

    .line 1215
    invoke-virtual {v6, v10, v11, v2, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1219
    new-array v6, v5, [B

    .line 1221
    invoke-virtual {v13, v3, v4}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v3

    .line 1224
    invoke-virtual {v3, v10, v11, v6, v5}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 1228
    invoke-virtual {v13}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 1229
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt16()S

    move-result v5

    move-object v3, v6

    .line 1230
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt8()B

    move-result v6

    .line 1231
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v7

    .line 1232
    new-array v14, v12, [B

    .line 1234
    invoke-virtual {v13, v8, v9}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v8

    .line 1237
    invoke-virtual {v8, v10, v11, v14, v12}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    move-object v8, v14

    .line 1241
    invoke-interface/range {v0 .. v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onDeviceFound([B[B[BLjava/lang/String;SBI[B)V

    return-void

    :pswitch_29d
    move-object v13, v1

    .line 1190
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1192
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v1

    .line 1193
    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onNetworkRemoved(I)V

    return-void

    :pswitch_2a9
    move-object v13, v1

    .line 1181
    invoke-virtual {v13, v7}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1183
    invoke-virtual {v13}, Landroid/os/HwParcel;->readInt32()I

    move-result v1

    .line 1184
    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;->onNetworkAdded(I)V

    return-void

    nop

    :pswitch_data_2b6
    .packed-switch 0x1
        :pswitch_2a9
        :pswitch_29d
        :pswitch_25f
        :pswitch_24e
        :pswitch_246
        :pswitch_231
        :pswitch_225
        :pswitch_21d
        :pswitch_211
        :pswitch_1dd
        :pswitch_1cd
        :pswitch_1a2
        :pswitch_18d
        :pswitch_16b
        :pswitch_153
        :pswitch_13a
        :pswitch_121
        :pswitch_ca
    .end packed-switch

    :sswitch_data_2de
    .sparse-switch
        0xf43484e -> :sswitch_b9
        0xf444247 -> :sswitch_a4
        0xf445343 -> :sswitch_93
        0xf485348 -> :sswitch_49
        0xf494e54 -> :sswitch_42
        0xf504e47 -> :sswitch_35
        0xf524546 -> :sswitch_24
        0xf535953 -> :sswitch_1d
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 0
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 1160
    const-string v0, "android.hardware.wifi.supplicant@1.4::ISupplicantP2pIfaceCallback"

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

    .line 1172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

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
