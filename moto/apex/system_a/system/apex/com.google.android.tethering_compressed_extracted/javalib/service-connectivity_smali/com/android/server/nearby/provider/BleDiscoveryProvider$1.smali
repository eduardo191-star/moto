.class Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;
.super Landroid/bluetooth/le/ScanCallback;
.source "BleDiscoveryProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/provider/BleDiscoveryProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/provider/BleDiscoveryProvider;


# direct methods
.method public static synthetic $r8$lambda$54eoOjT1PePTeSe-_L4o9nxZ6sY(Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;Landroid/nearby/NearbyDeviceParcelable$Builder;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->lambda$onScanResult$0(Landroid/nearby/NearbyDeviceParcelable$Builder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lkfD8S7ctENJYVJ-Y_-LpRXGX34(Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->lambda$onScanFailed$1()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/nearby/provider/BleDiscoveryProvider;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method

.method private synthetic lambda$onScanFailed$1()V
    .registers 2

    .line 104
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mListener:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;->onError(I)V

    return-void
.end method

.method private synthetic lambda$onScanResult$0(Landroid/nearby/NearbyDeviceParcelable$Builder;)V
    .registers 2

    .line 98
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mListener:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;

    invoke-virtual {p1}, Landroid/nearby/NearbyDeviceParcelable$Builder;->build()Landroid/nearby/NearbyDeviceParcelable;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;->onNearbyDeviceDiscovered(Landroid/nearby/NearbyDeviceParcelable;)V

    return-void
.end method


# virtual methods
.method public onScanFailed(I)V
    .registers 4

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BLE 5.0 Scan failed with error code "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "NearbyService"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object p1, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    iget-object p1, p1, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .registers 6

    .line 75
    new-instance p1, Landroid/nearby/NearbyDeviceParcelable$Builder;

    invoke-direct {p1}, Landroid/nearby/NearbyDeviceParcelable$Builder;-><init>()V

    .line 76
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setDeviceId(J)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v1

    const/4 v2, 0x1

    .line 78
    invoke-virtual {v1, v2}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setMedium(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v1

    .line 79
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setRssi(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v1

    .line 80
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getTxPower()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setTxPower(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v1

    .line 81
    invoke-virtual {v1, v0}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setBluetoothAddress(Ljava/lang/String;)Landroid/nearby/NearbyDeviceParcelable$Builder;

    .line 83
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v0

    if-eqz v0, :cond_5a

    .line 85
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanRecord;->getDeviceName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_41

    .line 87
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanRecord;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setName(Ljava/lang/String;)Landroid/nearby/NearbyDeviceParcelable$Builder;

    .line 89
    :cond_41
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanRecord;->getServiceData()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_5a

    .line 91
    sget-object v2, Lcom/android/server/nearby/presence/PresenceConstants;->PRESENCE_UUID:Landroid/os/ParcelUuid;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_5a

    .line 93
    iget-object v2, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    .line 94
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result p2

    .line 93
    invoke-static {v2, v0, p1, v1, p2}, Lcom/android/server/nearby/provider/BleDiscoveryProvider;->-$$Nest$msetPresenceDevice(Lcom/android/server/nearby/provider/BleDiscoveryProvider;[BLandroid/nearby/NearbyDeviceParcelable$Builder;Ljava/lang/String;I)V

    .line 98
    :cond_5a
    iget-object p2, p0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/BleDiscoveryProvider;

    iget-object p2, p2, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/nearby/provider/BleDiscoveryProvider$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/provider/BleDiscoveryProvider$1;Landroid/nearby/NearbyDeviceParcelable$Builder;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
