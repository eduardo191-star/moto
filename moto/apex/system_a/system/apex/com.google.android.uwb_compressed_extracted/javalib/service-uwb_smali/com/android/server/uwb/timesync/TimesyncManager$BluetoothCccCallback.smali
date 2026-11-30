.class Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;
.super Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback$Stub;
.source "TimesyncManager.java"


# instance fields
.field private final mCallback:Landroid/uwb/timesync/IEventCallback;

.field private final mContext:Landroid/content/Context;

.field private final mUwbManager:Landroid/uwb/UwbManager;

.field private final mVendorUciCallback:Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;

.field private final mVendorUciQueue:Ljava/util/concurrent/BlockingQueue;


# direct methods
.method private constructor <init>(Landroid/uwb/timesync/IBleLmpEventListener;Landroid/content/Context;Landroid/uwb/UwbManager;)V
    .registers 6

    .line 389
    new-instance v0, Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p1, v1}, Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;-><init>(Landroid/content/Context;Landroid/uwb/timesync/IBleLmpEventListener;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V

    invoke-direct {p0, v0, p2, p3}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;-><init>(Landroid/uwb/timesync/IEventCallback;Landroid/content/Context;Landroid/uwb/UwbManager;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/uwb/timesync/IBleLmpEventListener;Landroid/content/Context;Landroid/uwb/UwbManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;-><init>(Landroid/uwb/timesync/IBleLmpEventListener;Landroid/content/Context;Landroid/uwb/UwbManager;)V

    return-void
.end method

.method private constructor <init>(Landroid/uwb/timesync/IEventCallback;Landroid/content/Context;Landroid/uwb/UwbManager;)V
    .registers 5

    .line 377
    invoke-direct {p0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback$Stub;-><init>()V

    .line 378
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mCallback:Landroid/uwb/timesync/IEventCallback;

    .line 379
    iput-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mContext:Landroid/content/Context;

    .line 380
    iput-object p3, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mUwbManager:Landroid/uwb/UwbManager;

    .line 381
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mVendorUciQueue:Ljava/util/concurrent/BlockingQueue;

    .line 382
    new-instance p2, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;-><init>(Ljava/util/concurrent/BlockingQueue;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V

    iput-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mVendorUciCallback:Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;

    .line 383
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    invoke-virtual {p3, p0, p2}, Landroid/uwb/UwbManager;->registerUwbVendorUciCallback(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$UwbVendorUciCallback;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/uwb/timesync/IEventCallback;Landroid/content/Context;Landroid/uwb/UwbManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;-><init>(Landroid/uwb/timesync/IEventCallback;Landroid/content/Context;Landroid/uwb/UwbManager;)V

    return-void
.end method

.method private static directionFromHal(B)I
    .registers 2

    if-eqz p0, :cond_e

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x0

    return p0

    .line 353
    :cond_7
    sget-object p0, Landroid/uwb/timesync/CccDkTimeSync$Direction;->RX:Landroid/uwb/timesync/CccDkTimeSync$Direction;

    invoke-virtual {p0}, Landroid/uwb/timesync/CccDkTimeSync$Direction;->ordinal()I

    move-result p0

    return p0

    .line 351
    :cond_e
    sget-object p0, Landroid/uwb/timesync/CccDkTimeSync$Direction;->TX:Landroid/uwb/timesync/CccDkTimeSync$Direction;

    invoke-virtual {p0}, Landroid/uwb/timesync/CccDkTimeSync$Direction;->ordinal()I

    move-result p0

    return p0
.end method

.method private static eventFromHal(B)I
    .registers 2

    if-eqz p0, :cond_e

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x0

    return p0

    .line 364
    :cond_7
    sget-object p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;->LL_PHY_UPDATE_IND:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;

    invoke-virtual {p0}, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;->ordinal()I

    move-result p0

    return p0

    .line 362
    :cond_e
    sget-object p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;->CONNECT_IND:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;

    invoke-virtual {p0}, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;->ordinal()I

    move-result p0

    return p0
.end method

.method private timestampFromHal(Landroid/hardware/bluetooth/lmp_event/Timestamp;)Landroid/uwb/timesync/BleTimestamp;
    .registers 14

    .line 254
    :goto_0
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mVendorUciQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_9

    goto :goto_0

    :cond_9
    const/16 v0, 0x10

    .line 258
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 259
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 260
    iget-wide v1, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->systemTimeUs:J

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 261
    iget-wide v1, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->bluetoothTimeUs:J

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 262
    iget-object v1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mUwbManager:Landroid/uwb/UwbManager;

    const/4 v2, 0x3

    .line 264
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    const/16 v3, 0xc

    .line 262
    invoke-virtual {v1, v3, v2, v0}, Landroid/uwb/UwbManager;->sendVendorUciMessage(II[B)I

    move-result v0

    if-nez v0, :cond_dc

    .line 274
    :try_start_2d
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mVendorUciQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTIMEOUT()J

    move-result-wide v0

    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTIMEOUT_UNIT()Ljava/util/concurrent/TimeUnit;

    move-result-object v2

    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;
    :try_end_3d
    .catch Ljava/lang/InterruptedException; {:try_start_2d .. :try_end_3d} :catch_c6

    if-eqz p0, :cond_be

    .line 284
    iget-byte v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;->status:B

    if-nez v0, :cond_4b

    .line 287
    iget-wide v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;->timestampUs:J

    iget-wide v2, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->systemTimeUs:J

    sub-long/2addr v0, v2

    .line 288
    iget p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;->uncertaintyUs:I

    goto :goto_83

    :cond_4b
    const/4 v1, 0x7

    if-eq v0, v1, :cond_67

    const/16 v1, 0x8

    if-ne v0, v1, :cond_53

    goto :goto_67

    .line 306
    :cond_53
    new-instance p0, Ljava/lang/RuntimeException;

    .line 307
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 306
    const-string v0, "Timestamp conversion failed: %d"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 302
    :cond_67
    :goto_67
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    iget-byte p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;->status:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "UWB HAL doesn\'t convert timestamps: %d"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/32 v0, -0x8ca0

    const/16 p0, 0x4650

    .line 310
    :goto_83
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->systemTimeUs:J

    .line 311
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-wide v4, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->systemTimeUs:J

    add-long/2addr v4, v0

    .line 312
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget-wide v5, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->bluetoothTimeUs:J

    .line 313
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 314
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v3

    .line 310
    const-string v4, "systemTime=%d => %d, bluetoothTime=%d, uncertainty=%d us"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    new-instance v4, Landroid/uwb/timesync/BleTimestamp;

    iget-wide v2, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->systemTimeUs:J

    add-long v5, v2, v0

    iget-wide v7, p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->bluetoothTimeUs:J

    .line 343
    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smencodeTimeUncertainty(I)I

    move-result v9

    const/16 v10, 0x64

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/uwb/timesync/BleTimestamp;-><init>(JJIIZ)V

    return-object v4

    .line 276
    :cond_be
    :try_start_be
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Timeout waiting for UCI Vendor Message Response"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_c6
    .catch Ljava/lang/InterruptedException; {:try_start_be .. :try_end_c6} :catch_c6

    :catch_c6
    move-exception v0

    move-object p0, v0

    .line 279
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Communication with UCI Vendor Callback failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 266
    :cond_dc
    new-instance p0, Ljava/lang/RuntimeException;

    .line 267
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 266
    const-string v0, "sendVendorUciMessage failed: %d"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 393
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mUwbManager:Landroid/uwb/UwbManager;

    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mVendorUciCallback:Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;

    invoke-virtual {v0, p0}, Landroid/uwb/UwbManager;->unregisterUwbVendorUciCallback(Landroid/uwb/UwbManager$UwbVendorUciCallback;)V

    return-void
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 431
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 432
    const-string p0, "e9accf971a83a7829786ee24780fa7a5583b5dae"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 438
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onEventGenerated(Landroid/hardware/bluetooth/lmp_event/Timestamp;B[BBBC)V
    .registers 13

    .line 406
    iget-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 407
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mCallback:Landroid/uwb/timesync/IEventCallback;

    .line 409
    invoke-direct {p0, p1}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->timestampFromHal(Landroid/hardware/bluetooth/lmp_event/Timestamp;)Landroid/uwb/timesync/BleTimestamp;

    move-result-object v2

    .line 410
    invoke-static {p4}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->directionFromHal(B)I

    move-result v3

    .line 411
    invoke-static {p5}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->eventFromHal(B)I

    move-result v4

    move-object v1, p3

    move v5, p6

    .line 407
    invoke-interface/range {v0 .. v5}, Landroid/uwb/timesync/IEventCallback;->onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V

    return-void
.end method

.method public onRegistered(Z)V
    .registers 3

    .line 418
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    if-eqz p1, :cond_16

    .line 420
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Register Success"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mCallback:Landroid/uwb/timesync/IEventCallback;

    invoke-interface {p0}, Landroid/uwb/timesync/IEventCallback;->onRegisterSuccess()V

    return-void

    .line 423
    :cond_16
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Register Failed"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->mCallback:Landroid/uwb/timesync/IEventCallback;

    invoke-interface {p0}, Landroid/uwb/timesync/IEventCallback;->onRegisterFailure()V

    return-void
.end method
