.class Landroid/bluetooth/BluetoothAdapter$7;
.super Landroid/bluetooth/IBluetoothManagerCallback$Stub;
.source "BluetoothAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/bluetooth/BluetoothAdapter;


# direct methods
.method public static synthetic blacklist $r8$lambda$86slBtl88dfL3__qUyTTNzq0FSM(Landroid/bluetooth/BluetoothAdapter$7;Landroid/bluetooth/BluetoothDevice;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothAdapter$7;->lambda$onBluetoothServiceUp$0(Landroid/bluetooth/BluetoothDevice;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$CrVbUZ2YNChKS1fO9mzkf8Ktqbc(Landroid/bluetooth/BluetoothAdapter$7;Landroid/bluetooth/BluetoothProfile;Landroid/bluetooth/BluetoothAdapter$ProfileConnection;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothAdapter$7;->lambda$onBluetoothOn$1(Landroid/bluetooth/BluetoothProfile;Landroid/bluetooth/BluetoothAdapter$ProfileConnection;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$TRnHkAWcC6Q1YHqdj7hJd2Sz3MI(Landroid/bluetooth/BluetoothAdapter$7;)V
    .registers 1

    invoke-direct {p0}, Landroid/bluetooth/BluetoothAdapter$7;->lambda$onBluetoothOff$4()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$k20AjwuRjyfSYFI0Dp6BD-VGJbI(Landroid/bluetooth/BluetoothAdapter$7;)V
    .registers 1

    invoke-direct {p0}, Landroid/bluetooth/BluetoothAdapter$7;->lambda$onBluetoothOn$2()V

    return-void
.end method

.method constructor blacklist <init>(Landroid/bluetooth/BluetoothAdapter;)V
    .registers 2
    .param p1, "this$0"    # Landroid/bluetooth/BluetoothAdapter;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3839
    iput-object p1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-direct {p0}, Landroid/bluetooth/IBluetoothManagerCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onBluetoothOff$3(Landroid/bluetooth/BluetoothProfile;Landroid/bluetooth/BluetoothAdapter$ProfileConnection;)V
    .registers 3
    .param p0, "proxy"    # Landroid/bluetooth/BluetoothProfile;
    .param p1, "connection"    # Landroid/bluetooth/BluetoothAdapter$ProfileConnection;

    .line 3951
    iget-boolean v0, p1, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mConnected:Z

    if-eqz v0, :cond_7

    .line 3952
    invoke-virtual {p1, p0}, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->disconnect(Landroid/bluetooth/BluetoothProfile;)V

    .line 3954
    :cond_7
    return-void
.end method

.method private synthetic blacklist lambda$onBluetoothOff$4()V
    .registers 3

    .line 3949
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmProfileConnections(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 3955
    return-void
.end method

.method private synthetic blacklist lambda$onBluetoothOn$1(Landroid/bluetooth/BluetoothProfile;Landroid/bluetooth/BluetoothAdapter$ProfileConnection;)V
    .registers 6
    .param p1, "proxy"    # Landroid/bluetooth/BluetoothProfile;
    .param p2, "connection"    # Landroid/bluetooth/BluetoothAdapter$ProfileConnection;

    .line 3930
    iget-boolean v0, p2, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mConnected:Z

    if-eqz v0, :cond_5

    return-void

    .line 3932
    :cond_5
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    iget v1, p2, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mProfile:I

    invoke-static {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$mgetProfile(Landroid/bluetooth/BluetoothAdapter;I)Landroid/os/IBinder;

    move-result-object v0

    .line 3933
    .local v0, "binder":Landroid/os/IBinder;
    if-eqz v0, :cond_13

    .line 3934
    invoke-virtual {p2, p1, v0}, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->connect(Landroid/bluetooth/BluetoothProfile;Landroid/os/IBinder;)V

    goto :goto_31

    .line 3936
    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBluetoothOn: Binder null for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mProfile:I

    .line 3939
    invoke-static {v2}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3936
    const-string v2, "BluetoothAdapter"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3942
    :goto_31
    return-void
.end method

.method private synthetic blacklist lambda$onBluetoothOn$2()V
    .registers 3

    .line 3928
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmProfileConnections(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda1;-><init>(Landroid/bluetooth/BluetoothAdapter$7;)V

    invoke-interface {v0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 3943
    return-void
.end method

.method private synthetic blacklist lambda$onBluetoothServiceUp$0(Landroid/bluetooth/BluetoothDevice;Ljava/util/List;)V
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "pair"    # Ljava/util/List;

    .line 3855
    :try_start_0
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmService(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/IBluetooth;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothMetadataListener(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/IBluetoothMetadataListener;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v2}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmAttributionSource(Landroid/bluetooth/BluetoothAdapter;)Landroid/content/AttributionSource;

    move-result-object v2

    invoke-interface {v0, v1, p1, v2}, Landroid/bluetooth/IBluetooth;->registerMetadataListener(Landroid/bluetooth/IBluetoothMetadataListener;Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)Z
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_15} :catch_16

    .line 3867
    goto :goto_45

    .line 3859
    :catch_16
    move-exception v0

    .line 3860
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "Failed to register metadata listener"

    const-string v2, "BluetoothAdapter"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3861
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 3863
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    .line 3865
    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3861
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3868
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_45
    return-void
.end method


# virtual methods
.method public blacklist onBluetoothOff()V
    .registers 3

    .line 3947
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmMainHandler(Landroid/bluetooth/BluetoothAdapter;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda3;-><init>(Landroid/bluetooth/BluetoothAdapter$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3956
    return-void
.end method

.method public blacklist onBluetoothOn()V
    .registers 3

    .line 3925
    const-string v0, "BluetoothAdapter"

    const-string v1, "onBluetoothOn for proxy callback"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3926
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmMainHandler(Landroid/bluetooth/BluetoothAdapter;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda0;-><init>(Landroid/bluetooth/BluetoothAdapter$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3944
    return-void
.end method

.method public blacklist onBluetoothServiceDown()V
    .registers 3

    .line 3907
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 3909
    :try_start_d
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fputmService(Landroid/bluetooth/BluetoothAdapter;Landroid/bluetooth/IBluetooth;)V

    .line 3910
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmLeScanClients(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 3911
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_23
    .catchall {:try_start_d .. :try_end_23} :catchall_58

    .line 3912
    :try_start_23
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothLeAdvertiser(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object v1

    if-eqz v1, :cond_34

    .line 3913
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothLeAdvertiser(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->cleanup()V

    .line 3915
    :cond_34
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothLeScanner(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v1

    if-eqz v1, :cond_45

    .line 3916
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothLeScanner(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/le/BluetoothLeScanner;->cleanup()V

    .line 3918
    :cond_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_23 .. :try_end_46} :catchall_55

    .line 3920
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 3921
    nop

    .line 3922
    return-void

    .line 3918
    :catchall_55
    move-exception v1

    :try_start_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_55

    .end local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    :try_start_57
    throw v1
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_58

    .line 3920
    .restart local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    :catchall_58
    move-exception v0

    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 3921
    throw v0
.end method

.method public blacklist onBluetoothServiceUp(Landroid/bluetooth/IBluetooth;)V
    .registers 6
    .param p1, "bluetoothService"    # Landroid/bluetooth/IBluetooth;

    .line 3841
    const-string v0, "bluetoothService cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3842
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 3844
    :try_start_12
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fputmService(Landroid/bluetooth/BluetoothAdapter;Landroid/bluetooth/IBluetooth;)V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_d8

    .line 3847
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 3848
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 3849
    nop

    .line 3851
    :try_start_32
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmMetadataListeners(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0
    :try_end_39
    .catchall {:try_start_32 .. :try_end_39} :catchall_c9

    .line 3852
    :try_start_39
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmMetadataListeners(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Landroid/bluetooth/BluetoothAdapter$7$$ExternalSyntheticLambda4;-><init>(Landroid/bluetooth/BluetoothAdapter$7;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 3869
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_39 .. :try_end_48} :catchall_c6

    .line 3870
    :try_start_48
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmAudioProfilesChangedCallbackExecutorMap(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0
    :try_end_4f
    .catchall {:try_start_48 .. :try_end_4f} :catchall_c9

    .line 3871
    :try_start_4f
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmAudioProfilesChangedCallbackExecutorMap(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_c3

    if-nez v1, :cond_79

    .line 3873
    :try_start_5b
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmService(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/IBluetooth;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v2}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmPreferredAudioProfilesChangedCallback(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/IBluetoothPreferredAudioProfilesCallback;

    move-result-object v2

    iget-object v3, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v3}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmAttributionSource(Landroid/bluetooth/BluetoothAdapter;)Landroid/content/AttributionSource;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/bluetooth/IBluetooth;->registerPreferredAudioProfilesChangedCallback(Landroid/bluetooth/IBluetoothPreferredAudioProfilesCallback;Landroid/content/AttributionSource;)I
    :try_end_70
    .catch Landroid/os/RemoteException; {:try_start_5b .. :try_end_70} :catch_71
    .catchall {:try_start_5b .. :try_end_70} :catchall_c3

    .line 3882
    goto :goto_79

    .line 3876
    :catch_71
    move-exception v1

    .line 3877
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_72
    const-string v2, "BluetoothAdapter"

    const-string v3, "onBluetoothServiceUp: Failed to register bluetoothconnection callback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3884
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_79
    :goto_79
    monitor-exit v0
    :try_end_7a
    .catchall {:try_start_72 .. :try_end_7a} :catchall_c3

    .line 3885
    :try_start_7a
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothQualityReportReadyCallbackExecutorMap(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0
    :try_end_81
    .catchall {:try_start_7a .. :try_end_81} :catchall_c9

    .line 3886
    :try_start_81
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothQualityReportReadyCallbackExecutorMap(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1
    :try_end_8b
    .catchall {:try_start_81 .. :try_end_8b} :catchall_c0

    if-nez v1, :cond_ab

    .line 3888
    :try_start_8d
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmService(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/IBluetooth;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v2}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothQualityReportReadyCallback(Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/IBluetoothQualityReportReadyCallback;

    move-result-object v2

    iget-object v3, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v3}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmAttributionSource(Landroid/bluetooth/BluetoothAdapter;)Landroid/content/AttributionSource;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/bluetooth/IBluetooth;->registerBluetoothQualityReportReadyCallback(Landroid/bluetooth/IBluetoothQualityReportReadyCallback;Landroid/content/AttributionSource;)I
    :try_end_a2
    .catch Landroid/os/RemoteException; {:try_start_8d .. :try_end_a2} :catch_a3
    .catchall {:try_start_8d .. :try_end_a2} :catchall_c0

    .line 3897
    goto :goto_ab

    .line 3891
    :catch_a3
    move-exception v1

    .line 3892
    .restart local v1    # "e":Landroid/os/RemoteException;
    :try_start_a4
    const-string v2, "BluetoothAdapter"

    const-string v3, "onBluetoothServiceUp: Failed to register bluetoothquality report callback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3899
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_ab
    :goto_ab
    monitor-exit v0
    :try_end_ac
    .catchall {:try_start_a4 .. :try_end_ac} :catchall_c0

    .line 3901
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 3902
    nop

    .line 3903
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$mregisterBluetoothConnectionCallbackIfNeeded(Landroid/bluetooth/BluetoothAdapter;)V

    .line 3904
    return-void

    .line 3899
    :catchall_c0
    move-exception v1

    :try_start_c1
    monitor-exit v0
    :try_end_c2
    .catchall {:try_start_c1 .. :try_end_c2} :catchall_c0

    .end local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    .end local p1    # "bluetoothService":Landroid/bluetooth/IBluetooth;
    :try_start_c2
    throw v1
    :try_end_c3
    .catchall {:try_start_c2 .. :try_end_c3} :catchall_c9

    .line 3884
    .restart local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    .restart local p1    # "bluetoothService":Landroid/bluetooth/IBluetooth;
    :catchall_c3
    move-exception v1

    :try_start_c4
    monitor-exit v0
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c3

    .end local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    .end local p1    # "bluetoothService":Landroid/bluetooth/IBluetooth;
    :try_start_c5
    throw v1
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_c9

    .line 3869
    .restart local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    .restart local p1    # "bluetoothService":Landroid/bluetooth/IBluetooth;
    :catchall_c6
    move-exception v1

    :try_start_c7
    monitor-exit v0
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_c6

    .end local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    .end local p1    # "bluetoothService":Landroid/bluetooth/IBluetooth;
    :try_start_c8
    throw v1
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_c9

    .line 3901
    .restart local p0    # "this":Landroid/bluetooth/BluetoothAdapter$7;
    .restart local p1    # "bluetoothService":Landroid/bluetooth/IBluetooth;
    :catchall_c9
    move-exception v0

    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 3902
    throw v0

    .line 3847
    :catchall_d8
    move-exception v0

    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 3848
    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$7;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmServiceLock(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 3849
    throw v0
.end method
