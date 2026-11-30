.class public final Landroid/bluetooth/le/ScanRecord;
.super Ljava/lang/Object;
.source "ScanRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/le/ScanRecord$AdvertisingDataType;
    }
.end annotation


# static fields
.field public static final whitelist DATA_TYPE_3D_INFORMATION_DATA:I = 0x3d

.field public static final whitelist DATA_TYPE_ADVERTISING_INTERVAL:I = 0x1a

.field public static final whitelist DATA_TYPE_ADVERTISING_INTERVAL_LONG:I = 0x2f

.field public static final whitelist DATA_TYPE_APPEARANCE:I = 0x19

.field public static final whitelist DATA_TYPE_BIG_INFO:I = 0x2c

.field public static final whitelist DATA_TYPE_BROADCAST_CODE:I = 0x2d

.field public static final whitelist DATA_TYPE_CHANNEL_MAP_UPDATE_INDICATION:I = 0x28

.field public static final whitelist DATA_TYPE_CLASS_OF_DEVICE:I = 0xd

.field public static final whitelist DATA_TYPE_DEVICE_ID:I = 0x10

.field public static final whitelist DATA_TYPE_FLAGS:I = 0x1

.field public static final whitelist DATA_TYPE_INDOOR_POSITIONING:I = 0x25

.field public static final whitelist DATA_TYPE_LE_BLUETOOTH_DEVICE_ADDRESS:I = 0x1b

.field public static final whitelist DATA_TYPE_LE_ROLE:I = 0x1c

.field public static final whitelist DATA_TYPE_LE_SECURE_CONNECTIONS_CONFIRMATION_VALUE:I = 0x22

.field public static final whitelist DATA_TYPE_LE_SECURE_CONNECTIONS_RANDOM_VALUE:I = 0x23

.field public static final whitelist DATA_TYPE_LE_SUPPORTED_FEATURES:I = 0x27

.field public static final whitelist DATA_TYPE_LOCAL_NAME_COMPLETE:I = 0x9

.field public static final whitelist DATA_TYPE_LOCAL_NAME_SHORT:I = 0x8

.field public static final whitelist DATA_TYPE_MANUFACTURER_SPECIFIC_DATA:I = 0xff

.field public static final whitelist DATA_TYPE_MESH_BEACON:I = 0x2b

.field public static final whitelist DATA_TYPE_MESH_MESSAGE:I = 0x2a

.field public static final whitelist DATA_TYPE_NONE:I = -0x1

.field public static final whitelist DATA_TYPE_PB_ADV:I = 0x29

.field public static final whitelist DATA_TYPE_PUBLIC_TARGET_ADDRESS:I = 0x17

.field public static final whitelist DATA_TYPE_RANDOM_TARGET_ADDRESS:I = 0x18

.field public static final whitelist DATA_TYPE_RESOLVABLE_SET_IDENTIFIER:I = 0x2e

.field public static final whitelist DATA_TYPE_SECURITY_MANAGER_OUT_OF_BAND_FLAGS:I = 0x11

.field public static final whitelist DATA_TYPE_SERVICE_DATA_128_BIT:I = 0x21

.field public static final whitelist DATA_TYPE_SERVICE_DATA_16_BIT:I = 0x16

.field public static final whitelist DATA_TYPE_SERVICE_DATA_32_BIT:I = 0x20

.field public static final whitelist DATA_TYPE_SERVICE_SOLICITATION_UUIDS_128_BIT:I = 0x15

.field public static final whitelist DATA_TYPE_SERVICE_SOLICITATION_UUIDS_16_BIT:I = 0x14

.field public static final whitelist DATA_TYPE_SERVICE_SOLICITATION_UUIDS_32_BIT:I = 0x1f

.field public static final whitelist DATA_TYPE_SERVICE_UUIDS_128_BIT_COMPLETE:I = 0x7

.field public static final whitelist DATA_TYPE_SERVICE_UUIDS_128_BIT_PARTIAL:I = 0x6

.field public static final whitelist DATA_TYPE_SERVICE_UUIDS_16_BIT_COMPLETE:I = 0x3

.field public static final whitelist DATA_TYPE_SERVICE_UUIDS_16_BIT_PARTIAL:I = 0x2

