.class Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;
.super Landroid/bluetooth/BluetoothGattServerCallback;
.source "GattTransportServerProvider.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattServerCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCharacteristicReadRequest(Landroid/bluetooth/BluetoothDevice;IILandroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 11

    .line 113
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onCharacteristicReadRequest"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-virtual {p4}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {v1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmOutControlPointCharacteristic(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 115
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p4

    const-string v0, "onRead OutControlPointCharacteristic"

    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object p4, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p4}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmBluetoothGattServer(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object v0

    iget-object p4, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p4}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmOutControlPointCharacteristic(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p4

    .line 121
    invoke-virtual {p4}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v5

    const/4 v3, 0x0

    move-object v1, p1

    move v2, p2

    move v4, p3

    .line 116
    invoke-virtual/range {v0 .. v5}, Landroid/bluetooth/BluetoothGattServer;->sendResponse(Landroid/bluetooth/BluetoothDevice;III[B)Z

    .line 122
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$mprocessOutDataPacket(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Z

    return-void

    .line 124
    :cond_43
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onRead unknown "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCharacteristicWriteRequest(Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothGattCharacteristic;ZZI[B)V
    .registers 14

    .line 137
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCharacteristicWriteRequest uuid:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 140
    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p4

    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {v0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmCapabilitiesCharacteristic(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_70

    .line 144
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p3

    const-string p4, "onWrite CapabilitiesCharacteristic"

    invoke-static {p3, p4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    iget-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p7}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->fromBytes([B)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    move-result-object p4

    invoke-static {p3, p4}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fputmRemoteCapabilities(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;)V

    .line 147
    iget-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p3}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmRemoteCapabilities(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    move-result-object p3

    if-nez p3, :cond_64

    if-eqz p5, :cond_b0

    .line 162
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmBluetoothGattServer(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object p0

    const/16 p4, 0x101

    move v4, p6

    const/4 p6, 0x0

    move p3, p2

    move p5, v4

    move-object p2, p1

    move-object p1, p0

    invoke-virtual/range {p1 .. p6}, Landroid/bluetooth/BluetoothGattServer;->sendResponse(Landroid/bluetooth/BluetoothDevice;III[B)Z

    return-void

    .line 148
    :cond_64
    iget-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmTransportServerCallback(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Lcom/android/server/uwb/discovery/TransportServerProvider$TransportServerCallback;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmRemoteCapabilities(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    const/4 p0, 0x0

    throw p0

    :cond_70
    move-object v1, p1

    move v2, p2

    move v4, p6

    .line 170
    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p2}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmInControlPointCharacteristic(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    .line 171
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b1

    .line 172
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onWrite InControlPointCharacteristic"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p1, p7}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$mprocessInDataPacket(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;[B)Z

    move-result p1

    if-eqz p5, :cond_b0

    .line 185
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    if-eqz p1, :cond_a6

    .line 178
    invoke-static {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmBluetoothGattServer(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object v0

    const/4 v3, 0x0

    move-object v5, p7

    invoke-virtual/range {v0 .. v5}, Landroid/bluetooth/BluetoothGattServer;->sendResponse(Landroid/bluetooth/BluetoothDevice;III[B)Z

    return-void

    .line 185
    :cond_a6
    invoke-static {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmBluetoothGattServer(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object v0

    const/16 v3, 0x101

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/bluetooth/BluetoothGattServer;->sendResponse(Landroid/bluetooth/BluetoothDevice;III[B)Z

    :cond_b0
    return-void

    .line 194
    :cond_b1
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onWrite unknown "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 6

    .line 97
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onConnectionStateChange state:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Device:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p3, :cond_2b

    .line 99
    iget-object p2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    const/4 p3, 0x0

    invoke-static {p2, p3}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fputmConnected(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Z)V

    .line 100
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p0, p1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$mstartProcessing(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Landroid/bluetooth/BluetoothDevice;)V

    return-void

    :cond_2b
    const/4 p2, 0x2

    if-ne p3, p2, :cond_39

    .line 102
    iget-object p2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    const/4 p3, 0x1

    invoke-static {p2, p3}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fputmConnected(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Z)V

    .line 103
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p0, p1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$mstartProcessing(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Landroid/bluetooth/BluetoothDevice;)V

    :cond_39
    return-void
.end method

.method public onDescriptorWriteRequest(Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothGattDescriptor;ZZI[B)V
    .registers 14

    .line 207
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDescriptorWriteRequest uuid:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 210
    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 207
    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object p4

    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {v0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmOutControlPointCccdDescriptor(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_99

    .line 214
    sget-object p3, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    invoke-static {p3, p7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p3

    if-eqz p3, :cond_5f

    .line 216
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Enable OutControlPoint value notifications: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    const/4 p4, 0x1

    invoke-static {p3, p4}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fputmNotificationEnabled(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Z)V

    .line 218
    iget-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p3, p1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$mstartProcessing(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Landroid/bluetooth/BluetoothDevice;)V

    goto :goto_87

    .line 219
    :cond_5f
    sget-object p3, Landroid/bluetooth/BluetoothGattDescriptor;->DISABLE_NOTIFICATION_VALUE:[B

    invoke-static {p3, p7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p3

    if-eqz p3, :cond_87

    .line 221
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Disable OutControlPoint value notifications: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    iget-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    const/4 p4, 0x0

    invoke-static {p3, p4}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fputmNotificationEnabled(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Z)V

    .line 223
    iget-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p3, p1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$mstartProcessing(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Landroid/bluetooth/BluetoothDevice;)V

    :cond_87
    :goto_87
    if-eqz p5, :cond_c4

    .line 226
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmBluetoothGattServer(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object p0

    const/4 p4, 0x0

    move p3, p2

    move p5, p6

    move-object p6, p7

    move-object p2, p1

    move-object p1, p0

    invoke-virtual/range {p1 .. p6}, Landroid/bluetooth/BluetoothGattServer;->sendResponse(Landroid/bluetooth/BluetoothDevice;III[B)Z

    return-void

    :cond_99
    move v2, p2

    move v4, p6

    move-object p2, p1

    .line 230
    invoke-static {}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p6, "onDescriptorWrite unknown "

    invoke-direct {p4, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p5, :cond_c4

    .line 232
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-static {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->-$$Nest$fgetmBluetoothGattServer(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object v0

    const/16 v3, 0x101

    const/4 v5, 0x0

    move-object v1, p2

    invoke-virtual/range {v0 .. v5}, Landroid/bluetooth/BluetoothGattServer;->sendResponse(Landroid/bluetooth/BluetoothDevice;III[B)Z

    :cond_c4
    return-void
.end method
