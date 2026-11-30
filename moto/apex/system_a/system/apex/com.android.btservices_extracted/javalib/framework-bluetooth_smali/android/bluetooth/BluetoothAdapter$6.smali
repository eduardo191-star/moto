.class Landroid/bluetooth/BluetoothAdapter$6;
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


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 3754
    invoke-direct {p0}, Landroid/bluetooth/IBluetoothManagerCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onBluetoothOff()V
    .registers 7

    .line 3819
    const-string v0, "BluetoothAdapter"

    const-string v1, "onBluetoothOff"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3822
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsServiceLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 3823
    :try_start_c
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsProxyServiceStateCallbacks()Ljava/util/WeakHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/IBluetoothManagerCallback;
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_3d

    .line 3825
    .local v2, "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    if-eqz v2, :cond_2a

    .line 3826
    :try_start_26
    invoke-interface {v2}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothOff()V

    goto :goto_31

    .line 3828
    :cond_2a
    const-string v3, "BluetoothAdapter"

    const-string v4, "onBluetoothOff: cb is null!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_31} :catch_32
    .catchall {:try_start_26 .. :try_end_31} :catchall_3d

    .line 3832
    :goto_31
    goto :goto_3a

    .line 3830
    :catch_32
    move-exception v3

    .line 3831
    .local v3, "e":Ljava/lang/Exception;
    :try_start_33
    const-string v4, "BluetoothAdapter"

    const-string v5, ""

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3833
    .end local v2    # "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_3a
    goto :goto_18

    .line 3834
    :cond_3b
    monitor-exit v0

    .line 3835
    return-void

    .line 3834
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_33 .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method public blacklist onBluetoothOn()V
    .registers 7

    .line 3799
    const-string v0, "BluetoothAdapter"

    const-string v1, "onBluetoothOn"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3802
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsServiceLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 3803
    :try_start_c
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsProxyServiceStateCallbacks()Ljava/util/WeakHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/IBluetoothManagerCallback;
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_3d

    .line 3805
    .local v2, "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    if-eqz v2, :cond_2a

    .line 3806
    :try_start_26
    invoke-interface {v2}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothOn()V

    goto :goto_31

    .line 3808
    :cond_2a
    const-string v3, "BluetoothAdapter"

    const-string v4, "onBluetoothOn: cb is null!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_31} :catch_32
    .catchall {:try_start_26 .. :try_end_31} :catchall_3d

    .line 3812
    :goto_31
    goto :goto_3a

    .line 3810
    :catch_32
    move-exception v3

    .line 3811
    .local v3, "e":Ljava/lang/Exception;
    :try_start_33
    const-string v4, "BluetoothAdapter"

    const-string v5, ""

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3813
    .end local v2    # "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_3a
    goto :goto_18

    .line 3814
    :cond_3b
    monitor-exit v0

    .line 3815
    return-void

    .line 3814
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_33 .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method public blacklist onBluetoothServiceDown()V
    .registers 7

    .line 3778
    const-string v0, "BluetoothAdapter"

    const-string v1, "onBluetoothServiceDown"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3781
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsServiceLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 3782
    const/4 v1, 0x0

    :try_start_d
    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfputsService(Landroid/bluetooth/IBluetooth;)V

    .line 3783
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsProxyServiceStateCallbacks()Ljava/util/WeakHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/IBluetoothManagerCallback;
    :try_end_28
    .catchall {:try_start_d .. :try_end_28} :catchall_41

    .line 3785
    .local v2, "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    if-eqz v2, :cond_2e

    .line 3786
    :try_start_2a
    invoke-interface {v2}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothServiceDown()V

    goto :goto_35

    .line 3788
    :cond_2e
    const-string v3, "BluetoothAdapter"

    const-string v4, "onBluetoothServiceDown: cb is null!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_35} :catch_36
    .catchall {:try_start_2a .. :try_end_35} :catchall_41

    .line 3792
    :goto_35
    goto :goto_3e

    .line 3790
    :catch_36
    move-exception v3

    .line 3791
    .local v3, "e":Ljava/lang/Exception;
    :try_start_37
    const-string v4, "BluetoothAdapter"

    const-string v5, ""

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3793
    .end local v2    # "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_3e
    goto :goto_1c

    .line 3794
    :cond_3f
    monitor-exit v0

    .line 3795
    return-void

    .line 3794
    :catchall_41
    move-exception v1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_37 .. :try_end_43} :catchall_41

    throw v1
.end method

.method public blacklist onBluetoothServiceUp(Landroid/bluetooth/IBluetooth;)V
    .registers 8
    .param p1, "bluetoothService"    # Landroid/bluetooth/IBluetooth;

    .line 3757
    const-string v0, "BluetoothAdapter"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBluetoothServiceUp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3760
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsServiceLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 3761
    :try_start_1d
    invoke-static {p1}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfputsService(Landroid/bluetooth/IBluetooth;)V

    .line 3762
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$sfgetsProxyServiceStateCallbacks()Ljava/util/WeakHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/IBluetoothManagerCallback;
    :try_end_38
    .catchall {:try_start_1d .. :try_end_38} :catchall_51

    .line 3764
    .local v2, "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    if-eqz v2, :cond_3e

    .line 3765
    :try_start_3a
    invoke-interface {v2, p1}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothServiceUp(Landroid/bluetooth/IBluetooth;)V

    goto :goto_45

    .line 3767
    :cond_3e
    const-string v3, "BluetoothAdapter"

    const-string v4, "onBluetoothServiceUp: cb is null!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_45} :catch_46
    .catchall {:try_start_3a .. :try_end_45} :catchall_51

    .line 3771
    :goto_45
    goto :goto_4e

    .line 3769
    :catch_46
    move-exception v3

    .line 3770
    .local v3, "e":Ljava/lang/Exception;
    :try_start_47
    const-string v4, "BluetoothAdapter"

    const-string v5, ""

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3772
    .end local v2    # "cb":Landroid/bluetooth/IBluetoothManagerCallback;
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_4e
    goto :goto_2c

    .line 3773
    :cond_4f
    monitor-exit v0

    .line 3774
    return-void

    .line 3773
    :catchall_51
    move-exception v1

    monitor-exit v0
    :try_end_53
    .catchall {:try_start_47 .. :try_end_53} :catchall_51

    throw v1
.end method
