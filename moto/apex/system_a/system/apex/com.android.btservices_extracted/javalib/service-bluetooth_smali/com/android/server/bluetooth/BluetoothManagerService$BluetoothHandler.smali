.class Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;
.super Landroid/os/Handler;
.source "BluetoothManagerService.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BluetoothHandler"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field mGetNameAddressOnly:Z

.field private mWaitForDisableRetry:I

.field private mWaitForEnableRetry:I

.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1666
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 1667
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    .line 1662
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mGetNameAddressOnly:Z

    return-void
.end method

.method private restartForNewUser(Landroid/os/UserHandle;)V
    .registers 8
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.BLUETOOTH_CONNECT",
            "android.permission.BLUETOOTH_PRIVILEGED"
        }
    .end annotation

    .line 2256
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 2258
    :try_start_d
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    if-eqz p1, :cond_34

    .line 2259
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmBluetoothCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/bluetooth/IBluetoothCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v1

    .line 2260
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 2259
    invoke-virtual {p1, v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->unregisterCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_2e} :catch_32
    .catchall {:try_start_d .. :try_end_2e} :catchall_2f

    goto :goto_34

    :catchall_2f
    move-exception p1

    goto/16 :goto_ba

    :catch_32
    move-exception p1

    goto :goto_42

    .line 2265
    :cond_34
    :goto_34
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_4c

    .line 2263
    :goto_42
    :try_start_42
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unable to unregister"

    invoke-static {v0, v1, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4b
    .catchall {:try_start_42 .. :try_end_4b} :catchall_2f

    goto :goto_34

    .line 2272
    :goto_4c
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v0

    .line 2274
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    .line 2272
    invoke-static {p1, v2, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$maddActiveLog(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;Z)V

    .line 2276
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleDisable(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 2278
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    const/16 v0, 0xc

    const/16 v1, 0xd

    invoke-static {p1, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mbluetoothStateChangeHandler(Lcom/android/server/bluetooth/BluetoothManagerService;II)V

    .line 2280
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    const/16 v0, 0xa

    filled-new-array {v0}, [I

    move-result-object v3

    invoke-static {p1, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mwaitForState(Lcom/android/server/bluetooth/BluetoothManagerService;[I)Z

    move-result p1

    const/4 v3, 0x1

    xor-int/2addr p1, v3

    .line 2282
    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v4, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mbluetoothStateChangeHandler(Lcom/android/server/bluetooth/BluetoothManagerService;II)V

    if-eqz p1, :cond_85

    const-wide/16 v4, 0xbb8

    .line 2290
    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_8a

    :cond_85
    const-wide/16 v4, 0x64

    .line 2292
    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    .line 2295
    :goto_8a
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object p1

    const/16 v1, 0x3c

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2296
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    .line 2298
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v0

    .line 2300
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 2298
    invoke-static {p1, v2, v0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$maddActiveLog(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;Z)V

    .line 2303
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 2304
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    return-void

    .line 2265
    :goto_ba
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 2266
    throw p1
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x6

    const/16 v7, 0xb

    .line 1672
    iget v9, v2, Landroid/os/Message;->what:I

    const-string v10, ""

    const/16 v11, 0x2a

    const/4 v12, 0x3

    const/16 v13, 0xc

    const/4 v14, 0x4

    const/4 v15, 0x1

    const/4 v8, 0x0

    if-eq v9, v15, :cond_9af

    const/4 v0, 0x2

    if-eq v9, v0, :cond_928

    if-eq v9, v12, :cond_8d8

    if-eq v9, v14, :cond_818

    const/16 v0, 0x3c

    if-eq v9, v0, :cond_751

    const/16 v12, 0x64

    if-eq v9, v12, :cond_73d

    const/16 v4, 0x1f4

    if-eq v9, v4, :cond_6b0

    const/16 v4, 0xc9

    const/16 v5, 0xc8

    if-eq v9, v5, :cond_5f8

    const-string v6, "Unable to call enable()"

    const-string v5, "Unable to call disable()"

    const/4 v12, 0x0

    if-eq v9, v4, :cond_458

    const/16 v4, 0x12c

    if-eq v9, v4, :cond_30f

    const/16 v5, 0x12d

    if-eq v9, v5, :cond_2c2

    packed-switch v9, :pswitch_data_b06

    goto/16 :goto_b04

    .line 2148
    :pswitch_42
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;)I

    move-result v2

    add-int/2addr v2, v15

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    .line 2149
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MESSAGE_RESTART_BLUETOOTH_SERVICE: retry count="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2153
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;)I

    move-result v0

    if-ge v0, v3, :cond_8f

    .line 2157
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 2158
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v2

    .line 2160
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 2158
    invoke-static {v0, v14, v2, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$maddActiveLog(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;Z)V

    .line 2162
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    goto/16 :goto_b04

    .line 2164
    :cond_8f
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 2165
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v12}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;Lcom/android/server/bluetooth/AdapterBinder;)V

    .line 2166
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2167
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Reach maximum retry to restart Bluetooth!"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b04

    .line 2105
    :pswitch_b9
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MESSAGE_BLUETOOTH_SERVICE_DISCONNECTED"

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2106
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 2109
    :try_start_cf
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v2
    :try_end_d5
    .catchall {:try_start_cf .. :try_end_d5} :catchall_18c

    if-nez v2, :cond_e6

    .line 2116
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    goto/16 :goto_b04

    .line 2112
    :cond_e6
    :try_start_e6
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2, v12}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;Lcom/android/server/bluetooth/AdapterBinder;)V

    .line 2113
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmSupportedProfileList(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2114
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmIsUserSwitch(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    :try_end_f9
    .catchall {:try_start_e6 .. :try_end_f9} :catchall_18c

    .line 2116
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2120
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$maddCrashLog(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 2121
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v3

    .line 2123
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x7

    .line 2121
    invoke-static {v2, v4, v3, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$maddActiveLog(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;Z)V

    .line 2125
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v2

    if-eqz v2, :cond_136

    .line 2126
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 2127
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 2128
    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mgetServiceRestartMs(Lcom/android/server/bluetooth/BluetoothManagerService;)I

    move-result v3

    int-to-long v3, v3

    .line 2127
    invoke-virtual {v2, v11, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2131
    :cond_136
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$msendBluetoothServiceDownCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 2135
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v2

    filled-new-array {v7, v13}, [I

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v2

    if-eqz v2, :cond_15c

    .line 2136
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    const/16 v3, 0xd

    invoke-static {v2, v13, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mbluetoothStateChangeHandler(Lcom/android/server/bluetooth/BluetoothManagerService;II)V

    .line 2137
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    goto :goto_15e

    :cond_15c
    const/16 v3, 0xd

    .line 2139
    :goto_15e
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v2

    filled-new-array {v3}, [I

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v2

    if-eqz v2, :cond_176

    .line 2140
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    const/16 v4, 0xa

    invoke-static {v2, v3, v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mbluetoothStateChangeHandler(Lcom/android/server/bluetooth/BluetoothManagerService;II)V

    goto :goto_178

    :cond_176
    const/16 v4, 0xa

    .line 2143
    :goto_178
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2144
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    goto/16 :goto_b04

    :catchall_18c
    move-exception v0

    .line 2116
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2117
    throw v0

    .line 1993
    :pswitch_19b
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    .line 1994
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MESSAGE_BLUETOOTH_SERVICE_CONNECTED: service="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1996
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 1998
    :try_start_1c4
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmIsUserSwitch(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 2000
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    const/16 v4, 0x64

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2002
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/server/bluetooth/BluetoothServerProxy;->createAdapterBinder(Landroid/os/IBinder;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;Lcom/android/server/bluetooth/AdapterBinder;)V

    .line 2004
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    .line 2005
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mpropagateForegroundUserId(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    .line 2007
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$misNameAndAddressSet(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_212

    .line 2008
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    const/16 v2, 0xc8

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2009
    iget-boolean v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mGetNameAddressOnly:Z
    :try_end_1ff
    .catchall {:try_start_1c4 .. :try_end_1ff} :catchall_20f

    if-eqz v0, :cond_212

    .line 2044
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-void

    :catchall_20f
    move-exception v0

    goto/16 :goto_2b4

    .line 2016
    :cond_212
    :try_start_212
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmBluetoothCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/bluetooth/IBluetoothCallback;

    move-result-object v2

    iget-object v4, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v4

    .line 2017
    invoke-virtual {v4}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v4

    .line 2016
    invoke-virtual {v0, v2, v4}, Lcom/android/server/bluetooth/AdapterBinder;->registerCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V
    :try_end_22b
    .catch Landroid/os/RemoteException; {:try_start_212 .. :try_end_22b} :catch_22c
    .catchall {:try_start_212 .. :try_end_22b} :catchall_20f

    goto :goto_236

    :catch_22c
    move-exception v0

    .line 2019
    :try_start_22d
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Unable to register BluetoothCallback"

    invoke-static {v2, v4, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2022
    :goto_236
    invoke-static {}, Lcom/android/bluetooth/flags/Flags;->fastBindToApp()Z

    .line 2023
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$msendBluetoothServiceUpCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    :try_end_23e
    .catchall {:try_start_22d .. :try_end_23e} :catchall_20f

    .line 2028
    :try_start_23e
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v2

    iget-object v4, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v4

    .line 2029
    invoke-virtual {v4}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/android/server/bluetooth/AdapterBinder;->getSupportedProfiles(Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmSupportedProfileList(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/util/List;)V
    :try_end_255
    .catch Landroid/os/RemoteException; {:try_start_23e .. :try_end_255} :catch_256
    .catchall {:try_start_23e .. :try_end_255} :catchall_20f

    goto :goto_260

    :catch_256
    move-exception v0

    .line 2031
    :try_start_257
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Unable to get the supported profiles list"

    invoke-static {v2, v4, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_260
    .catchall {:try_start_257 .. :try_end_260} :catchall_20f

    .line 2036
    :goto_260
    :try_start_260
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v2

    iget-object v4, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lcom/android/server/bluetooth/AdapterBinder;->enable(ZLandroid/content/AttributionSource;)V
    :try_end_279
    .catch Landroid/os/RemoteException; {:try_start_260 .. :try_end_279} :catch_27a
    .catchall {:try_start_260 .. :try_end_279} :catchall_20f

    goto :goto_282

    :catch_27a
    move-exception v0

    .line 2038
    :try_start_27b
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v6, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2040
    :goto_282
    invoke-static {}, Lcom/android/bluetooth/flags/Flags;->fastBindToApp()Z
    :try_end_285
    .catchall {:try_start_27b .. :try_end_285} :catchall_20f

    .line 2044
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2047
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_b04

    .line 2048
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    filled-new-array {v13}, [I

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mwaitForState(Lcom/android/server/bluetooth/BluetoothManagerService;[I)Z

    .line 2049
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleDisable(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 2050
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    new-array v1, v3, [I

    fill-array-data v1, :array_b1e

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mwaitForState(Lcom/android/server/bluetooth/BluetoothManagerService;[I)Z

    goto/16 :goto_b04

    .line 2044
    :goto_2b4
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2045
    throw v0

    .line 2234
    :cond_2c2
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MESSAGE_USER_UNLOCKED"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2235
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2237
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-eqz v0, :cond_308

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$misBinding(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_308

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    if-nez v0, :cond_308

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmIsUserSwitch(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_308

    .line 2241
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Enabled but not bound; retrying after unlock"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2242
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    goto/16 :goto_b04

    .line 2244
    :cond_308
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmIsUserSwitch(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    goto/16 :goto_b04

    .line 2180
    :cond_30f
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/UserHandle;

    .line 2181
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MESSAGE_USER_SWITCHED: userTo="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2182
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2183
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/bluetooth/flags/FeatureFlags;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/bluetooth/flags/FeatureFlags;->airplaneRessourcesInApp()Z

    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmUseNewAirplaneMode(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v3

    if-nez v3, :cond_34e

    .line 2184
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmBluetoothNotificationManager(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothNotificationManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->createNotificationChannels()V

    .line 2187
    :cond_34e
    invoke-static {}, Lcom/android/server/bluetooth/AutoOnFeature;->pause()V

    .line 2189
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v0, v8}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmCurrentUserContext(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/content/Context;)V

    .line 2191
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmIsUserSwitch(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 2193
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v3

    if-eqz v3, :cond_380

    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v3

    filled-new-array {v13}, [I

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v3

    if-eqz v3, :cond_380

    .line 2194
    invoke-direct {v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->restartForNewUser(Landroid/os/UserHandle;)V

    goto/16 :goto_451

    .line 2195
    :cond_380
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$misBinding(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v3

    if-nez v3, :cond_398

    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v3

    if-eqz v3, :cond_391

    goto :goto_398

    .line 2226
    :cond_391
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mautoOnSetupTimer(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    goto/16 :goto_451

    .line 2196
    :cond_398
    :goto_398
    invoke-static/range {p1 .. p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    .line 2198
    iget v4, v2, Landroid/os/Message;->arg2:I

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetMAX_USER_SWITCHED_RETRY()I

    move-result v6

    if-lt v4, v6, :cond_3fb

    .line 2200
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Retry MESSAGE_USER_SWITCHED reach to max "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v2, Landroid/os/Message;->arg2:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " current state = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 2202
    invoke-virtual {v7}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result v7

    invoke-static {v7}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2200
    invoke-static {v4, v6}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2204
    iget-object v4, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result v4

    const/16 v6, 0xf

    if-ne v4, v6, :cond_3f9

    .line 2206
    :try_start_3da
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V
    :try_end_3ed
    .catch Landroid/os/RemoteException; {:try_start_3da .. :try_end_3ed} :catch_3ef

    goto/16 :goto_b04

    :catch_3ef
    move-exception v0

    .line 2208
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_b04

    .line 2212
    :cond_3f9
    iput v8, v2, Landroid/os/Message;->arg2:I

    .line 2215
    :cond_3fb
    iget v2, v3, Landroid/os/Message;->arg1:I

    add-int/2addr v2, v15

    iput v2, v3, Landroid/os/Message;->arg1:I

    .line 2217
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetUSER_SWITCHED_TIME_MS()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2218
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MESSAGE_USER_SWITCHED:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " userTo="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " number of retry attempt="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v3, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " isBinding="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 2223
    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$misBinding(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " mAdapter="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2218
    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2229
    :goto_451
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mautoOnHiddenListener(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    goto/16 :goto_b04

    .line 1707
    :cond_458
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v7, "MESSAGE_SAVE_NAME_AND_ADDRESS"

    invoke-static {v0, v7}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1709
    :try_start_461
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 1710
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_49d

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0
    :try_end_47c
    .catchall {:try_start_461 .. :try_end_47c} :catchall_492

    if-eqz v0, :cond_49d

    .line 1714
    :try_start_47e
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v7, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v7}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v7

    invoke-virtual {v0, v8, v7}, Lcom/android/server/bluetooth/AdapterBinder;->enable(ZLandroid/content/AttributionSource;)V
    :try_end_491
    .catch Landroid/os/RemoteException; {:try_start_47e .. :try_end_491} :catch_495
    .catchall {:try_start_47e .. :try_end_491} :catchall_492

    goto :goto_49d

    :catchall_492
    move-exception v0

    goto/16 :goto_5ea

    :catch_495
    move-exception v0

    .line 1716
    :try_start_496
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_49d
    .catchall {:try_start_496 .. :try_end_49d} :catchall_492

    .line 1720
    :cond_49d
    :goto_49d
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1722
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    if-eqz v0, :cond_4bd

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    const/16 v6, 0xf

    filled-new-array {v6}, [I

    move-result-object v6

    invoke-static {v0, v6}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mwaitForState(Lcom/android/server/bluetooth/BluetoothManagerService;[I)Z

    .line 1724
    :cond_4bd
    :try_start_4bd
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 1725
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0
    :try_end_4d0
    .catchall {:try_start_4bd .. :try_end_4d0} :catchall_4fb

    if-eqz v0, :cond_593

    .line 1729
    :try_start_4d2
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v6, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v6}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/android/server/bluetooth/AdapterBinder;->getName(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v6
    :try_end_4e6
    .catch Landroid/os/RemoteException; {:try_start_4d2 .. :try_end_4e6} :catch_500
    .catchall {:try_start_4d2 .. :try_end_4e6} :catchall_4fb

    .line 1730
    :try_start_4e6
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v7, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v7}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/android/server/bluetooth/AdapterBinder;->getAddress(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v12
    :try_end_4fa
    .catch Landroid/os/RemoteException; {:try_start_4e6 .. :try_end_4fa} :catch_4fe
    .catchall {:try_start_4e6 .. :try_end_4fa} :catchall_4fb

    goto :goto_509

    :catchall_4fb
    move-exception v0

    goto/16 :goto_5dc

    :catch_4fe
    move-exception v0

    goto :goto_502

    :catch_500
    move-exception v0

    move-object v6, v12

    .line 1732
    :goto_502
    :try_start_502
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v10, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_509
    if-eqz v6, :cond_517

    if-eqz v12, :cond_517

    .line 1736
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v6, v12}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mstoreNameAndAddress(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;Ljava/lang/String;)V

    .line 1737
    iget-boolean v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mGetNameAddressOnly:Z

    if-eqz v0, :cond_56d

    goto :goto_56e

    .line 1741
    :cond_517
    iget v0, v2, Landroid/os/Message;->arg1:I

    const/4 v6, 0x3

    if-ge v0, v6, :cond_55f

    .line 1742
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    .line 1743
    invoke-virtual {v0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1744
    iget v2, v2, Landroid/os/Message;->arg1:I

    add-int/2addr v2, v15

    iput v2, v0, Landroid/os/Message;->arg1:I

    .line 1746
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Retrying name/address remote retrieval and save.....Retry count ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    const-wide/16 v3, 0x1f4

    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_550
    .catchall {:try_start_502 .. :try_end_550} :catchall_4fb

    .line 1775
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    goto/16 :goto_b04

    .line 1752
    :cond_55f
    :try_start_55f
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Maximum name/address remoteretrieval retry exceeded"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1754
    iget-boolean v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mGetNameAddressOnly:Z

    if-eqz v0, :cond_56d

    goto :goto_56e

    :cond_56d
    move v15, v8

    .line 1759
    :goto_56e
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0
    :try_end_574
    .catchall {:try_start_55f .. :try_end_574} :catchall_4fb

    if-nez v0, :cond_5a9

    .line 1762
    :try_start_576
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V
    :try_end_589
    .catch Landroid/os/RemoteException; {:try_start_576 .. :try_end_589} :catch_58a
    .catchall {:try_start_576 .. :try_end_589} :catchall_4fb

    goto :goto_5a9

    :catch_58a
    move-exception v0

    .line 1764
    :try_start_58b
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5a9

    .line 1771
    :cond_593
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    const/16 v2, 0xc8

    invoke-virtual {v0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1772
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_5a8
    .catchall {:try_start_58b .. :try_end_5a8} :catchall_4fb

    move v15, v8

    .line 1775
    :cond_5a9
    :goto_5a9
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1777
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_5d1

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    if-eqz v0, :cond_5d1

    .line 1778
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    const/16 v2, 0xa

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mwaitForState(Lcom/android/server/bluetooth/BluetoothManagerService;[I)Z

    :cond_5d1
    if-eqz v15, :cond_5d8

    .line 1781
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->unbindAndFinish()V

    .line 1783
    :cond_5d8
    iput-boolean v8, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mGetNameAddressOnly:Z

    goto/16 :goto_b04

    .line 1775
    :goto_5dc
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1776
    throw v0

    .line 1720
    :goto_5ea
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1721
    throw v0

    .line 1674
    :cond_5f8
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MESSAGE_GET_NAME_AND_ADDRESS"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1675
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 1677
    :try_start_60e
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    if-nez v0, :cond_662

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$misBinding(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_662

    .line 1678
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Binding to service to get name and address"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1679
    iput-boolean v15, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mGetNameAddressOnly:Z

    .line 1680
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTIMEOUT_BIND_MS()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x64

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1681
    new-instance v0, Landroid/content/Intent;

    const-class v2, Landroid/bluetooth/IBluetooth;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1682
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmConnection(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    move-result-object v3

    sget-object v4, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/16 v5, 0x41

    invoke-virtual {v2, v0, v3, v5, v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->doBind(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_693

    .line 1687
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_693

    :catchall_660
    move-exception v0

    goto :goto_6a2

    .line 1689
    :cond_662
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    if-eqz v0, :cond_693

    .line 1690
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1691
    iput v8, v0, Landroid/os/Message;->arg1:I

    .line 1692
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v2

    if-eqz v2, :cond_688

    .line 1693
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_693

    .line 1697
    :cond_688
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    const-wide/16 v3, 0x1f4

    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_693
    .catchall {:try_start_60e .. :try_end_693} :catchall_660

    .line 1701
    :cond_693
    :goto_693
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    goto/16 :goto_b04

    :goto_6a2
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1702
    throw v0

    .line 1968
    :cond_6b0
    iget v0, v2, Landroid/os/Message;->arg1:I

    const/16 v3, 0x9

    if-nez v0, :cond_6e0

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-eqz v0, :cond_6e0

    .line 1969
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MESSAGE_RESTORE_USER_SETTING: set Bluetooth state to disabled"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1970
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mpersistBluetoothSetting(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    .line 1971
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 1972
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v1

    .line 1974
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1972
    invoke-static {v0, v3, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$msendDisableMsg(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;)V

    goto/16 :goto_b04

    .line 1975
    :cond_6e0
    iget v0, v2, Landroid/os/Message;->arg1:I

    if-ne v0, v15, :cond_70e

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-nez v0, :cond_70e

    .line 1976
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MESSAGE_RESTORE_USER_SETTING: set Bluetooth state to enabled"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1977
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmQuietEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 1978
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 1979
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v1

    .line 1982
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1979
    invoke-static {v0, v8, v3, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$msendEnableMsg(Lcom/android/server/bluetooth/BluetoothManagerService;ZILjava/lang/String;)V

    goto/16 :goto_b04

    .line 1984
    :cond_70e
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MESSAGE_RESTORE_USER_SETTING: Unhandled."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " mEnable="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " msg.arg1="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v2, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b04

    .line 2172
    :cond_73d
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MESSAGE_TIMEOUT_BIND"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2176
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-virtual {v0, v11}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_b04

    .line 2061
    :cond_751
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 2062
    iget v2, v2, Landroid/os/Message;->arg2:I

    .line 2063
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MESSAGE_BLUETOOTH_STATE_CHANGE:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " prevState="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2066
    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " newState="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2067
    invoke-static {v2}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2063
    invoke-static {v3, v5}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2068
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    .line 2069
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3, v0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mbluetoothStateChangeHandler(Lcom/android/server/bluetooth/BluetoothManagerService;II)V

    const/16 v3, 0xe

    if-ne v0, v3, :cond_7ad

    const/16 v3, 0xa

    if-ne v2, v3, :cond_7ad

    .line 2072
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v3

    if-eqz v3, :cond_7ad

    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v3

    if-eqz v3, :cond_7ad

    .line 2076
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mrecoverBluetoothServiceFromError(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    :cond_7ad
    if-ne v0, v7, :cond_7c8

    const/16 v3, 0xf

    if-ne v2, v3, :cond_7c8

    .line 2078
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v3

    if-eqz v3, :cond_7c8

    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v3

    if-eqz v3, :cond_7c8

    .line 2082
    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v3, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mrecoverBluetoothServiceFromError(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    :cond_7c8
    const/16 v3, 0x10

    if-ne v0, v3, :cond_7fa

    const/16 v3, 0xa

    if-ne v2, v3, :cond_7fa

    .line 2088
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-eqz v0, :cond_7fa

    .line 2089
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v4, "Entering STATE_OFF but mEnabled is true; restarting."

    invoke-static {v0, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2090
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-static {v0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mwaitForState(Lcom/android/server/bluetooth/BluetoothManagerService;[I)Z

    .line 2091
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    iget-object v3, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 2092
    invoke-static {v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mgetServiceRestartMs(Lcom/android/server/bluetooth/BluetoothManagerService;)I

    move-result v3

    int-to-long v3, v3

    .line 2091
    invoke-virtual {v0, v11, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_7fa
    if-eq v2, v13, :cond_800

    const/16 v3, 0xf

    if-ne v2, v3, :cond_b04

    .line 2097
    :cond_800
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;)I

    move-result v0

    if-eqz v0, :cond_b04

    .line 2098
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "bluetooth is recovered from error"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2099
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    goto/16 :goto_b04

    .line 1923
    :cond_818
    iget v0, v2, Landroid/os/Message;->arg1:I

    if-ne v0, v15, :cond_81e

    move v0, v15

    goto :goto_81f

    :cond_81e
    move v0, v8

    .line 1924
    :goto_81f
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MESSAGE_HANDLE_DISABLE_DELAYED: disabling:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_891

    .line 1927
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v0

    filled-new-array {v13}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_86b

    .line 1928
    iget v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForDisableRetry:I

    const/16 v2, 0xa

    if-ge v0, v2, :cond_862

    add-int/2addr v0, v15

    .line 1929
    iput v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForDisableRetry:I

    .line 1930
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v14, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_b04

    .line 1934
    :cond_862
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Wait for STATE_ON timeout"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1939
    :cond_86b
    iput v8, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForDisableRetry:I

    .line 1940
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 1941
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleDisable(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 1943
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    .line 1944
    invoke-virtual {v0, v14, v15, v8}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 1945
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v1

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_b04

    .line 1948
    :cond_891
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v0

    filled-new-array {v13}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_8cd

    .line 1949
    iget v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForDisableRetry:I

    const/16 v2, 0xa

    if-ge v0, v2, :cond_8c4

    add-int/2addr v0, v15

    .line 1950
    iput v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForDisableRetry:I

    .line 1951
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    .line 1952
    invoke-virtual {v0, v14, v15, v8}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 1954
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v1

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_b04

    .line 1958
    :cond_8c4
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Wait for exiting STATE_ON timeout"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1963
    :cond_8cd
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Handle disable is finished"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b04

    .line 1904
    :cond_8d8
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v0

    const/16 v2, 0xa

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_90b

    .line 1905
    iget v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForEnableRetry:I

    if-ge v0, v2, :cond_902

    add-int/2addr v0, v15

    .line 1906
    iput v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForEnableRetry:I

    .line 1907
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v1

    int-to-long v1, v1

    const/4 v3, 0x3

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_b04

    .line 1911
    :cond_902
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Wait for STATE_OFF timeout"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1916
    :cond_90b
    iput v8, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForEnableRetry:I

    .line 1917
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 1918
    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mgetServiceRestartMs(Lcom/android/server/bluetooth/BluetoothManagerService;)I

    move-result v1

    int-to-long v1, v1

    .line 1917
    invoke-virtual {v0, v11, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1919
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Handle enable is finished"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b04

    .line 1881
    :cond_928
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MESSAGE_DISABLE: mAdapter="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1882
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    invoke-virtual {v2, v14}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-nez v2, :cond_99f

    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 1883
    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$misBinding(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v2

    if-nez v2, :cond_99f

    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    const/4 v3, 0x3

    .line 1884
    invoke-virtual {v2, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_968

    goto :goto_99f

    .line 1890
    :cond_968
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-virtual {v0, v11}, Landroid/os/Handler;->removeMessages(I)V

    .line 1892
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v0

    if-eqz v0, :cond_993

    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    if-eqz v0, :cond_993

    .line 1893
    iput v8, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForDisableRetry:I

    .line 1894
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v14, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_b04

    .line 1897
    :cond_993
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v8}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 1898
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleDisable(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    goto/16 :goto_b04

    .line 1886
    :cond_99f
    :goto_99f
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v1

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_b04

    .line 1788
    :cond_9af
    iget v3, v2, Landroid/os/Message;->arg1:I

    .line 1789
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 1790
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmShutdownInProgress(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v2

    if-eqz v2, :cond_9c6

    .line 1791
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Skip Bluetooth Enable in device shutdown process"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b04

    .line 1795
    :cond_9c6
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MESSAGE_ENABLE("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "): mAdapter="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v5}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1797
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    invoke-virtual {v2, v14}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-nez v2, :cond_aec

    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    const/4 v4, 0x3

    .line 1798
    invoke-virtual {v2, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_a07

    goto/16 :goto_aec

    .line 1806
    :cond_a07
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/os/Handler;->removeMessages(I)V

    .line 1807
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    if-nez v0, :cond_a1c

    .line 1810
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mpersistBluetoothSetting(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    .line 1815
    :cond_a1c
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 1817
    :try_start_a29
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v2

    if-eqz v2, :cond_a8d

    .line 1819
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result v2
    :try_end_a3b
    .catch Landroid/os/RemoteException; {:try_start_a29 .. :try_end_a3b} :catch_a8a
    .catchall {:try_start_a29 .. :try_end_a3b} :catchall_a4b

    packed-switch v2, :pswitch_data_b10

    :pswitch_a3e
    goto :goto_a8e

    :pswitch_a3f
    if-ne v0, v15, :cond_a50

    .line 1823
    :try_start_a41
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v4, "Already at BLE_ON State"

    invoke-static {v0, v4}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a7b

    :catchall_a4b
    move-exception v0

    goto/16 :goto_ade

    :catch_a4e
    move-exception v0

    goto :goto_a9c

    .line 1825
    :cond_a50
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v4, "BT Enable in BLE_ON State, going to ON"

    invoke-static {v0, v4}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1826
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    iget-object v4, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/server/bluetooth/AdapterBinder;->startBrEdr(Landroid/content/AttributionSource;)V

    .line 1827
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mpersistBluetoothSetting(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    goto :goto_a7b

    .line 1833
    :pswitch_a72
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v4, "MESSAGE_ENABLE: already enabled"

    invoke-static {v0, v4}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a7b
    .catch Landroid/os/RemoteException; {:try_start_a41 .. :try_end_a7b} :catch_a4e
    .catchall {:try_start_a41 .. :try_end_a7b} :catchall_a4b

    .line 1844
    :goto_a7b
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto/16 :goto_b04

    :catch_a8a
    move-exception v0

    move v2, v8

    goto :goto_a9c

    :cond_a8d
    move v2, v8

    :goto_a8e
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_aa4

    .line 1842
    :goto_a9c
    :try_start_a9c
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v10, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_aa3
    .catchall {:try_start_a9c .. :try_end_aa3} :catchall_a4b

    goto :goto_a8e

    .line 1847
    :goto_aa4
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    if-ne v3, v15, :cond_aa9

    goto :goto_aaa

    :cond_aa9
    move v15, v8

    :goto_aaa
    invoke-static {v0, v15}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 1848
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object v0

    if-nez v0, :cond_abf

    .line 1849
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mhandleEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    goto :goto_b04

    :cond_abf
    const/16 v3, 0xe

    if-eq v2, v3, :cond_b04

    if-eq v2, v7, :cond_b04

    if-eq v2, v13, :cond_b04

    const/16 v3, 0xd

    if-ne v2, v3, :cond_acc

    goto :goto_b04

    .line 1874
    :cond_acc
    iput v8, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->mWaitForEnableRetry:I

    .line 1875
    iget-object v0, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v1

    int-to-long v1, v1

    const/4 v3, 0x3

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_b04

    .line 1844
    :goto_ade
    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1845
    throw v0

    .line 1800
    :cond_aec
    :goto_aec
    iget-object v2, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v2

    iget-object v1, v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object v1

    .line 1801
    invoke-virtual {v1, v15, v3, v0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I

    move-result v1

    int-to-long v3, v1

    .line 1800
    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_b04
    :goto_b04
    return-void

    nop

    :pswitch_data_b06
    .packed-switch 0x28
        :pswitch_19b
        :pswitch_b9
        :pswitch_42
    .end packed-switch

    :pswitch_data_b10
    .packed-switch 0xb
        :pswitch_a72
        :pswitch_a72
        :pswitch_a3e
        :pswitch_a72
        :pswitch_a3f
    .end packed-switch

    :array_b1e
    .array-data 4
        0xa
        0xb
        0xd
        0xe
        0xf
        0x10
    .end array-data
.end method
