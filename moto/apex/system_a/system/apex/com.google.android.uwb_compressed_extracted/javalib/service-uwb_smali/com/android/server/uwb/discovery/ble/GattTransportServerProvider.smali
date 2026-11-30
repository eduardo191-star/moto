.class public Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;
.super Lcom/android/server/uwb/discovery/TransportServerProvider;
.source "GattTransportServerProvider.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GattTransportServerProvider"


# instance fields
.field private mBluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

.field private mBluetoothGattServerCallback:Landroid/bluetooth/BluetoothGattServerCallback;

.field private mBluetoothManager:Landroid/bluetooth/BluetoothManager;

.field private mCapabilitiesCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private mConnected:Z

.field private mFiraCPService:Landroid/bluetooth/BluetoothGattService;

.field private mInControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

.field private mNotificationEnabled:Z

.field private mOutControlPointCccdDescriptor:Landroid/bluetooth/BluetoothGattDescriptor;

.field private mOutControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private mOutMessageQueue:Ljava/util/ArrayDeque;

.field private mRemoteCapabilities:Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

.field private mRemoteGattDevice:Landroid/bluetooth/BluetoothDevice;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBluetoothGattServer(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattServer;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCapabilitiesCharacteristic(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mCapabilitiesCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInControlPointCharacteristic(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mInControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOutControlPointCccdDescriptor(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattDescriptor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCccdDescriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOutControlPointCharacteristic(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRemoteCapabilities(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteCapabilities:Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTransportServerCallback(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Lcom/android/server/uwb/discovery/TransportServerProvider$TransportServerCallback;
    .registers 1

    .line 0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmConnected(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNotificationEnabled(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mNotificationEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRemoteCapabilities(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteCapabilities:Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessInDataPacket(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;[B)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->processInDataPacket([B)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mprocessOutDataPacket(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->processOutDataPacket()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartProcessing(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;Landroid/bluetooth/BluetoothDevice;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->startProcessing(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/AttributionSource;Landroid/content/Context;ILcom/android/server/uwb/discovery/TransportServerProvider$TransportServerCallback;)V
    .registers 6

    .line 248
    invoke-direct {p0, p3}, Lcom/android/server/uwb/discovery/TransportServerProvider;-><init>(I)V

    .line 68
    new-instance p3, Landroid/bluetooth/BluetoothGattService;

    sget-object p4, Lcom/android/server/uwb/discovery/ble/UuidConstants;->FIRA_CP_PARCEL_UUID:Landroid/os/ParcelUuid;

    .line 70
    invoke-virtual {p4}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object p4

    const/4 v0, 0x0

    invoke-direct {p3, p4, v0}, Landroid/bluetooth/BluetoothGattService;-><init>(Ljava/util/UUID;I)V

    iput-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mFiraCPService:Landroid/bluetooth/BluetoothGattService;

    .line 92
    new-instance p3, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;

    invoke-direct {p3, p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider$1;-><init>(Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;)V

    iput-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothGattServerCallback:Landroid/bluetooth/BluetoothGattServerCallback;

    .line 249
    new-instance p3, Landroid/content/ContextParams$Builder;

    invoke-direct {p3}, Landroid/content/ContextParams$Builder;-><init>()V

    .line 252
    invoke-virtual {p3, p1}, Landroid/content/ContextParams$Builder;->setNextAttributionSource(Landroid/content/AttributionSource;)Landroid/content/ContextParams$Builder;

    move-result-object p1

    .line 253
    invoke-virtual {p1}, Landroid/content/ContextParams$Builder;->build()Landroid/content/ContextParams;

    move-result-object p1

    .line 250
    invoke-virtual {p2, p1}, Landroid/content/Context;->createContext(Landroid/content/ContextParams;)Landroid/content/Context;

    move-result-object p1

    .line 255
    const-class p2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothManager;

    iput-object p2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    .line 256
    iget-object p3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothGattServerCallback:Landroid/bluetooth/BluetoothGattServerCallback;

    .line 257
    invoke-virtual {p2, p1, p3}, Landroid/bluetooth/BluetoothManager;->openGattServer(Landroid/content/Context;Landroid/bluetooth/BluetoothGattServerCallback;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    .line 259
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

    .line 260
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutMessageQueue:Ljava/util/ArrayDeque;

    .line 262
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->setupGattCharacteristic()V

    return-void
.end method

.method private isProcessing()Z
    .registers 1

    .line 452
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteGattDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private processInDataPacket([B)Z
    .registers 8

    .line 373
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->isProcessing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 374
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string p1, "processInDataPacket failed due to server not ready for processing."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 377
    :cond_f
    invoke-static {p1}, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->fromBytes([B)Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;

    move-result-object p1

    if-nez p1, :cond_1d

    .line 379
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string p1, "processInDataPacket failed due to latest FiraConnectorDataPacket cannot be constructed from bytes."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 385
    :cond_1d
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3b

    iget v0, p1, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->secid:I

    iget-object v2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

    .line 386
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;

    iget v2, v2, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->secid:I

    if-eq v0, v2, :cond_3b

    .line 387
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string p1, "processInDataPacket failed due to latest FiraConnectorDataPacket\'s SECID doesn\'t match previous data packet."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 393
    :cond_3b
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 394
    iget-boolean v0, p1, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->lastChainingPacket:Z

    const/4 v2, 0x1

    if-nez v0, :cond_46

    return v2

    .line 398
    :cond_46
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 399
    iget-object v3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_51
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_64

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;

    .line 400
    iget-object v4, v4, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->payload:[B

    array-length v5, v4

    invoke-virtual {v0, v4, v1, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_51

    .line 402
    :cond_64
    iget-object v3, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    .line 404
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->fromBytes([B)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;

    move-result-object v0

    if-nez v0, :cond_7b

    .line 406
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string p1, "processInDataPacket failed due to FiraConnectorMessage cannot be constructed from bytes."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 413
    :cond_7b
    iget p1, p1, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->secid:I

    invoke-super {p0, p1, v0}, Lcom/android/server/uwb/discovery/TransportProvider;->onMessageReceived(ILcom/android/server/uwb/discovery/info/FiraConnectorMessage;)V

    return v2
.end method

.method private processOutDataPacket()Z
    .registers 8

    .line 324
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->isProcessing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 325
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string v0, "processOutDataPacket failed due to server not ready for processing."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 328
    :cond_f
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutMessageQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 329
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string v0, "processOutDataPacket skipped due to empty queue."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 332
    :cond_1f
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutMessageQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;

    .line 333
    iget-object v2, v0, Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;->messageBytes:Ljava/nio/ByteBuffer;

    .line 337
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteCapabilities:Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    iget v4, v4, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->optimizedDataPacketSize:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    .line 336
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    new-array v3, v3, [B

    .line 340
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 342
    new-instance v4, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;

    .line 344
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v6

    xor-int/2addr v6, v5

    iget v0, v0, Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;->secid:I

    invoke-direct {v4, v6, v0, v3}, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;-><init>(ZI[B)V

    .line 348
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_53

    .line 349
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutMessageQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 351
    :cond_53
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v4}, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->toBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    move-result v0

    if-nez v0, :cond_67

    .line 352
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string v0, "processOutDataPacket failed due to fail to set mOutControlPointCharacteristic."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 358
    :cond_67
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    iget-object v2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteGattDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v0, v2, p0, v1}, Landroid/bluetooth/BluetoothGattServer;->notifyCharacteristicChanged(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p0

    if-nez p0, :cond_7b

    .line 360
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string v0, "processOutDataPacket failed due to fail to notifyCharacteristicChanged."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_7b
    return v5
.end method

.method private setupGattCharacteristic()V
    .registers 7

    .line 460
    new-instance v0, Landroid/bluetooth/BluetoothGattCharacteristic;

    sget-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CP_IN_CONTROL_POINT_UUID:Landroid/os/ParcelUuid;

    .line 462
    invoke-virtual {v1}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    const/16 v2, 0x8

    const/16 v3, 0x10

    invoke-direct {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothGattCharacteristic;-><init>(Ljava/util/UUID;II)V

    iput-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mInControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 465
    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mFiraCPService:Landroid/bluetooth/BluetoothGattService;

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothGattService;->addCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    .line 467
    new-instance v0, Landroid/bluetooth/BluetoothGattCharacteristic;

    sget-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CP_OUT_CONTROL_POINT_UUID:Landroid/os/ParcelUuid;

    .line 469
    invoke-virtual {v1}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    const/16 v4, 0x12

    const/4 v5, 0x1

    invoke-direct {v0, v1, v4, v5}, Landroid/bluetooth/BluetoothGattCharacteristic;-><init>(Ljava/util/UUID;II)V

    iput-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 473
    new-instance v0, Landroid/bluetooth/BluetoothGattDescriptor;

    sget-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CCCD_UUID:Landroid/os/ParcelUuid;

    .line 475
    invoke-virtual {v1}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-direct {v0, v1, v5}, Landroid/bluetooth/BluetoothGattDescriptor;-><init>(Ljava/util/UUID;I)V

    iput-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCccdDescriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    .line 476
    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->addDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    .line 477
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mFiraCPService:Landroid/bluetooth/BluetoothGattService;

    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutControlPointCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattService;->addCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    .line 479
    new-instance v0, Landroid/bluetooth/BluetoothGattCharacteristic;

    sget-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CP_FIRA_CONNECTOR_CAPABILITIES_UUID:Landroid/os/ParcelUuid;

    .line 481
    invoke-virtual {v1}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothGattCharacteristic;-><init>(Ljava/util/UUID;II)V

    iput-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mCapabilitiesCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 484
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mFiraCPService:Landroid/bluetooth/BluetoothGattService;

    invoke-virtual {p0, v0}, Landroid/bluetooth/BluetoothGattService;->addCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    return-void
.end method

.method private startProcessing(Landroid/bluetooth/BluetoothDevice;)V
    .registers 5

    .line 425
    iget-boolean v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mConnected:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mNotificationEnabled:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteCapabilities:Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    if-nez v0, :cond_e

    goto :goto_11

    .line 442
    :cond_e
    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteGattDevice:Landroid/bluetooth/BluetoothDevice;

    .line 443
    throw v1

    .line 426
    :cond_11
    :goto_11
    sget-object p1, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Gatt server not fully ready: connected="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mConnected:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", notification enabled="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mNotificationEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", valid capabilities=null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iput-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteCapabilities:Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->isProcessing()Z

    move-result p1

    .line 436
    iput-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteGattDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez p1, :cond_40

    return-void

    .line 438
    :cond_40
    throw v1
.end method


# virtual methods
.method public sendMessage(ILcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z
    .registers 6

    .line 297
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->isProcessing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 298
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string p1, "Sent request failed due to server not ready for processing."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 301
    :cond_f
    invoke-virtual {p2}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->toBytes()[B

    move-result-object p2

    .line 302
    array-length v0, p2

    iget-object v2, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mRemoteCapabilities:Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    iget v2, v2, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->maxMessageBufferSize:I

    if-le v0, v2, :cond_22

    .line 303
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string p1, "Sent request failed due to message size exceeded remote device capabilities."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 308
    :cond_22
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutMessageQueue:Ljava/util/ArrayDeque;

    new-instance v1, Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-direct {v1, p1, p2}, Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;-><init>(ILjava/nio/ByteBuffer;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 311
    iget-object p1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutMessageQueue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->size()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_3e

    .line 312
    invoke-direct {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->processOutDataPacket()Z

    move-result p0

    return p0

    :cond_3e
    return p2
.end method

.method public start()Z
    .registers 3

    .line 267
    invoke-super {p0}, Lcom/android/server/uwb/discovery/TransportProvider;->start()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 270
    :cond_8
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    if-nez v0, :cond_14

    .line 271
    sget-object p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    const-string v0, "start failed due to mBluetoothGattServer is null."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 274
    :cond_14
    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mFiraCPService:Landroid/bluetooth/BluetoothGattService;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattServer;->addService(Landroid/bluetooth/BluetoothGattService;)Z

    move-result v0

    .line 276
    iput-boolean v0, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mStarted:Z

    return v0
.end method

.method public stop()Z
    .registers 3

    .line 282
    invoke-super {p0}, Lcom/android/server/uwb/discovery/TransportProvider;->stop()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 285
    :cond_8
    iget-object v0, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mBluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mFiraCPService:Landroid/bluetooth/BluetoothGattService;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattServer;->removeService(Landroid/bluetooth/BluetoothGattService;)Z

    move-result v0

    .line 288
    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mIncompleteInDataPacketQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 289
    iget-object v1, p0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->mOutMessageQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    xor-int/lit8 v1, v0, 0x1

    .line 291
    iput-boolean v1, p0, Lcom/android/server/uwb/discovery/TransportProvider;->mStarted:Z

    return v0
.end method

.method protected terminateOnError(Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;)V
    .registers 5

    .line 489
    sget-object v0, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GattTransportServerProvider terminated with reason:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;->stop()Z

    const/4 p0, 0x0

    .line 491
    throw p0
.end method
