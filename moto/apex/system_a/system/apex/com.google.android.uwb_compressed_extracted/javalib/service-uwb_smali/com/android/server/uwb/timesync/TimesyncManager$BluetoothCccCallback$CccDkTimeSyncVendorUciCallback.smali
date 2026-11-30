.class Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;
.super Ljava/lang/Object;
.source "TimesyncManager.java"

# interfaces
.implements Landroid/uwb/UwbManager$UwbVendorUciCallback;


# instance fields
.field private final mQueue:Ljava/util/concurrent/BlockingQueue;


# direct methods
.method private constructor <init>(Ljava/util/concurrent/BlockingQueue;)V
    .registers 2

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;->mQueue:Ljava/util/concurrent/BlockingQueue;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/concurrent/BlockingQueue;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;-><init>(Ljava/util/concurrent/BlockingQueue;)V

    return-void
.end method


# virtual methods
.method public onVendorUciNotification(II[B)V
    .registers 4

    .line 246
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "UCI notification gid=%d oid=%d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onVendorUciResponse(II[B)V
    .registers 10

    const/16 v0, 0xd

    .line 224
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 211
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    .line 212
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    array-length v5, p3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    .line 211
    const-string v4, "onVendorUciResponse %d %d (%d)"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0xc

    if-ne p1, v2, :cond_a3

    const/4 p1, 0x3

    if-ne p2, p1, :cond_a3

    .line 215
    invoke-static {p3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 216
    sget-object p2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 218
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    if-eqz p2, :cond_40

    .line 221
    new-instance p1, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;

    invoke-direct {p1, p2}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;-><init>(B)V

    goto :goto_87

    .line 222
    :cond_40
    array-length v2, p3

    if-ge v2, v0, :cond_60

    .line 223
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    array-length p2, p3

    .line 224
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2, v1}, [Ljava/lang/Object;

    move-result-object p2

    .line 223
    const-string p3, "Timestamp conversion response too short: %d < %d"

    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    new-instance p1, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;

    const/4 p2, 0x6

    invoke-direct {p1, p2}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;-><init>(B)V

    goto :goto_87

    .line 227
    :cond_60
    array-length v2, p3

    if-eq v2, v0, :cond_79

    .line 228
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    array-length p3, p3

    .line 229
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p3, v1}, [Ljava/lang/Object;

    move-result-object p3

    .line 228
    const-string v1, "Ignoring extra bytes in timestamp conversion response: %d > %d"

    invoke-static {v1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    :cond_79
    new-instance p3, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    .line 232
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    invoke-direct {p3, p2, v0, v1, p1}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;-><init>(BJI)V

    move-object p1, p3

    .line 236
    :goto_87
    :try_start_87
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$CccDkTimeSyncVendorUciCallback;->mQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {p0, p1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_8c
    .catch Ljava/lang/InterruptedException; {:try_start_87 .. :try_end_8c} :catch_8d

    return-void

    :catch_8d
    move-exception p0

    .line 238
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Queue put failed with InterruptedException: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a3
    return-void
.end method
