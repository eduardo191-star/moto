.class Lcom/android/server/bluetooth/BluetoothManagerService$4;
.super Landroid/database/ContentObserver;
.source "BluetoothManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/BluetoothManagerService;->registerForBleScanModeChange()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Handler;)V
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

    .line 1086
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 1089
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleScanAlwaysAvailable()Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 1094
    :cond_9
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mdisableBleScanMode(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 1095
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mclearBleApps(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 1096
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 1098
    :try_start_20
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    if-eqz p1, :cond_4f

    .line 1099
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v0

    .line 1102
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1099
    invoke-static {p1, v2, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$maddActiveLog(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;Z)V

    .line 1104
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_4a} :catch_4d
    .catchall {:try_start_20 .. :try_end_4a} :catchall_4b

    goto :goto_4f

    :catchall_4b
    move-exception p1

    goto :goto_68

    :catch_4d
    move-exception p1

    goto :goto_5d

    .line 1109
    :cond_4f
    :goto_4f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_67

    .line 1107
    :goto_5d
    :try_start_5d
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "error when disabling bluetooth"

    invoke-static {v0, v1, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_66
    .catchall {:try_start_5d .. :try_end_66} :catchall_4b

    goto :goto_4f

    :goto_67
    return-void

    .line 1109
    :goto_68
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$4;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1110
    throw p1
.end method
