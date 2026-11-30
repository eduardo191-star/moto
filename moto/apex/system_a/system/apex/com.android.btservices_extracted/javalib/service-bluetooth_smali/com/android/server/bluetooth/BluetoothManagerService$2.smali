.class Lcom/android/server/bluetooth/BluetoothManagerService$2;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 682
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 685
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 686
    const-string v0, "android.bluetooth.adapter.action.LOCAL_NAME_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_34

    .line 687
    const-string p1, "android.bluetooth.adapter.extra.LOCAL_NAME"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_191

    .line 689
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bluetooth Adapter name changed to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0, p1, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mstoreNameAndAddress(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_191

    .line 692
    :cond_34
    const-string v0, "android.bluetooth.adapter.action.BLUETOOTH_ADDRESS_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 693
    const-string p1, "android.bluetooth.adapter.extra.BLUETOOTH_ADDRESS"

    .line 694
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_69

    .line 696
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetVDBG()Z

    move-result p2

    if-eqz p2, :cond_62

    .line 697
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bluetooth Adapter address changed to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    :cond_62
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mstoreNameAndAddress(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_191

    .line 701
    :cond_69
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "No Bluetooth Adapter address parameter found"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_191

    .line 703
    :cond_74
    const-string v0, "android.os.action.SETTING_RESTORED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_df

    .line 704
    const-string p1, "setting_name"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 705
    const-string v0, "bluetooth_on"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_191

    .line 707
    const-string p1, "previous_value"

    .line 708
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 709
    const-string v0, "new_value"

    .line 710
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 712
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_SETTING_RESTORED with BLUETOOTH_ON"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " prevValue="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " newValue="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_191

    if-eqz p1, :cond_191

    .line 720
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_191

    .line 721
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    move-result-object p0

    .line 723
    const-string p1, "0"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v1

    const/16 p2, 0x1f4

    .line 721
    invoke-virtual {p0, p2, p1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    .line 727
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_191

    .line 730
    :cond_df
    const-string p2, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_191

    .line 731
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Device is shutting down."

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 732
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmShutdownInProgress(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 733
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 735
    :try_start_102
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 736
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fputmEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 737
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    if-eqz p1, :cond_13e

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object p1

    const/16 p2, 0xf

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p1

    if-eqz p1, :cond_13e

    .line 738
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V

    goto :goto_16b

    :catchall_13a
    move-exception p1

    goto :goto_183

    :catch_13c
    move-exception p1

    goto :goto_179

    .line 739
    :cond_13e
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    if-eqz p1, :cond_16b

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;

    move-result-object p1

    const/16 p2, 0xc

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p1

    if-eqz p1, :cond_16b

    .line 740
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/bluetooth/AdapterBinder;->disable(Landroid/content/AttributionSource;)V
    :try_end_16b
    .catch Landroid/os/RemoteException; {:try_start_102 .. :try_end_16b} :catch_13c
    .catchall {:try_start_102 .. :try_end_16b} :catchall_13a

    .line 745
    :cond_16b
    :goto_16b
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_191

    .line 743
    :goto_179
    :try_start_179
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Unable to shutdown Bluetooth"

    invoke-static {p2, v0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_182
    .catchall {:try_start_179 .. :try_end_182} :catchall_13a

    goto :goto_16b

    .line 745
    :goto_183
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$2;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 746
    throw p1

    :cond_191
    :goto_191
    return-void
.end method
