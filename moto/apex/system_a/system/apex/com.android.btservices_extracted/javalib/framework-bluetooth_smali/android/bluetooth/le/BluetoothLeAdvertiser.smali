.class public final Landroid/bluetooth/le/BluetoothLeAdvertiser;
.super Ljava/lang/Object;
.source "BluetoothLeAdvertiser.java"


# static fields
.field private static final greylist-max-o FLAGS_FIELD_BYTES:I = 0x3

.field private static final greylist-max-o MANUFACTURER_SPECIFIC_DATA_LENGTH:I = 0x2

.field private static final greylist-max-o MAX_LEGACY_ADVERTISING_DATA_BYTES:I = 0x1f

.field private static final greylist-max-o OVERHEAD_BYTES_PER_FIELD:I = 0x2

.field private static final greylist-max-o TAG:Ljava/lang/String; = "BluetoothLeAdvertiser"


# instance fields
.field private final greylist-max-o mAdvertisingSets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/bluetooth/le/AdvertisingSet;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final greylist-max-o mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final greylist-max-o mCallbackWrappers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/bluetooth/le/AdvertisingSetCallback;",
            "Landroid/bluetooth/le/IAdvertisingSetCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final greylist-max-o mHandler:Landroid/os/Handler;

.field private final greylist-max-o mLegacyAdvertisers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/bluetooth/le/AdvertiseCallback;",
            "Landroid/bluetooth/le/AdvertisingSetCallback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAdvertisingSets(Landroid/bluetooth/le/BluetoothLeAdvertiser;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mAdvertisingSets:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAttributionSource(Landroid/bluetooth/le/BluetoothLeAdvertiser;)Landroid/content/AttributionSource;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmBluetoothAdapter(Landroid/bluetooth/le/BluetoothLeAdvertiser;)Landroid/bluetooth/BluetoothAdapter;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCallbackWrappers(Landroid/bluetooth/le/BluetoothLeAdvertiser;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mCallbackWrappers:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mpostStartFailure(Landroid/bluetooth/le/BluetoothLeAdvertiser;Landroid/bluetooth/le/AdvertiseCallback;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->postStartFailure(Landroid/bluetooth/le/AdvertiseCallback;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mpostStartSuccess(Landroid/bluetooth/le/BluetoothLeAdvertiser;Landroid/bluetooth/le/AdvertiseCallback;Landroid/bluetooth/le/AdvertiseSettings;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->postStartSuccess(Landroid/bluetooth/le/AdvertiseCallback;Landroid/bluetooth/le/AdvertiseSettings;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/bluetooth/BluetoothAdapter;)V
    .registers 4
    .param p1, "bluetoothAdapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 73
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mCallbackWrappers:Ljava/util/Map;

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 75
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mAdvertisingSets:Ljava/util/Map;

    .line 83
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothAdapter;

    iput-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 84
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mAttributionSource:Landroid/content/AttributionSource;

    .line 85
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mHandler:Landroid/os/Handler;

    .line 86
    return-void
.end method