.field public static final whitelist DATA_TYPE_SERVICE_UUIDS_32_BIT_COMPLETE:I = 0x5

.field public static final whitelist DATA_TYPE_SERVICE_UUIDS_32_BIT_PARTIAL:I = 0x4

.field public static final whitelist DATA_TYPE_SIMPLE_PAIRING_HASH_C:I = 0xe

.field public static final whitelist DATA_TYPE_SIMPLE_PAIRING_HASH_C_256:I = 0x1d

.field public static final whitelist DATA_TYPE_SIMPLE_PAIRING_RANDOMIZER_R:I = 0xf

.field public static final whitelist DATA_TYPE_SIMPLE_PAIRING_RANDOMIZER_R_256:I = 0x1e

.field public static final whitelist DATA_TYPE_SLAVE_CONNECTION_INTERVAL_RANGE:I = 0x12

.field public static final whitelist DATA_TYPE_TRANSPORT_DISCOVERY_DATA:I = 0x26

.field public static final whitelist DATA_TYPE_TX_POWER_LEVEL:I = 0xa

.field public static final whitelist DATA_TYPE_URI:I = 0x24

.field private static final greylist-max-o TAG:Ljava/lang/String; = "ScanRecord"


# instance fields
.field private final greylist-max-o mAdvertiseFlags:I

.field private final blacklist mAdvertisingDataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private final greylist-max-o mBytes:[B

.field private final greylist-max-o mDeviceName:Ljava/lang/String;

.field private final greylist-max-o mManufacturerSpecificData:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[B>;"
        }
    .end annotation
.end field

.field private final greylist-max-o mServiceData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/ParcelUuid;",
            "[B>;"
        }
    .end annotation
.end field

.field private final blacklist mServiceSolicitationUuids:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;"
        }
    .end annotation
.end field

.field private final greylist-max-o mServiceUuids:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mTransportDiscoveryData:Landroid/bluetooth/le/TransportDiscoveryData;

.field private final greylist-max-o mTxPowerLevel:I