.method private greylist-max-o byteLength([B)I
    .registers 3
    .param p1, "array"    # [B

    .line 742
    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_5

    :cond_4
    array-length v0, p1

    :goto_5
    return v0
.end method

.method private greylist-max-o postStartFailure(Landroid/bluetooth/le/AdvertiseCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/bluetooth/le/AdvertiseCallback;
    .param p2, "error"    # I

    .line 870
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/bluetooth/le/BluetoothLeAdvertiser$4;

    invoke-direct {v1, p0, p1, p2}, Landroid/bluetooth/le/BluetoothLeAdvertiser$4;-><init>(Landroid/bluetooth/le/BluetoothLeAdvertiser;Landroid/bluetooth/le/AdvertiseCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 877
    return-void
.end method

.method private greylist-max-o postStartSetFailure(Landroid/os/Handler;Landroid/bluetooth/le/AdvertisingSetCallback;I)V
    .registers 5
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;
    .param p3, "error"    # I

    .line 859
    new-instance v0, Landroid/bluetooth/le/BluetoothLeAdvertiser$3;

    invoke-direct {v0, p0, p2, p3}, Landroid/bluetooth/le/BluetoothLeAdvertiser$3;-><init>(Landroid/bluetooth/le/BluetoothLeAdvertiser;Landroid/bluetooth/le/AdvertisingSetCallback;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 866
    return-void
.end method

.method private greylist-max-o postStartSuccess(Landroid/bluetooth/le/AdvertiseCallback;Landroid/bluetooth/le/AdvertiseSettings;)V
    .registers 5
    .param p1, "callback"    # Landroid/bluetooth/le/AdvertiseCallback;
    .param p2, "settings"    # Landroid/bluetooth/le/AdvertiseSettings;

    .line 882
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/bluetooth/le/BluetoothLeAdvertiser$5;

    invoke-direct {v1, p0, p1, p2}, Landroid/bluetooth/le/BluetoothLeAdvertiser$5;-><init>(Landroid/bluetooth/le/BluetoothLeAdvertiser;Landroid/bluetooth/le/AdvertiseCallback;Landroid/bluetooth/le/AdvertiseSettings;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 890
    return-void
.end method

.method private greylist-max-o totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I
    .registers 10
    .param p1, "data"    # Landroid/bluetooth/le/AdvertiseData;
    .param p2, "isFlagsIncluded"    # Z

    .line 654
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 656
    :cond_4
    if-eqz p2, :cond_7

    const/4 v0, 0x3

    .line 657
    .local v0, "size":I
    :cond_7
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getServiceUuids()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4e

    .line 658
    const/4 v1, 0x0

    .line 659
    .local v1, "num16BitUuids":I
    const/4 v2, 0x0

    .line 660
    .local v2, "num32BitUuids":I
    const/4 v3, 0x0

    .line 661
    .local v3, "num128BitUuids":I
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getServiceUuids()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_18
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/ParcelUuid;

    .line 662
    .local v5, "uuid":Landroid/os/ParcelUuid;
    invoke-static {v5}, Landroid/bluetooth/BluetoothUuid;->is16BitUuid(Landroid/os/ParcelUuid;)Z

    move-result v6

    if-eqz v6, :cond_2d

    .line 663
    add-int/lit8 v1, v1, 0x1

    goto :goto_38

    .line 664
    :cond_2d
    invoke-static {v5}, Landroid/bluetooth/BluetoothUuid;->is32BitUuid(Landroid/os/ParcelUuid;)Z

    move-result v6

    if-eqz v6, :cond_36

    .line 665
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    .line 667
    :cond_36
    add-int/lit8 v3, v3, 0x1

    .line 669
    .end local v5    # "uuid":Landroid/os/ParcelUuid;
    :goto_38
    goto :goto_18

    .line 671
    :cond_39
    if-eqz v1, :cond_40

    .line 672
    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    .line 675
    :cond_40
    if-eqz v2, :cond_47

    .line 676
    mul-int/lit8 v4, v2, 0x4

    add-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    .line 679
    :cond_47
    if-eqz v3, :cond_4e

    .line 680
    mul-int/lit8 v4, v3, 0x10

    add-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    .line 685
    .end local v1    # "num16BitUuids":I
    .end local v2    # "num32BitUuids":I
    .end local v3    # "num128BitUuids":I
    :cond_4e
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getServiceSolicitationUuids()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_95

    .line 686
    const/4 v1, 0x0

    .line 687
    .restart local v1    # "num16BitUuids":I
    const/4 v2, 0x0

    .line 688
    .restart local v2    # "num32BitUuids":I
    const/4 v3, 0x0

    .line 689
    .restart local v3    # "num128BitUuids":I
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getServiceSolicitationUuids()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_80

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/ParcelUuid;

    .line 690
    .restart local v5    # "uuid":Landroid/os/ParcelUuid;
    invoke-static {v5}, Landroid/bluetooth/BluetoothUuid;->is16BitUuid(Landroid/os/ParcelUuid;)Z

    move-result v6

    if-eqz v6, :cond_74

    .line 691
    add-int/lit8 v1, v1, 0x1

    goto :goto_7f

    .line 692
    :cond_74
    invoke-static {v5}, Landroid/bluetooth/BluetoothUuid;->is32BitUuid(Landroid/os/ParcelUuid;)Z

    move-result v6

    if-eqz v6, :cond_7d

    .line 693
    add-int/lit8 v2, v2, 0x1

    goto :goto_7f

    .line 695
    :cond_7d
    add-int/lit8 v3, v3, 0x1

    .line 697
    .end local v5    # "uuid":Landroid/os/ParcelUuid;
    :goto_7f
    goto :goto_5f

    .line 699
    :cond_80
    if-eqz v1, :cond_87

    .line 700
    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    .line 703
    :cond_87
    if-eqz v2, :cond_8e

    .line 704
    mul-int/lit8 v4, v2, 0x4

    add-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    .line 707
    :cond_8e
    if-eqz v3, :cond_95

    .line 708
    mul-int/lit8 v4, v3, 0x10

    add-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v4

    .line 713
    .end local v1    # "num16BitUuids":I
    .end local v2    # "num32BitUuids":I
    .end local v3    # "num128BitUuids":I
    :cond_95
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getTransportDiscoveryData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/le/TransportDiscoveryData;

    .line 714
    .local v2, "transportDiscoveryData":Landroid/bluetooth/le/TransportDiscoveryData;
    invoke-virtual {v2}, Landroid/bluetooth/le/TransportDiscoveryData;->totalBytes()I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    .line 715
    .end local v2    # "transportDiscoveryData":Landroid/bluetooth/le/TransportDiscoveryData;
    goto :goto_9d

    .line 716
    :cond_b1
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getServiceData()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_bd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelUuid;

    .line 717
    .local v2, "uuid":Landroid/os/ParcelUuid;
    invoke-static {v2}, Landroid/bluetooth/BluetoothUuid;->uuidToBytes(Landroid/os/ParcelUuid;)[B

    move-result-object v3

    array-length v3, v3

    .line 718
    .local v3, "uuidLen":I
    add-int/lit8 v4, v3, 0x2

    .line 721
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getServiceData()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-direct {p0, v5}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->byteLength([B)I

    move-result v5

    add-int/2addr v4, v5

    add-int/2addr v0, v4

    .line 722
    .end local v2    # "uuid":Landroid/os/ParcelUuid;
    .end local v3    # "uuidLen":I
    goto :goto_bd

    .line 723
    :cond_e1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_e2
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getManufacturerSpecificData()Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_101

    .line 724
    nop

    .line 727
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getManufacturerSpecificData()Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-direct {p0, v2}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->byteLength([B)I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    add-int/2addr v0, v2

    .line 723
    add-int/lit8 v1, v1, 0x1

    goto :goto_e2

    .line 729
    .end local v1    # "i":I
    :cond_101
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getIncludeTxPowerLevel()Z

    move-result v1

    if-eqz v1, :cond_109

    .line 730
    add-int/lit8 v0, v0, 0x3

    .line 732
    :cond_109
    invoke-virtual {p1}, Landroid/bluetooth/le/AdvertiseData;->getIncludeDeviceName()Z

    move-result v1

    if-eqz v1, :cond_11a

    .line 733
    iget-object v1, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getNameLengthForAdvertise()I

    move-result v1

    .line 734
    .local v1, "length":I
    if-ltz v1, :cond_11a

    .line 735
    add-int/lit8 v2, v1, 0x2

    add-int/2addr v0, v2

    .line 738
    .end local v1    # "length":I
    :cond_11a
    return v0
.end method


# virtual methods
.method public greylist-max-o cleanup()V
    .registers 2

    .line 645
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 646
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mCallbackWrappers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 647
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mAdvertisingSets:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 648
    return-void
.end method

.method public whitelist startAdvertising(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseCallback;)V
    .registers 5
    .param p1, "settings"    # Landroid/bluetooth/le/AdvertiseSettings;
    .param p2, "advertiseData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p3, "callback"    # Landroid/bluetooth/le/AdvertiseCallback;

    .line 103
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertising(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseCallback;)V

    .line 104
    return-void
.end method

.method public whitelist startAdvertising(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseCallback;)V
    .registers 27
    .param p1, "settings"    # Landroid/bluetooth/le/AdvertiseSettings;
    .param p2, "advertiseData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p3, "scanResponse"    # Landroid/bluetooth/le/AdvertiseData;
    .param p4, "callback"    # Landroid/bluetooth/le/AdvertiseCallback;

    .line 125
    move-object/from16 v10, p0

    move-object/from16 v11, p4

    iget-object v12, v10, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    monitor-enter v12

    .line 126
    :try_start_7
    iget-object v0, v10, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/le/BluetoothLeUtils;->checkAdapterStateOn(Landroid/bluetooth/BluetoothAdapter;)V

    .line 127
    if-eqz v11, :cond_11e

    .line 130
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->isConnectable()Z

    move-result v0

    .line 131
    .local v0, "isConnectable":Z
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->isDiscoverable()Z

    move-result v1
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_128

    move v13, v1

    .line 132
    .local v13, "isDiscoverable":Z
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1f

    if-eqz v13, :cond_1f

    move v3, v2

    goto :goto_20

    :cond_1f
    move v3, v1

    :goto_20
    move v14, v3

    .line 133
    .local v14, "hasFlags":Z
    move-object/from16 v15, p2

    :try_start_23
    invoke-direct {v10, v15, v14}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I

    move-result v3

    const/16 v4, 0x1f

    if-gt v3, v4, :cond_119

    .line 134
    move-object/from16 v9, p3

    invoke-direct {v10, v9, v1}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I

    move-result v1

    if-le v1, v4, :cond_35

    goto/16 :goto_119

    .line 138
    :cond_35
    iget-object v1, v10, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    invoke-interface {v1, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x3

    if-eqz v1, :cond_43

    .line 139
    invoke-direct {v10, v11, v3}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->postStartFailure(Landroid/bluetooth/le/AdvertiseCallback;I)V

    .line 140
    monitor-exit v12

    return-void

    .line 143
    :cond_43
    new-instance v1, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;-><init>()V

    move-object v8, v1

    .line 144
    .local v8, "parameters":Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    invoke-virtual {v8, v2}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setLegacyMode(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 145
    invoke-virtual {v8, v0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setConnectable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 146
    invoke-virtual {v8, v13}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setDiscoverable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 147
    invoke-virtual {v8, v2}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setScannable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 148
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getOwnAddressType()I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setOwnAddressType(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 149
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getMode()I

    move-result v1

    const/4 v4, 0x2

    if-nez v1, :cond_69

    .line 150
    const/16 v1, 0x640

    invoke-virtual {v8, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    goto :goto_80

    .line 151
    :cond_69
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getMode()I

    move-result v1

    if-ne v1, v2, :cond_75

    .line 152
    const/16 v1, 0x190

    invoke-virtual {v8, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    goto :goto_80

    .line 153
    :cond_75
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getMode()I

    move-result v1

    if-ne v1, v4, :cond_80

    .line 154
    const/16 v1, 0xa0

    invoke-virtual {v8, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 157
    :cond_80
    :goto_80
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getTxPowerLevel()I

    move-result v1

    if-nez v1, :cond_93

    .line 158
    const-string v1, "BluetoothLeAdvertiser"

    const-string v3, "TxPower == ADVERTISE_TX_POWER_ULTRA_LOW"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    const/16 v1, -0x15

    invoke-virtual {v8, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setTxPowerLevel(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    goto :goto_c8

    .line 160
    :cond_93
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getTxPowerLevel()I

    move-result v1

    if-ne v1, v2, :cond_a6

    .line 161
    const-string v1, "BluetoothLeAdvertiser"

    const-string v3, "TxPower == ADVERTISE_TX_POWER_LOW"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    const/16 v1, -0xf

    invoke-virtual {v8, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setTxPowerLevel(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    goto :goto_c8

    .line 163
    :cond_a6
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getTxPowerLevel()I

    move-result v1

    if-ne v1, v4, :cond_b8

    .line 164
    const-string v1, "BluetoothLeAdvertiser"

    const-string v3, "TxPower == ADVERTISE_TX_POWER_MEDIUM"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    const/4 v1, -0x7

    invoke-virtual {v8, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setTxPowerLevel(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    goto :goto_c8

    .line 166
    :cond_b8
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getTxPowerLevel()I

    move-result v1

    if-ne v1, v3, :cond_c8

    .line 167
    const-string v1, "BluetoothLeAdvertiser"

    const-string v3, "TxPower == ADVERTISE_TX_POWER_HIGH"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-virtual {v8, v2}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setTxPowerLevel(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 171
    :cond_c8
    :goto_c8
    const/4 v1, 0x0

    .line 172
    .local v1, "duration":I
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getTimeout()I

    move-result v3

    move v7, v3

    .line 173
    .local v7, "timeoutMillis":I
    if-lez v7, :cond_db

    .line 174
    const/16 v3, 0xa

    if-ge v7, v3, :cond_d5

    goto :goto_d7

    :cond_d5
    div-int/lit8 v2, v7, 0xa

    :goto_d7
    move v1, v2

    move/from16 v16, v1

    goto :goto_dd

    .line 173
    :cond_db
    move/from16 v16, v1

    .line 178
    .end local v1    # "duration":I
    .local v16, "duration":I
    :goto_dd
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertiseSettings;->getVendorInterval()I

    move-result v1

    move v6, v1

    .line 179
    .local v6, "vendorAdvInterval":I
    invoke-virtual {v8, v6}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setVendorInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    .line 182
    move-object/from16 v5, p1

    invoke-virtual {v10, v11, v5}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->wrapOldCallback(Landroid/bluetooth/le/AdvertiseCallback;Landroid/bluetooth/le/AdvertiseSettings;)Landroid/bluetooth/le/AdvertisingSetCallback;

    move-result-object v1

    move-object v4, v1

    .line 183
    .local v4, "wrapped":Landroid/bluetooth/le/AdvertisingSetCallback;
    iget-object v1, v10, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    invoke-interface {v1, v11, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    nop

    .line 185
    invoke-virtual {v8}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->build()Landroid/bluetooth/le/AdvertisingSetParameters;

    move-result-object v2

    .line 184
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v20, v4

    .end local v4    # "wrapped":Landroid/bluetooth/le/AdvertisingSetCallback;
    .local v20, "wrapped":Landroid/bluetooth/le/AdvertisingSetCallback;
    move-object/from16 v4, p3

    move-object/from16 v5, v17

    move/from16 v17, v6

    .end local v6    # "vendorAdvInterval":I
    .local v17, "vendorAdvInterval":I
    move-object/from16 v6, v18

    move/from16 v18, v7

    .end local v7    # "timeoutMillis":I
    .local v18, "timeoutMillis":I
    move/from16 v7, v16

    move-object/from16 v21, v8

    .end local v8    # "parameters":Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .local v21, "parameters":Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    move/from16 v8, v19

    move-object/from16 v9, v20

    invoke-virtual/range {v1 .. v9}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;)V

    .line 193
    .end local v0    # "isConnectable":Z
    .end local v13    # "isDiscoverable":Z
    .end local v14    # "hasFlags":Z
    .end local v16    # "duration":I
    .end local v17    # "vendorAdvInterval":I
    .end local v18    # "timeoutMillis":I
    .end local v20    # "wrapped":Landroid/bluetooth/le/AdvertisingSetCallback;
    .end local v21    # "parameters":Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    monitor-exit v12

    .line 194
    return-void

    .line 135
    .restart local v0    # "isConnectable":Z
    .restart local v13    # "isDiscoverable":Z
    .restart local v14    # "hasFlags":Z
    :cond_119
    :goto_119
    invoke-direct {v10, v11, v2}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->postStartFailure(Landroid/bluetooth/le/AdvertiseCallback;I)V

    .line 136
    monitor-exit v12

    return-void

    .line 128
    .end local v0    # "isConnectable":Z
    .end local v13    # "isDiscoverable":Z
    .end local v14    # "hasFlags":Z
    :cond_11e
    move-object/from16 v15, p2

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/le/BluetoothLeAdvertiser;
    .end local p1    # "settings":Landroid/bluetooth/le/AdvertiseSettings;
    .end local p2    # "advertiseData":Landroid/bluetooth/le/AdvertiseData;
    .end local p3    # "scanResponse":Landroid/bluetooth/le/AdvertiseData;
    .end local p4    # "callback":Landroid/bluetooth/le/AdvertiseCallback;
    throw v0

    .line 193
    .restart local p0    # "this":Landroid/bluetooth/le/BluetoothLeAdvertiser;
    .restart local p1    # "settings":Landroid/bluetooth/le/AdvertiseSettings;
    .restart local p2    # "advertiseData":Landroid/bluetooth/le/AdvertiseData;
    .restart local p3    # "scanResponse":Landroid/bluetooth/le/AdvertiseData;
    .restart local p4    # "callback":Landroid/bluetooth/le/AdvertiseCallback;
    :catchall_128
    move-exception v0

    move-object/from16 v15, p2

    :goto_12b
    monitor-exit v12
    :try_end_12c
    .catchall {:try_start_23 .. :try_end_12c} :catchall_12d

    throw v0

    :catchall_12d
    move-exception v0

    goto :goto_12b
.end method

.method public whitelist startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/BluetoothGattServer;Landroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V
    .registers 33
    .param p1, "parameters"    # Landroid/bluetooth/le/AdvertisingSetParameters;
    .param p2, "advertiseData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p3, "scanResponse"    # Landroid/bluetooth/le/AdvertiseData;
    .param p4, "periodicParameters"    # Landroid/bluetooth/le/PeriodicAdvertisingParameters;
    .param p5, "periodicData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p6, "duration"    # I
    .param p7, "maxExtendedAdvertisingEvents"    # I
    .param p8, "gattServer"    # Landroid/bluetooth/BluetoothGattServer;
    .param p9, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;
    .param p10, "handler"    # Landroid/os/Handler;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 505
    move-object/from16 v1, p0

    move-object/from16 v13, p2

    move-object/from16 v14, p3

    move/from16 v15, p6

    move/from16 v12, p7

    move-object/from16 v11, p9

    move-object/from16 v10, p10

    iget-object v0, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/le/BluetoothLeUtils;->checkAdapterStateOn(Landroid/bluetooth/BluetoothAdapter;)V

    .line 506
    if-eqz v11, :cond_1a8

    .line 510
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertisingSetParameters;->isConnectable()Z

    move-result v16

    .line 511
    .local v16, "isConnectable":Z
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertisingSetParameters;->isDiscoverable()Z

    move-result v17

    .line 512
    .local v17, "isDiscoverable":Z
    const/4 v0, 0x0

    if-eqz v16, :cond_24

    if-eqz v17, :cond_24

    const/4 v2, 0x1

    goto :goto_25

    :cond_24
    move v2, v0

    :goto_25
    move v9, v2

    .line 513
    .local v9, "hasFlags":Z
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertisingSetParameters;->isLegacy()Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 514
    invoke-direct {v1, v13, v9}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I

    move-result v2

    const/16 v3, 0x1f

    if-gt v2, v3, :cond_46

    .line 518
    invoke-direct {v1, v14, v0}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I

    move-result v2

    if-gt v2, v3, :cond_3e

    move-object/from16 v8, p5

    goto/16 :goto_b3

    .line 519
    :cond_3e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Legacy scan response data too big"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 515
    :cond_46
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Legacy advertising data too big"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 522
    :cond_4e
    iget-object v2, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->isLeCodedPhySupported()Z

    move-result v2

    .line 523
    .local v2, "supportCodedPhy":Z
    iget-object v3, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->isLe2MPhySupported()Z

    move-result v3

    .line 524
    .local v3, "support2MPhy":Z
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertisingSetParameters;->getPrimaryPhy()I

    move-result v4

    .line 525
    .local v4, "pphy":I
    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/le/AdvertisingSetParameters;->getSecondaryPhy()I

    move-result v5

    .line 526
    .local v5, "sphy":I
    const/4 v6, 0x3

    if-ne v4, v6, :cond_70

    if-eqz v2, :cond_68

    goto :goto_70

    .line 527
    :cond_68
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v6, "Unsupported primary PHY selected"

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 530
    :cond_70
    :goto_70
    if-ne v5, v6, :cond_74

    if-eqz v2, :cond_7a

    :cond_74
    const/4 v6, 0x2

    if-ne v5, v6, :cond_82

    if-eqz v3, :cond_7a

    goto :goto_82

    .line 532
    :cond_7a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v6, "Unsupported secondary PHY selected"

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 535
    :cond_82
    :goto_82
    iget-object v6, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v6}, Landroid/bluetooth/BluetoothAdapter;->getLeMaximumAdvertisingDataLength()I

    move-result v6

    .line 536
    .local v6, "maxData":I
    invoke-direct {v1, v13, v9}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I

    move-result v7

    if-gt v7, v6, :cond_19e

    .line 540
    invoke-direct {v1, v14, v0}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I

    move-result v7

    if-gt v7, v6, :cond_194

    .line 544
    move-object/from16 v8, p5

    invoke-direct {v1, v8, v0}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->totalBytes(Landroid/bluetooth/le/AdvertiseData;Z)I

    move-result v7

    if-gt v7, v6, :cond_18a

    .line 548
    iget-object v7, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v7}, Landroid/bluetooth/BluetoothAdapter;->isLePeriodicAdvertisingSupported()Z

    move-result v7

    .line 549
    .local v7, "supportPeriodic":Z
    if-eqz p4, :cond_b1

    if-eqz v7, :cond_a7

    goto :goto_b3

    .line 550
    :cond_a7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    move/from16 v18, v2

    .end local v2    # "supportCodedPhy":Z
    .local v18, "supportCodedPhy":Z
    const-string v2, "Controller does not support LE Periodic Advertising"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 549
    .end local v18    # "supportCodedPhy":Z
    .restart local v2    # "supportCodedPhy":Z
    :cond_b1
    move/from16 v18, v2

    .line 555
    .end local v2    # "supportCodedPhy":Z
    .end local v3    # "support2MPhy":Z
    .end local v4    # "pphy":I
    .end local v5    # "sphy":I
    .end local v6    # "maxData":I
    .end local v7    # "supportPeriodic":Z
    :goto_b3
    if-ltz v12, :cond_16b

    const/16 v2, 0xff

    if-gt v12, v2, :cond_16b

    .line 560
    if-eqz v12, :cond_cc

    iget-object v2, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 561
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->isLePeriodicAdvertisingSupported()Z

    move-result v2

    if-eqz v2, :cond_c4

    goto :goto_cc

    .line 562
    :cond_c4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Can\'t use maxExtendedAdvertisingEvents with controller that don\'t support LE Extended Advertising"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 567
    :cond_cc
    :goto_cc
    if-ltz v15, :cond_14c

    const v2, 0xffff

    if-gt v15, v2, :cond_14c

    .line 571
    iget-object v2, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothGatt()Landroid/bluetooth/IBluetoothGatt;

    move-result-object v18

    .line 573
    .local v18, "gatt":Landroid/bluetooth/IBluetoothGatt;
    const/4 v7, 0x4

    const-string v6, "BluetoothLeAdvertiser"

    if-nez v18, :cond_e7

    .line 574
    const-string v0, "Bluetooth GATT is null"

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    invoke-direct {v1, v10, v11, v7}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->postStartSetFailure(Landroid/os/Handler;Landroid/bluetooth/le/AdvertisingSetCallback;I)V

    .line 577
    return-void

    .line 580
    :cond_e7
    invoke-virtual {v1, v11, v10}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->wrap(Landroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)Landroid/bluetooth/le/IAdvertisingSetCallback;

    move-result-object v5

    .line 581
    .local v5, "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    iget-object v2, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mCallbackWrappers:Ljava/util/Map;

    invoke-interface {v2, v11, v5}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_144

    .line 587
    nop

    .line 595
    if-nez p8, :cond_f7

    goto :goto_fb

    :cond_f7
    :try_start_f7
    invoke-virtual/range {p8 .. p8}, Landroid/bluetooth/BluetoothGattServer;->getServerIf()I

    move-result v0

    :goto_fb
    iget-object v4, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mAttributionSource:Landroid/content/AttributionSource;
    :try_end_fd
    .catch Landroid/os/RemoteException; {:try_start_f7 .. :try_end_fd} :catch_132
    .catch Ljava/lang/SecurityException; {:try_start_f7 .. :try_end_fd} :catch_125

    .line 587
    move-object/from16 v2, v18

    move-object/from16 v3, p1

    move-object/from16 v19, v4

    move-object/from16 v4, p2

    move-object/from16 v20, v5

    .end local v5    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .local v20, "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    move-object/from16 v5, p3

    move-object v13, v6

    move-object/from16 v6, p4

    move v14, v7

    move-object/from16 v7, p5

    move/from16 v8, p6

    move/from16 v21, v9

    .end local v9    # "hasFlags":Z
    .local v21, "hasFlags":Z
    move/from16 v9, p7

    move-object v15, v10

    move v10, v0

    move-object v14, v11

    move-object/from16 v11, v20

    move-object/from16 v12, v19

    :try_start_11c
    invoke-interface/range {v2 .. v12}, Landroid/bluetooth/IBluetoothGatt;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IIILandroid/bluetooth/le/IAdvertisingSetCallback;Landroid/content/AttributionSource;)V
    :try_end_11f
    .catch Landroid/os/RemoteException; {:try_start_11c .. :try_end_11f} :catch_123
    .catch Ljava/lang/SecurityException; {:try_start_11c .. :try_end_11f} :catch_121

    .line 606
    nop

    .line 607
    return-void

    .line 603
    :catch_121
    move-exception v0

    goto :goto_12c

    .line 598
    :catch_123
    move-exception v0

    goto :goto_13a

    .line 603
    .end local v20    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .end local v21    # "hasFlags":Z
    .restart local v5    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .restart local v9    # "hasFlags":Z
    :catch_125
    move-exception v0

    move-object/from16 v20, v5

    move/from16 v21, v9

    move-object v15, v10

    move-object v14, v11

    .line 604
    .end local v5    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .end local v9    # "hasFlags":Z
    .local v0, "e":Ljava/lang/SecurityException;
    .restart local v20    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .restart local v21    # "hasFlags":Z
    :goto_12c
    iget-object v2, v1, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mCallbackWrappers:Ljava/util/Map;

    invoke-interface {v2, v14}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    throw v0

    .line 598
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v20    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .end local v21    # "hasFlags":Z
    .restart local v5    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .restart local v9    # "hasFlags":Z
    :catch_132
    move-exception v0

    move-object/from16 v20, v5

    move-object v13, v6

    move/from16 v21, v9

    move-object v15, v10

    move-object v14, v11

    .line 599
    .end local v5    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .end local v9    # "hasFlags":Z
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v20    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .restart local v21    # "hasFlags":Z
    :goto_13a
    const-string v2, "Failed to start advertising set - "

    invoke-static {v13, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 600
    const/4 v2, 0x4

    invoke-direct {v1, v15, v14, v2}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->postStartSetFailure(Landroid/os/Handler;Landroid/bluetooth/le/AdvertisingSetCallback;I)V

    .line 602
    return-void

    .line 582
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v20    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .end local v21    # "hasFlags":Z
    .restart local v5    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .restart local v9    # "hasFlags":Z
    :cond_144
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "callback instance already associated with advertising"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 567
    .end local v5    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .end local v18    # "gatt":Landroid/bluetooth/IBluetoothGatt;
    :cond_14c
    move/from16 v21, v9

    move-object v15, v10

    move-object v14, v11

    .line 568
    .end local v9    # "hasFlags":Z
    .restart local v21    # "hasFlags":Z
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "duration out of range: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v7, p6

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 555
    .end local v21    # "hasFlags":Z
    .restart local v9    # "hasFlags":Z
    :cond_16b
    move/from16 v21, v9

    move-object v14, v11

    move v7, v15

    .line 556
    .end local v9    # "hasFlags":Z
    .restart local v21    # "hasFlags":Z
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "maxExtendedAdvertisingEvents out of range: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v8, p7

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 545
    .end local v21    # "hasFlags":Z
    .restart local v2    # "supportCodedPhy":Z
    .restart local v3    # "support2MPhy":Z
    .restart local v4    # "pphy":I
    .local v5, "sphy":I
    .restart local v6    # "maxData":I
    .restart local v9    # "hasFlags":Z
    :cond_18a
    move/from16 v18, v2

    .end local v2    # "supportCodedPhy":Z
    .local v18, "supportCodedPhy":Z
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Periodic advertising data too big"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 541
    .end local v18    # "supportCodedPhy":Z
    .restart local v2    # "supportCodedPhy":Z
    :cond_194
    move/from16 v18, v2

    .end local v2    # "supportCodedPhy":Z
    .restart local v18    # "supportCodedPhy":Z
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Scan response data too big"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 537
    .end local v18    # "supportCodedPhy":Z
    .restart local v2    # "supportCodedPhy":Z
    :cond_19e
    move/from16 v18, v2

    .end local v2    # "supportCodedPhy":Z
    .restart local v18    # "supportCodedPhy":Z
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Advertising data too big"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 507
    .end local v3    # "support2MPhy":Z
    .end local v4    # "pphy":I
    .end local v5    # "sphy":I
    .end local v6    # "maxData":I
    .end local v9    # "hasFlags":Z
    .end local v16    # "isConnectable":Z
    .end local v17    # "isDiscoverable":Z
    .end local v18    # "supportCodedPhy":Z
    :cond_1a8
    move-object v14, v11

    move v8, v12

    move v7, v15

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "callback cannot be null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;)V
    .registers 19
    .param p1, "parameters"    # Landroid/bluetooth/le/AdvertisingSetParameters;
    .param p2, "advertiseData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p3, "scanResponse"    # Landroid/bluetooth/le/AdvertiseData;
    .param p4, "periodicParameters"    # Landroid/bluetooth/le/PeriodicAdvertisingParameters;
    .param p5, "periodicData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p6, "duration"    # I
    .param p7, "maxExtendedAdvertisingEvents"    # I
    .param p8, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;

    .line 382
    new-instance v9, Landroid/os/Handler;

    .line 391
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 382
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V

    .line 392
    return-void
.end method

.method public whitelist startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V
    .registers 21
    .param p1, "parameters"    # Landroid/bluetooth/le/AdvertisingSetParameters;
    .param p2, "advertiseData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p3, "scanResponse"    # Landroid/bluetooth/le/AdvertiseData;
    .param p4, "periodicParameters"    # Landroid/bluetooth/le/PeriodicAdvertisingParameters;
    .param p5, "periodicData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p6, "duration"    # I
    .param p7, "maxExtendedAdvertisingEvents"    # I
    .param p8, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;
    .param p9, "handler"    # Landroid/os/Handler;

    .line 437
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v0 .. v10}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/BluetoothGattServer;Landroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V

    .line 448
    return-void
.end method

.method public whitelist startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertisingSetCallback;)V
    .registers 17
    .param p1, "parameters"    # Landroid/bluetooth/le/AdvertisingSetParameters;
    .param p2, "advertiseData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p3, "scanResponse"    # Landroid/bluetooth/le/AdvertiseData;
    .param p4, "periodicParameters"    # Landroid/bluetooth/le/PeriodicAdvertisingParameters;
    .param p5, "periodicData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p6, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;

    .line 285
    new-instance v9, Landroid/os/Handler;

    .line 294
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 285
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v8, p6

    invoke-virtual/range {v0 .. v9}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V

    .line 295
    return-void
.end method

.method public whitelist startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V
    .registers 18
    .param p1, "parameters"    # Landroid/bluetooth/le/AdvertisingSetParameters;
    .param p2, "advertiseData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p3, "scanResponse"    # Landroid/bluetooth/le/AdvertiseData;
    .param p4, "periodicParameters"    # Landroid/bluetooth/le/PeriodicAdvertisingParameters;
    .param p5, "periodicData"    # Landroid/bluetooth/le/AdvertiseData;
    .param p6, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;
    .param p7, "handler"    # Landroid/os/Handler;

    .line 331
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-virtual/range {v0 .. v9}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V

    .line 341
    return-void
.end method

.method public whitelist stopAdvertising(Landroid/bluetooth/le/AdvertiseCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/bluetooth/le/AdvertiseCallback;

    .line 240
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    monitor-enter v0

    .line 241
    if-eqz p1, :cond_1e

    .line 244
    :try_start_5
    iget-object v1, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/le/AdvertisingSetCallback;

    .line 245
    .local v1, "wrapper":Landroid/bluetooth/le/AdvertisingSetCallback;
    if-nez v1, :cond_11

    monitor-exit v0

    return-void

    .line 247
    :cond_11
    invoke-virtual {p0, v1}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->stopAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetCallback;)V

    .line 249
    iget-object v2, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mLegacyAdvertisers:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    nop

    .end local v1    # "wrapper":Landroid/bluetooth/le/AdvertisingSetCallback;
    monitor-exit v0

    .line 251
    return-void

    .line 250
    :catchall_1c
    move-exception v1

    goto :goto_26

    .line 242
    :cond_1e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "callback cannot be null"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/le/BluetoothLeAdvertiser;
    .end local p1    # "callback":Landroid/bluetooth/le/AdvertiseCallback;
    throw v1

    .line 250
    .restart local p0    # "this":Landroid/bluetooth/le/BluetoothLeAdvertiser;
    .restart local p1    # "callback":Landroid/bluetooth/le/AdvertiseCallback;
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_1c

    throw v1
.end method

.method public whitelist stopAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetCallback;)V
    .registers 7
    .param p1, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;

    .line 617
    if-eqz p1, :cond_2a

    .line 621
    iget-object v0, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mCallbackWrappers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/le/IAdvertisingSetCallback;

    .line 622
    .local v0, "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    if-nez v0, :cond_d

    .line 623
    return-void

    .line 626
    :cond_d
    iget-object v1, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothGatt()Landroid/bluetooth/IBluetoothGatt;

    move-result-object v1

    .line 627
    .local v1, "gatt":Landroid/bluetooth/IBluetoothGatt;
    const-string v2, "BluetoothLeAdvertiser"

    if-nez v1, :cond_1d

    .line 628
    const-string v3, "Bluetooth GATT is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    return-void

    .line 632
    :cond_1d
    :try_start_1d
    iget-object v3, p0, Landroid/bluetooth/le/BluetoothLeAdvertiser;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v1, v0, v3}, Landroid/bluetooth/IBluetoothGatt;->stopAdvertisingSet(Landroid/bluetooth/le/IAdvertisingSetCallback;Landroid/content/AttributionSource;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_22} :catch_23

    .line 635
    goto :goto_29

    .line 633
    :catch_23
    move-exception v3

    .line 634
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "Failed to stop advertising - "

    invoke-static {v2, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 636
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_29
    return-void

    .line 618
    .end local v0    # "wrapped":Landroid/bluetooth/le/IAdvertisingSetCallback;
    .end local v1    # "gatt":Landroid/bluetooth/IBluetoothGatt;
    :cond_2a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o wrap(Landroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)Landroid/bluetooth/le/IAdvertisingSetCallback;
    .registers 4
    .param p1, "callback"    # Landroid/bluetooth/le/AdvertisingSetCallback;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 747
    new-instance v0, Landroid/bluetooth/le/BluetoothLeAdvertiser$2;

    invoke-direct {v0, p0, p2, p1}, Landroid/bluetooth/le/BluetoothLeAdvertiser$2;-><init>(Landroid/bluetooth/le/BluetoothLeAdvertiser;Landroid/os/Handler;Landroid/bluetooth/le/AdvertisingSetCallback;)V

    return-object v0
.end method

.method greylist-max-o wrapOldCallback(Landroid/bluetooth/le/AdvertiseCallback;Landroid/bluetooth/le/AdvertiseSettings;)Landroid/bluetooth/le/AdvertisingSetCallback;
    .registers 4
    .param p1, "callback"    # Landroid/bluetooth/le/AdvertiseCallback;
    .param p2, "settings"    # Landroid/bluetooth/le/AdvertiseSettings;

    .line 201
    new-instance v0, Landroid/bluetooth/le/BluetoothLeAdvertiser$1;

    invoke-direct {v0, p0, p1, p2}, Landroid/bluetooth/le/BluetoothLeAdvertiser$1;-><init>(Landroid/bluetooth/le/BluetoothLeAdvertiser;Landroid/bluetooth/le/AdvertiseCallback;Landroid/bluetooth/le/AdvertiseSettings;)V

    return-object v0
.end method