# direct methods
.method private constructor blacklist <init>(Ljava/util/List;Ljava/util/List;Landroid/util/SparseArray;Ljava/util/Map;IILjava/lang/String;Ljava/util/Map;Landroid/bluetooth/le/TransportDiscoveryData;[B)V
    .registers 11
    .param p5, "advertiseFlags"    # I
    .param p6, "txPowerLevel"    # I
    .param p7, "localName"    # Ljava/lang/String;
    .param p9, "transportDiscoveryData"    # Landroid/bluetooth/le/TransportDiscoveryData;
    .param p10, "bytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;",
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;",
            "Landroid/util/SparseArray<",
            "[B>;",
            "Ljava/util/Map<",
            "Landroid/os/ParcelUuid;",
            "[B>;II",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;",
            "Landroid/bluetooth/le/TransportDiscoveryData;",
            "[B)V"
        }
    .end annotation

    .line 496
    .local p1, "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    .local p2, "serviceSolicitationUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    .local p3, "manufacturerData":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[B>;"
    .local p4, "serviceData":Ljava/util/Map;, "Ljava/util/Map<Landroid/os/ParcelUuid;[B>;"
    .local p8, "advertisingDataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;[B>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 497
    iput-object p2, p0, Landroid/bluetooth/le/ScanRecord;->mServiceSolicitationUuids:Ljava/util/List;

    .line 498
    iput-object p1, p0, Landroid/bluetooth/le/ScanRecord;->mServiceUuids:Ljava/util/List;

    .line 499
    iput-object p3, p0, Landroid/bluetooth/le/ScanRecord;->mManufacturerSpecificData:Landroid/util/SparseArray;

    .line 500
    iput-object p4, p0, Landroid/bluetooth/le/ScanRecord;->mServiceData:Ljava/util/Map;

    .line 501
    iput-object p7, p0, Landroid/bluetooth/le/ScanRecord;->mDeviceName:Ljava/lang/String;

    .line 502
    iput p5, p0, Landroid/bluetooth/le/ScanRecord;->mAdvertiseFlags:I

    .line 503
    iput p6, p0, Landroid/bluetooth/le/ScanRecord;->mTxPowerLevel:I

    .line 504
    iput-object p8, p0, Landroid/bluetooth/le/ScanRecord;->mAdvertisingDataMap:Ljava/util/Map;

    .line 505
    iput-object p9, p0, Landroid/bluetooth/le/ScanRecord;->mTransportDiscoveryData:Landroid/bluetooth/le/TransportDiscoveryData;

    .line 506
    iput-object p10, p0, Landroid/bluetooth/le/ScanRecord;->mBytes:[B

    .line 507
    return-void
.end method

.method private static greylist-max-o extractBytes([BII)[B
    .registers 5
    .param p0, "scanRecord"    # [B
    .param p1, "start"    # I
    .param p2, "length"    # I

    .line 747
    new-array v0, p2, [B

    .line 748
    .local v0, "bytes":[B
    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 749
    return-object v0
.end method

.method public static greylist parseFromBytes([B)Landroid/bluetooth/le/ScanRecord;
    .registers 25
    .param p0, "scanRecord"    # [B

    .line 522
    move-object/from16 v12, p0

    if-nez v12, :cond_6

    .line 523
    const/4 v0, 0x0

    return-object v0

    .line 526
    :cond_6
    const/4 v0, 0x0

    .line 527
    .local v0, "currentPos":I
    const/4 v1, -0x1

    .line 528
    .local v1, "advertiseFlag":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 529
    .local v2, "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v3

    .line 530
    .local v13, "serviceSolicitationUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    const/4 v3, 0x0

    .line 531
    .local v3, "localName":Ljava/lang/String;
    const/high16 v4, -0x80000000

    .line 533
    .local v4, "txPowerLevel":I
    new-instance v5, Landroid/util/SparseArray;

    invoke-direct {v5}, Landroid/util/SparseArray;-><init>()V

    move-object v14, v5

    .line 534
    .local v14, "manufacturerData":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[B>;"
    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    move-object v15, v5

    .line 535
    .local v15, "serviceData":Ljava/util/Map;, "Ljava/util/Map<Landroid/os/ParcelUuid;[B>;"
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    move-object v11, v5

    .line 537
    .local v11, "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    const/4 v5, 0x0

    move/from16 v16, v1

    move-object/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v19, v5

    move v1, v0

    .line 540
    .end local v0    # "currentPos":I
    .end local v3    # "localName":Ljava/lang/String;
    .end local v4    # "txPowerLevel":I
    .local v1, "currentPos":I
    .local v16, "advertiseFlag":I
    .local v17, "localName":Ljava/lang/String;
    .local v18, "txPowerLevel":I
    .local v19, "transportDiscoveryData":Landroid/bluetooth/le/TransportDiscoveryData;
    :goto_32
    :try_start_32
    array-length v0, v12
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_33} :catch_11f

    if-ge v1, v0, :cond_ec

    .line 542
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "currentPos":I
    .local v3, "currentPos":I
    :try_start_37
    aget-byte v0, v12, v1
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_39} :catch_e4

    and-int/lit16 v0, v0, 0xff

    .line 543
    .local v0, "length":I
    if-nez v0, :cond_41

    .line 544
    move/from16 v20, v3

    goto/16 :goto_ee

    .line 547
    :cond_41
    add-int/lit8 v1, v0, -0x1

    .line 549
    .local v1, "dataLength":I
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "currentPos":I
    .local v4, "currentPos":I
    :try_start_45
    aget-byte v3, v12, v3

    and-int/lit16 v3, v3, 0xff

    .line 550
    .local v3, "fieldType":I
    invoke-static {v12, v4, v1}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v5

    .line 551
    .local v5, "advertisingData":[B
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v11, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    const/16 v6, 0x10

    const/4 v7, 0x4

    const/4 v8, 0x2

    sparse-switch v3, :sswitch_data_158

    goto/16 :goto_d9

    .line 638
    :sswitch_5d
    add-int/lit8 v6, v4, 0x1

    aget-byte v6, v12, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    aget-byte v7, v12, v4

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    .line 641
    .local v6, "manufacturerId":I
    add-int/lit8 v7, v4, 0x2

    add-int/lit8 v8, v1, -0x2

    .line 642
    invoke-static {v12, v7, v8}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v7

    .line 643
    .local v7, "manufacturerDataBytes":[B
    invoke-virtual {v14, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 644
    goto/16 :goto_d9

    .line 647
    .end local v6    # "manufacturerId":I
    .end local v7    # "manufacturerDataBytes":[B
    :sswitch_77
    add-int/lit8 v6, v4, -0x1

    add-int/lit8 v7, v1, 0x1

    .line 648
    invoke-static {v12, v6, v7}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v6

    .line 649
    .local v6, "transportDiscoveryDataBytes":[B
    new-instance v7, Landroid/bluetooth/le/TransportDiscoveryData;

    invoke-direct {v7, v6}, Landroid/bluetooth/le/TransportDiscoveryData;-><init>([B)V

    .line 651
    .end local v19    # "transportDiscoveryData":Landroid/bluetooth/le/TransportDiscoveryData;
    .local v7, "transportDiscoveryData":Landroid/bluetooth/le/TransportDiscoveryData;
    move-object/from16 v19, v7

    goto :goto_d9

    .line 592
    .end local v6    # "transportDiscoveryDataBytes":[B
    .end local v7    # "transportDiscoveryData":Landroid/bluetooth/le/TransportDiscoveryData;
    .restart local v19    # "transportDiscoveryData":Landroid/bluetooth/le/TransportDiscoveryData;
    :sswitch_87
    invoke-static {v12, v4, v1, v7, v13}, Landroid/bluetooth/le/ScanRecord;->parseServiceSolicitationUuid([BIIILjava/util/List;)I

    .line 598
    goto :goto_d9

    .line 617
    :sswitch_8b
    const/4 v6, 0x2

    .line 618
    .local v6, "serviceUuidLength":I
    const/16 v7, 0x20

    if-ne v3, v7, :cond_92

    .line 619
    const/4 v6, 0x4

    goto :goto_98

    .line 620
    :cond_92
    const/16 v7, 0x21

    if-ne v3, v7, :cond_98

    .line 621
    const/16 v6, 0x10

    .line 624
    :cond_98
    :goto_98
    nop

    .line 625
    invoke-static {v12, v4, v6}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v7

    .line 626
    .local v7, "serviceDataUuidBytes":[B
    nop

    .line 627
    invoke-static {v7}, Landroid/bluetooth/BluetoothUuid;->parseUuidFrom([B)Landroid/os/ParcelUuid;

    move-result-object v8

    .line 628
    .local v8, "serviceDataUuid":Landroid/os/ParcelUuid;
    add-int v9, v4, v6

    sub-int v10, v1, v6

    .line 629
    invoke-static {v12, v9, v10}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v9

    .line 633
    .local v9, "serviceDataArray":[B
    invoke-interface {v15, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 634
    goto :goto_d9

    .line 600
    .end local v6    # "serviceUuidLength":I
    .end local v7    # "serviceDataUuidBytes":[B
    .end local v8    # "serviceDataUuid":Landroid/os/ParcelUuid;
    .end local v9    # "serviceDataArray":[B
    :sswitch_ae
    invoke-static {v12, v4, v1, v6, v13}, Landroid/bluetooth/le/ScanRecord;->parseServiceSolicitationUuid([BIIILjava/util/List;)I

    .line 606
    goto :goto_d9

    .line 584
    :sswitch_b2
    invoke-static {v12, v4, v1, v8, v13}, Landroid/bluetooth/le/ScanRecord;->parseServiceSolicitationUuid([BIIILjava/util/List;)I

    .line 590
    goto :goto_d9

    .line 612
    :sswitch_b6
    aget-byte v6, v12, v4

    .line 613
    .end local v18    # "txPowerLevel":I
    .local v6, "txPowerLevel":I
    move/from16 v18, v6

    goto :goto_d9

    .line 609
    .end local v6    # "txPowerLevel":I
    .restart local v18    # "txPowerLevel":I
    :sswitch_bb
    new-instance v6, Ljava/lang/String;

    invoke-static {v12, v4, v1}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/String;-><init>([B)V

    .line 610
    .end local v17    # "localName":Ljava/lang/String;
    .local v6, "localName":Ljava/lang/String;
    move-object/from16 v17, v6

    goto :goto_d9

    .line 576
    .end local v6    # "localName":Ljava/lang/String;
    .restart local v17    # "localName":Ljava/lang/String;
    :sswitch_c7
    invoke-static {v12, v4, v1, v6, v2}, Landroid/bluetooth/le/ScanRecord;->parseServiceUuid([BIIILjava/util/List;)I

    .line 582
    goto :goto_d9

    .line 567
    :sswitch_cb
    invoke-static {v12, v4, v1, v7, v2}, Landroid/bluetooth/le/ScanRecord;->parseServiceUuid([BIIILjava/util/List;)I

    .line 573
    goto :goto_d9

    .line 558
    :sswitch_cf
    invoke-static {v12, v4, v1, v8, v2}, Landroid/bluetooth/le/ScanRecord;->parseServiceUuid([BIIILjava/util/List;)I

    .line 564
    goto :goto_d9

    .line 554
    :sswitch_d3
    aget-byte v6, v12, v4
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_d5} :catch_dc

    and-int/lit16 v6, v6, 0xff

    .line 555
    .end local v16    # "advertiseFlag":I
    .local v6, "advertiseFlag":I
    move/from16 v16, v6

    .line 657
    .end local v6    # "advertiseFlag":I
    .restart local v16    # "advertiseFlag":I
    :goto_d9
    add-int/2addr v1, v4

    .line 658
    .end local v0    # "length":I
    .end local v3    # "fieldType":I
    .end local v4    # "currentPos":I
    .end local v5    # "advertisingData":[B
    .local v1, "currentPos":I
    goto/16 :goto_32

    .line 674
    .end local v1    # "currentPos":I
    .restart local v4    # "currentPos":I
    :catch_dc
    move-exception v0

    move-object/from16 v21, v2

    move/from16 v20, v4

    move-object/from16 v22, v11

    goto :goto_126

    .end local v4    # "currentPos":I
    .local v3, "currentPos":I
    :catch_e4
    move-exception v0

    move-object/from16 v21, v2

    move/from16 v20, v3

    move-object/from16 v22, v11

    goto :goto_126

    .line 540
    .end local v3    # "currentPos":I
    .restart local v1    # "currentPos":I
    :cond_ec
    move/from16 v20, v1

    .line 660
    .end local v1    # "currentPos":I
    .local v20, "currentPos":I
    :goto_ee
    :try_start_ee
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_ee .. :try_end_f2} :catch_119

    if-eqz v0, :cond_f8

    .line 661
    const/4 v2, 0x0

    move-object/from16 v21, v2

    goto :goto_fa

    .line 660
    :cond_f8
    move-object/from16 v21, v2

    .line 663
    .end local v2    # "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    .local v21, "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    :goto_fa
    :try_start_fa
    new-instance v0, Landroid/bluetooth/le/ScanRecord;
    :try_end_fc
    .catch Ljava/lang/Exception; {:try_start_fa .. :try_end_fc} :catch_115

    move-object v1, v0

    move-object/from16 v2, v21

    move-object v3, v13

    move-object v4, v14

    move-object v5, v15

    move/from16 v6, v16

    move/from16 v7, v18

    move-object/from16 v8, v17

    move-object v9, v11

    move-object/from16 v10, v19

    move-object/from16 v22, v11

    .end local v11    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    .local v22, "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    move-object/from16 v11, p0

    :try_start_10f
    invoke-direct/range {v1 .. v11}, Landroid/bluetooth/le/ScanRecord;-><init>(Ljava/util/List;Ljava/util/List;Landroid/util/SparseArray;Ljava/util/Map;IILjava/lang/String;Ljava/util/Map;Landroid/bluetooth/le/TransportDiscoveryData;[B)V
    :try_end_112
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_112} :catch_113

    return-object v0

    .line 674
    :catch_113
    move-exception v0

    goto :goto_126

    .end local v22    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    .restart local v11    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    :catch_115
    move-exception v0

    move-object/from16 v22, v11

    .end local v11    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    .restart local v22    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    goto :goto_126

    .end local v21    # "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    .end local v22    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    .restart local v2    # "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    .restart local v11    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    :catch_119
    move-exception v0

    move-object/from16 v22, v11

    move-object/from16 v21, v2

    .end local v11    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    .restart local v22    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    goto :goto_126

    .end local v20    # "currentPos":I
    .end local v22    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    .restart local v1    # "currentPos":I
    .restart local v11    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    :catch_11f
    move-exception v0

    move-object/from16 v22, v11

    move/from16 v20, v1

    move-object/from16 v21, v2

    .line 675
    .end local v1    # "currentPos":I
    .end local v2    # "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    .end local v11    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    .local v0, "e":Ljava/lang/Exception;
    .restart local v20    # "currentPos":I
    .restart local v21    # "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    .restart local v22    # "advertisingDataMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;[B>;"
    :goto_126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unable to parse scan record: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScanRecord"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    new-instance v23, Landroid/bluetooth/le/ScanRecord;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/high16 v7, -0x80000000

    move-object/from16 v1, v23

    move-object/from16 v9, v22

    move-object/from16 v11, p0

    invoke-direct/range {v1 .. v11}, Landroid/bluetooth/le/ScanRecord;-><init>(Ljava/util/List;Ljava/util/List;Landroid/util/SparseArray;Ljava/util/Map;IILjava/lang/String;Ljava/util/Map;Landroid/bluetooth/le/TransportDiscoveryData;[B)V

    return-object v23

    nop

    :sswitch_data_158
    .sparse-switch
        0x1 -> :sswitch_d3
        0x2 -> :sswitch_cf
        0x3 -> :sswitch_cf
        0x4 -> :sswitch_cb
        0x5 -> :sswitch_cb
        0x6 -> :sswitch_c7
        0x7 -> :sswitch_c7
        0x8 -> :sswitch_bb
        0x9 -> :sswitch_bb
        0xa -> :sswitch_b6
        0x14 -> :sswitch_b2
        0x15 -> :sswitch_ae
        0x16 -> :sswitch_8b
        0x1f -> :sswitch_87
        0x20 -> :sswitch_8b
        0x21 -> :sswitch_8b
        0x26 -> :sswitch_77
        0xff -> :sswitch_5d
    .end sparse-switch
.end method

.method private static blacklist parseServiceSolicitationUuid([BIIILjava/util/List;)I
    .registers 7
    .param p0, "scanRecord"    # [B
    .param p1, "currentPos"    # I
    .param p2, "dataLength"    # I
    .param p3, "uuidLength"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BIII",
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;)I"
        }
    .end annotation

    .line 736
    .local p4, "serviceSolicitationUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    nop

    :goto_1
    if-lez p2, :cond_11

    .line 737
    invoke-static {p0, p1, p3}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v0

    .line 738
    .local v0, "uuidBytes":[B
    invoke-static {v0}, Landroid/bluetooth/BluetoothUuid;->parseUuidFrom([B)Landroid/os/ParcelUuid;

    move-result-object v1

    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 739
    sub-int/2addr p2, p3

    .line 740
    add-int/2addr p1, p3

    .line 741
    .end local v0    # "uuidBytes":[B
    goto :goto_1

    .line 742
    :cond_11
    return p1
.end method

.method private static greylist-max-o parseServiceUuid([BIIILjava/util/List;)I
    .registers 7
    .param p0, "scanRecord"    # [B
    .param p1, "currentPos"    # I
    .param p2, "dataLength"    # I
    .param p3, "uuidLength"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BIII",
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;)I"
        }
    .end annotation

    .line 720
    .local p4, "serviceUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    nop

    :goto_1
    if-lez p2, :cond_11

    .line 721
    invoke-static {p0, p1, p3}, Landroid/bluetooth/le/ScanRecord;->extractBytes([BII)[B

    move-result-object v0

    .line 722
    .local v0, "uuidBytes":[B
    invoke-static {v0}, Landroid/bluetooth/BluetoothUuid;->parseUuidFrom([B)Landroid/os/ParcelUuid;

    move-result-object v1

    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 723
    sub-int/2addr p2, p3

    .line 724
    add-int/2addr p1, p3

    .line 725
    .end local v0    # "uuidBytes":[B
    goto :goto_1

    .line 726
    :cond_11
    return p1
.end method


# virtual methods
.method public whitelist getAdvertiseFlags()I
    .registers 2

    .line 367
    iget v0, p0, Landroid/bluetooth/le/ScanRecord;->mAdvertiseFlags:I

    return v0
.end method

.method public whitelist getAdvertisingDataMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation

    .line 447
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mAdvertisingDataMap:Ljava/util/Map;

    return-object v0
.end method

.method public whitelist getBytes()[B
    .registers 2

    .line 463
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mBytes:[B

    return-object v0
.end method

.method public whitelist getDeviceName()Ljava/lang/String;
    .registers 2

    .line 438
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mDeviceName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getManufacturerSpecificData()Landroid/util/SparseArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "[B>;"
        }
    .end annotation

    .line 392
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mManufacturerSpecificData:Landroid/util/SparseArray;

    return-object v0
.end method

.method public whitelist getManufacturerSpecificData(I)[B
    .registers 3
    .param p1, "manufacturerId"    # I

    .line 401
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mManufacturerSpecificData:Landroid/util/SparseArray;

    if-nez v0, :cond_6

    .line 402
    const/4 v0, 0x0

    return-object v0

    .line 404
    :cond_6
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mManufacturerSpecificData:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public whitelist getServiceData()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/os/ParcelUuid;",
            "[B>;"
        }
    .end annotation

    .line 409
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mServiceData:Ljava/util/Map;

    return-object v0
.end method

.method public whitelist getServiceData(Landroid/os/ParcelUuid;)[B
    .registers 3
    .param p1, "serviceDataUuid"    # Landroid/os/ParcelUuid;

    .line 418
    if-eqz p1, :cond_10

    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mServiceData:Ljava/util/Map;

    if-nez v0, :cond_7

    goto :goto_10

    .line 421
    :cond_7
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mServiceData:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 419
    :cond_10
    :goto_10
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist getServiceSolicitationUuids()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;"
        }
    .end annotation

    .line 384
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mServiceSolicitationUuids:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getServiceUuids()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;"
        }
    .end annotation

    .line 375
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mServiceUuids:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getTransportDiscoveryData()Landroid/bluetooth/le/TransportDiscoveryData;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 458
    iget-object v0, p0, Landroid/bluetooth/le/ScanRecord;->mTransportDiscoveryData:Landroid/bluetooth/le/TransportDiscoveryData;

    return-object v0
.end method

.method public whitelist getTxPowerLevel()I
    .registers 2

    .line 432
    iget v0, p0, Landroid/bluetooth/le/ScanRecord;->mTxPowerLevel:I

    return v0
.end method

.method public blacklist matchesAnyField(Ljava/util/function/Predicate;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "[B>;)Z"
        }
    .end annotation

    .line 472
    .local p1, "matcher":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<[B>;"
    const/4 v0, 0x0

    .line 473
    .local v0, "pos":I
    :goto_1
    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mBytes:[B

    array-length v1, v1

    if-ge v0, v1, :cond_24

    .line 474
    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mBytes:[B

    aget-byte v1, v1, v0

    and-int/lit16 v1, v1, 0xff

    .line 475
    .local v1, "length":I
    if-nez v1, :cond_f

    .line 476
    goto :goto_24

    .line 478
    :cond_f
    iget-object v2, p0, Landroid/bluetooth/le/ScanRecord;->mBytes:[B

    add-int v3, v0, v1

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 479
    return v4

    .line 481
    :cond_20
    add-int/lit8 v2, v1, 0x1

    add-int/2addr v0, v2

    .line 482
    .end local v1    # "length":I
    goto :goto_1

    .line 483
    :cond_24
    :goto_24
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 694
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScanRecord [mAdvertiseFlags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/le/ScanRecord;->mAdvertiseFlags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mServiceUuids="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mServiceUuids:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mServiceSolicitationUuids="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mServiceSolicitationUuids:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mManufacturerSpecificData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mManufacturerSpecificData:Landroid/util/SparseArray;

    .line 701
    invoke-static {v1}, Landroid/bluetooth/le/BluetoothLeUtils;->toString(Landroid/util/SparseArray;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mServiceData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mServiceData:Ljava/util/Map;

    .line 703
    invoke-static {v1}, Landroid/bluetooth/le/BluetoothLeUtils;->toString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTxPowerLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/le/ScanRecord;->mTxPowerLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDeviceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTransportDiscoveryData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/le/ScanRecord;->mTransportDiscoveryData:Landroid/bluetooth/le/TransportDiscoveryData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 694
    return-object v0
.end method
