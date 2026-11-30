.class Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
.super Landroid/os/Handler;
.source "AudioDeviceBroker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/audio/AudioDeviceBroker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BrokerHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/audio/AudioDeviceBroker;


# direct methods
.method private constructor <init>(Lcom/android/server/audio/AudioDeviceBroker;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1964
    iput-object p1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/audio/AudioDeviceBroker;Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;-><init>(Lcom/android/server/audio/AudioDeviceBroker;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 14
    .param p1, "msg"    # Landroid/os/Message;

    .line 1968
    const/16 v0, 0x64

    .line 1969
    .local v0, "muteCheckDelayMs":I
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v1, :sswitch_data_6c8

    .line 2289
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/audio/AudioService;->getAudioServiceExtInstance()Lcom/mediatek/server/audio/AudioServiceExt;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/server/audio/AudioServiceExt;->isBleAudioFeatureSupported()Z

    move-result v1

    nop

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v1

    .line 2290
    invoke-virtual {v1}, Lcom/android/server/audio/AudioService;->isVendorBeforeAndroidU()Z

    move-result v1

    if-nez v1, :cond_36

    .line 2291
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getDefaultAppAcceptList()Lcom/mediatek/bt/BluetoothAppAcceptList;

    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_36

    :cond_30
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x72

    if-ne v1, v3, :cond_45

    .line 2293
    :cond_36
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/audio/AudioService;->getAudioServiceExtInstance()Lcom/mediatek/server/audio/AudioServiceExt;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mediatek/server/audio/AudioServiceExt;->handleMessageExt(Landroid/os/Message;)V

    goto/16 :goto_60d

    .line 2295
    :cond_45
    const-string v1, "AS.AudioDeviceBroker"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid message "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_60d

    .line 2277
    :sswitch_5f
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->getHeadsetAudioDevice()Landroid/media/AudioDeviceAttributes;

    move-result-object v1

    .line 2278
    .local v1, "deviceAttributes":Landroid/media/AudioDeviceAttributes;
    if-eqz v1, :cond_7e

    .line 2279
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget v6, v6, Lcom/android/server/audio/AudioDeviceBroker;->mCommunicationStrategyId:I

    new-array v3, v3, [Landroid/media/AudioDeviceAttributes;

    aput-object v1, v3, v4

    .line 2280
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 2279
    invoke-virtual {v5, v6, v3}, Lcom/android/server/audio/AudioDeviceInventory;->setPreferredDevicesForStrategyInt(ILjava/util/List;)I

    goto/16 :goto_60d

    .line 2282
    :cond_7e
    sget-boolean v3, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v3, :cond_60d

    .line 2283
    const-string v3, "AS.AudioDeviceBroker"

    const-string v5, "HFP inband ring tone, prefer device is null"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_60d

    .line 2272
    .end local v1    # "deviceAttributes":Landroid/media/AudioDeviceAttributes;
    :sswitch_8b
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v1

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Lcom/android/server/audio/AdiDeviceState;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-ne v6, v3, :cond_9a

    goto :goto_9b

    :cond_9a
    move v3, v4

    :goto_9b
    invoke-virtual {v1, v5, v3}, Lcom/android/server/audio/AudioService;->onUpdatedAdiDeviceState(Lcom/android/server/audio/AdiDeviceState;Z)V

    .line 2273
    goto/16 :goto_60d

    .line 2264
    :sswitch_a0
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2265
    :try_start_a5
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_ac
    .catchall {:try_start_a5 .. :try_end_ac} :catchall_bd

    .line 2266
    :try_start_ac
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Lcom/android/server/audio/AdiDeviceState;

    invoke-virtual {v5, v6}, Lcom/android/server/audio/AudioDeviceInventory;->onSynchronizeAdiDevicesInInventory(Lcom/android/server/audio/AdiDeviceState;)V

    .line 2268
    monitor-exit v3
    :try_end_ba
    .catchall {:try_start_ac .. :try_end_ba} :catchall_bf

    .line 2269
    :try_start_ba
    monitor-exit v1
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_bd

    goto/16 :goto_60d

    :catchall_bd
    move-exception v2

    goto :goto_c2

    .line 2268
    :catchall_bf
    move-exception v2

    :try_start_c0
    monitor-exit v3
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_bf

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_c1
    throw v2

    .line 2269
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_c2
    monitor-exit v1
    :try_end_c3
    .catchall {:try_start_c1 .. :try_end_c3} :catchall_bd

    throw v2

    .line 2257
    :sswitch_c4
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2258
    :try_start_c9
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_d0
    .catchall {:try_start_c9 .. :try_end_d0} :catchall_df

    .line 2259
    :try_start_d0
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v5, v6}, Lcom/android/server/audio/AudioDeviceInventory;->onUpdateLeAudioGroupAddresses(I)V

    .line 2260
    monitor-exit v3
    :try_end_dc
    .catchall {:try_start_d0 .. :try_end_dc} :catchall_e1

    .line 2261
    :try_start_dc
    monitor-exit v1
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_df

    goto/16 :goto_60d

    :catchall_df
    move-exception v2

    goto :goto_e4

    .line 2260
    :catchall_e1
    move-exception v2

    :try_start_e2
    monitor-exit v3
    :try_end_e3
    .catchall {:try_start_e2 .. :try_end_e3} :catchall_e1

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_e3
    throw v2

    .line 2261
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_e4
    monitor-exit v1
    :try_end_e5
    .catchall {:try_start_e3 .. :try_end_e5} :catchall_df

    throw v2

    .line 2251
    :sswitch_e6
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 2252
    :try_start_ed
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget v6, p1, Landroid/os/Message;->arg1:I

    iget v7, p1, Landroid/os/Message;->arg2:I

    if-ne v7, v3, :cond_f6

    goto :goto_f7

    :cond_f6
    move v3, v4

    :goto_f7
    invoke-virtual {v5, v6, v3}, Lcom/android/server/audio/AudioDeviceBroker;->onCheckCommunicationRouteClientState(IZ)V

    .line 2253
    monitor-exit v1

    .line 2254
    goto/16 :goto_60d

    .line 2253
    :catchall_fd
    move-exception v2

    monitor-exit v1
    :try_end_ff
    .catchall {:try_start_ed .. :try_end_ff} :catchall_fd

    throw v2

    .line 2165
    :sswitch_100
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2166
    :try_start_105
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_10c
    .catchall {:try_start_105 .. :try_end_10c} :catchall_119

    .line 2167
    :try_start_10c
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Landroid/content/Intent;

    invoke-static {v5, v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monReceiveBtEvent(Lcom/android/server/audio/AudioDeviceBroker;Landroid/content/Intent;)V

    .line 2168
    monitor-exit v3
    :try_end_116
    .catchall {:try_start_10c .. :try_end_116} :catchall_11b

    .line 2169
    :try_start_116
    monitor-exit v1
    :try_end_117
    .catchall {:try_start_116 .. :try_end_117} :catchall_119

    .line 2170
    goto/16 :goto_60d

    .line 2169
    :catchall_119
    move-exception v2

    goto :goto_11e

    .line 2168
    :catchall_11b
    move-exception v2

    :try_start_11c
    monitor-exit v3
    :try_end_11d
    .catchall {:try_start_11c .. :try_end_11d} :catchall_11b

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_11d
    throw v2

    .line 2169
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_11e
    monitor-exit v1
    :try_end_11f
    .catchall {:try_start_11d .. :try_end_11f} :catchall_119

    throw v2

    .line 2247
    :sswitch_120
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->onPersistAudioDeviceSettings()V

    .line 2248
    goto/16 :goto_60d

    .line 2240
    :sswitch_127
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2241
    :try_start_12c
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_133
    .catchall {:try_start_12c .. :try_end_133} :catchall_140

    .line 2242
    :try_start_133
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Landroid/media/AudioDeviceAttributes;

    invoke-virtual {v5, v6}, Lcom/android/server/audio/AudioDeviceBroker;->onCheckCommunicationDeviceRemoval(Landroid/media/AudioDeviceAttributes;)V

    .line 2243
    monitor-exit v3
    :try_end_13d
    .catchall {:try_start_133 .. :try_end_13d} :catchall_142

    .line 2244
    :try_start_13d
    monitor-exit v1
    :try_end_13e
    .catchall {:try_start_13d .. :try_end_13e} :catchall_140

    .line 2245
    goto/16 :goto_60d

    .line 2244
    :catchall_140
    move-exception v2

    goto :goto_145

    .line 2243
    :catchall_142
    move-exception v2

    :try_start_143
    monitor-exit v3
    :try_end_144
    .catchall {:try_start_143 .. :try_end_144} :catchall_142

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_144
    throw v2

    .line 2244
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_145
    monitor-exit v1
    :try_end_146
    .catchall {:try_start_144 .. :try_end_146} :catchall_140

    throw v2

    .line 2236
    :sswitch_147
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 2237
    .local v1, "btDevice":Landroid/bluetooth/BluetoothDevice;
    invoke-static {v1}, Lcom/android/server/audio/BtHelper;->onNotifyPreferredAudioProfileApplied(Landroid/bluetooth/BluetoothDevice;)V

    .line 2238
    .end local v1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    goto/16 :goto_60d

    .line 2057
    :sswitch_150
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 2058
    :try_start_157
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget v6, p1, Landroid/os/Message;->arg1:I

    iget v7, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v3, v5, v6, v7}, Lcom/android/server/audio/AudioDeviceInventory;->onMakeLeAudioDeviceUnavailableNow(Ljava/lang/String;II)V

    .line 2060
    monitor-exit v1

    .line 2061
    goto/16 :goto_60d

    .line 2060
    :catchall_16b
    move-exception v2

    monitor-exit v1
    :try_end_16d
    .catchall {:try_start_157 .. :try_end_16d} :catchall_16b

    throw v2

    .line 2217
    :sswitch_16e
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 2218
    .local v1, "strategy":I
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/media/AudioDeviceAttributes;

    .line 2219
    .local v3, "device":Landroid/media/AudioDeviceAttributes;
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    invoke-virtual {v5, v1, v3}, Lcom/android/server/audio/AudioDeviceInventory;->onSaveRemoveDeviceAsNonDefault(ILandroid/media/AudioDeviceAttributes;)V

    .line 2220
    .end local v1    # "strategy":I
    .end local v3    # "device":Landroid/media/AudioDeviceAttributes;
    goto/16 :goto_60d

    .line 2212
    :sswitch_17f
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 2213
    .restart local v1    # "strategy":I
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/media/AudioDeviceAttributes;

    .line 2214
    .restart local v3    # "device":Landroid/media/AudioDeviceAttributes;
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    invoke-virtual {v5, v1, v3}, Lcom/android/server/audio/AudioDeviceInventory;->onSaveSetDeviceAsNonDefault(ILandroid/media/AudioDeviceAttributes;)V

    .line 2215
    .end local v1    # "strategy":I
    .end local v3    # "device":Landroid/media/AudioDeviceAttributes;
    goto/16 :goto_60d

    .line 2083
    :sswitch_190
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/audio/AudioDeviceBroker$BleVolumeInfo;

    .line 2085
    .local v1, "info":Lcom/android/server/audio/AudioDeviceBroker$BleVolumeInfo;
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v3

    iget v5, v1, Lcom/android/server/audio/AudioDeviceBroker$BleVolumeInfo;->mIndex:I

    iget v6, v1, Lcom/android/server/audio/AudioDeviceBroker$BleVolumeInfo;->mMaxIndex:I

    iget v7, v1, Lcom/android/server/audio/AudioDeviceBroker$BleVolumeInfo;->mStreamType:I

    invoke-virtual {v3, v5, v6, v7}, Lcom/android/server/audio/BtHelper;->setLeAudioVolume(III)V

    .line 2086
    .end local v1    # "info":Lcom/android/server/audio/AudioDeviceBroker$BleVolumeInfo;
    goto/16 :goto_60d

    .line 2193
    :sswitch_1a5
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;

    .line 2194
    .local v1, "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    iget-object v3, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v3, :cond_1af

    goto/16 :goto_60d

    .line 2195
    :cond_1af
    sget-object v3, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v5, Lcom/android/server/utils/EventLogger$StringEvent;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "msg: MSG_L_BT_ACTIVE_DEVICE_CHANGE_EXT "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    const-string v6, "AS.AudioDeviceBroker"

    .line 2196
    invoke-virtual {v5, v6}, Lcom/android/server/utils/EventLogger$Event;->printLog(Ljava/lang/String;)Lcom/android/server/utils/EventLogger$Event;

    move-result-object v5

    .line 2195
    invoke-virtual {v3, v5}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 2197
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5

    .line 2198
    :try_start_1d8
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/audio/AudioDeviceInventory;->setBluetoothActiveDevice(Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;)I

    .line 2199
    monitor-exit v5

    .line 2200
    .end local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    goto/16 :goto_60d

    .line 2199
    .restart local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    :catchall_1e4
    move-exception v2

    monitor-exit v5
    :try_end_1e6
    .catchall {:try_start_1d8 .. :try_end_1e6} :catchall_1e4

    throw v2

    .line 2140
    .end local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    :sswitch_1e7
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2141
    :try_start_1ec
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_1f3
    .catchall {:try_start_1ec .. :try_end_1f3} :catchall_206

    .line 2142
    :try_start_1f3
    iget-object v6, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget v7, p1, Landroid/os/Message;->arg1:I

    if-ne v7, v3, :cond_1fa

    goto :goto_1fb

    :cond_1fa
    move v3, v4

    :goto_1fb
    iget-object v7, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-static {v6, v3, v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monUpdateCommunicationRouteClient(Lcom/android/server/audio/AudioDeviceBroker;ZLjava/lang/String;)V

    .line 2143
    monitor-exit v5
    :try_end_203
    .catchall {:try_start_1f3 .. :try_end_203} :catchall_208

    .line 2144
    :try_start_203
    monitor-exit v1
    :try_end_204
    .catchall {:try_start_203 .. :try_end_204} :catchall_206

    .line 2145
    goto/16 :goto_60d

    .line 2144
    :catchall_206
    move-exception v2

    goto :goto_20b

    .line 2143
    :catchall_208
    move-exception v2

    :try_start_209
    monitor-exit v5
    :try_end_20a
    .catchall {:try_start_209 .. :try_end_20a} :catchall_208

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_20a
    throw v2

    .line 2144
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_20b
    monitor-exit v1
    :try_end_20c
    .catchall {:try_start_20a .. :try_end_20c} :catchall_206

    throw v2

    .line 2122
    :sswitch_20d
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/audio/AudioDeviceBroker$CommunicationDeviceInfo;

    .line 2123
    .local v1, "deviceInfo":Lcom/android/server/audio/AudioDeviceBroker$CommunicationDeviceInfo;
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v5, v5, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v5

    .line 2124
    :try_start_216
    iget-object v6, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6
    :try_end_21d
    .catchall {:try_start_216 .. :try_end_21d} :catchall_256

    .line 2125
    :try_start_21d
    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v7, v1}, Lcom/android/server/audio/AudioDeviceBroker;->onSetCommunicationDeviceForClient(Lcom/android/server/audio/AudioDeviceBroker$CommunicationDeviceInfo;)V

    .line 2126
    monitor-exit v6
    :try_end_223
    .catchall {:try_start_21d .. :try_end_223} :catchall_258

    .line 2127
    :try_start_223
    monitor-exit v5
    :try_end_224
    .catchall {:try_start_223 .. :try_end_224} :catchall_256

    .line 2128
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmCommunicationDeviceLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6

    .line 2129
    :try_start_22b
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmCommunicationDeviceUpdateCount(Lcom/android/server/audio/AudioDeviceBroker;)I

    move-result v5

    if-lez v5, :cond_240

    .line 2130
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmCommunicationDeviceUpdateCount(Lcom/android/server/audio/AudioDeviceBroker;)I

    move-result v7

    sub-int/2addr v7, v3

    invoke-static {v5, v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fputmCommunicationDeviceUpdateCount(Lcom/android/server/audio/AudioDeviceBroker;I)V

    goto :goto_248

    .line 2136
    :catchall_23e
    move-exception v2

    goto :goto_254

    .line 2132
    :cond_240
    const-string v3, "AS.AudioDeviceBroker"

    const-string/jumbo v5, "mCommunicationDeviceUpdateCount already 0 in MSG_L_SET_COMMUNICATION_DEVICE_FOR_CLIENT"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2135
    :goto_248
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmCommunicationDeviceLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 2136
    monitor-exit v6

    .line 2137
    goto/16 :goto_60d

    .line 2136
    :goto_254
    monitor-exit v6
    :try_end_255
    .catchall {:try_start_22b .. :try_end_255} :catchall_23e

    throw v2

    .line 2127
    :catchall_256
    move-exception v2

    goto :goto_25b

    .line 2126
    :catchall_258
    move-exception v2

    :try_start_259
    monitor-exit v6
    :try_end_25a
    .catchall {:try_start_259 .. :try_end_25a} :catchall_258

    .end local v0    # "muteCheckDelayMs":I
    .end local v1    # "deviceInfo":Lcom/android/server/audio/AudioDeviceBroker$CommunicationDeviceInfo;
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_25a
    throw v2

    .line 2127
    .restart local v0    # "muteCheckDelayMs":I
    .restart local v1    # "deviceInfo":Lcom/android/server/audio/AudioDeviceBroker$CommunicationDeviceInfo;
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_25b
    monitor-exit v5
    :try_end_25c
    .catchall {:try_start_25a .. :try_end_25c} :catchall_256

    throw v2

    .line 2149
    .end local v1    # "deviceInfo":Lcom/android/server/audio/AudioDeviceBroker$CommunicationDeviceInfo;
    :sswitch_25d
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2150
    :try_start_262
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_269
    .catchall {:try_start_262 .. :try_end_269} :catchall_276

    .line 2151
    :try_start_269
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$mupdateCommunicationRoute(Lcom/android/server/audio/AudioDeviceBroker;Ljava/lang/String;)V

    .line 2152
    monitor-exit v3
    :try_end_273
    .catchall {:try_start_269 .. :try_end_273} :catchall_278

    .line 2153
    :try_start_273
    monitor-exit v1
    :try_end_274
    .catchall {:try_start_273 .. :try_end_274} :catchall_276

    .line 2154
    goto/16 :goto_60d

    .line 2153
    :catchall_276
    move-exception v2

    goto :goto_27b

    .line 2152
    :catchall_278
    move-exception v2

    :try_start_279
    monitor-exit v3
    :try_end_27a
    .catchall {:try_start_279 .. :try_end_27a} :catchall_278

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_27a
    throw v2

    .line 2153
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_27b
    monitor-exit v1
    :try_end_27c
    .catchall {:try_start_27a .. :try_end_27c} :catchall_276

    throw v2

    .line 2232
    :sswitch_27d
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 2233
    .local v1, "capturePreset":I
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/audio/AudioDeviceInventory;->onSaveClearPreferredDevicesForCapturePreset(I)V

    .line 2234
    .end local v1    # "capturePreset":I
    goto/16 :goto_60d

    .line 2225
    :sswitch_28a
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 2226
    .restart local v1    # "capturePreset":I
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 2228
    .local v3, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    invoke-virtual {v5, v1, v3}, Lcom/android/server/audio/AudioDeviceInventory;->onSaveSetPreferredDevicesForCapturePreset(ILjava/util/List;)V

    .line 2230
    .end local v1    # "capturePreset":I
    .end local v3    # "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    goto/16 :goto_60d

    .line 2222
    :sswitch_29b
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1, v4}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$mcheckMessagesMuteMusic(Lcom/android/server/audio/AudioDeviceBroker;I)V

    .line 2223
    goto/16 :goto_60d

    .line 2157
    :sswitch_2a2
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2158
    :try_start_2a7
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_2ae
    .catchall {:try_start_2a7 .. :try_end_2ae} :catchall_2bb

    .line 2159
    :try_start_2ae
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Lcom/android/server/audio/AudioDeviceBroker$CommunicationRouteClient;

    invoke-static {v5, v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monCommunicationRouteClientDied(Lcom/android/server/audio/AudioDeviceBroker;Lcom/android/server/audio/AudioDeviceBroker$CommunicationRouteClient;)V

    .line 2160
    monitor-exit v3
    :try_end_2b8
    .catchall {:try_start_2ae .. :try_end_2b8} :catchall_2bd

    .line 2161
    :try_start_2b8
    monitor-exit v1
    :try_end_2b9
    .catchall {:try_start_2b8 .. :try_end_2b9} :catchall_2bb

    .line 2162
    goto/16 :goto_60d

    .line 2161
    :catchall_2bb
    move-exception v2

    goto :goto_2c0

    .line 2160
    :catchall_2bd
    move-exception v2

    :try_start_2be
    monitor-exit v3
    :try_end_2bf
    .catchall {:try_start_2be .. :try_end_2bf} :catchall_2bd

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_2bf
    throw v2

    .line 2161
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_2c0
    monitor-exit v1
    :try_end_2c1
    .catchall {:try_start_2bf .. :try_end_2c1} :catchall_2bb

    throw v2

    .line 2208
    :sswitch_2c2
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 2209
    .local v1, "strategy":I
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/audio/AudioDeviceInventory;->onSaveRemovePreferredDevices(I)V

    .line 2210
    .end local v1    # "strategy":I
    goto/16 :goto_60d

    .line 2202
    :sswitch_2cf
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 2203
    .restart local v1    # "strategy":I
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 2205
    .restart local v3    # "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    invoke-virtual {v5, v1, v3}, Lcom/android/server/audio/AudioDeviceInventory;->onSaveSetPreferredDevices(ILjava/util/List;)V

    .line 2206
    .end local v1    # "strategy":I
    .end local v3    # "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    goto/16 :goto_60d

    .line 2186
    :sswitch_2e0
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2187
    :try_start_2e5
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_2ec
    .catchall {:try_start_2e5 .. :try_end_2ec} :catchall_2ff

    .line 2188
    :try_start_2ec
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v5

    iget v6, p1, Landroid/os/Message;->arg1:I

    iget-object v7, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Landroid/bluetooth/BluetoothProfile;

    invoke-virtual {v5, v6, v7}, Lcom/android/server/audio/BtHelper;->onBtProfileConnected(ILandroid/bluetooth/BluetoothProfile;)V

    .line 2189
    monitor-exit v3
    :try_end_2fc
    .catchall {:try_start_2ec .. :try_end_2fc} :catchall_301

    .line 2190
    :try_start_2fc
    monitor-exit v1
    :try_end_2fd
    .catchall {:try_start_2fc .. :try_end_2fd} :catchall_2ff

    .line 2191
    goto/16 :goto_60d

    .line 2190
    :catchall_2ff
    move-exception v2

    goto :goto_304

    .line 2189
    :catchall_301
    move-exception v2

    :try_start_302
    monitor-exit v3
    :try_end_303
    .catchall {:try_start_302 .. :try_end_303} :catchall_301

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_303
    throw v2

    .line 2190
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_304
    monitor-exit v1
    :try_end_305
    .catchall {:try_start_303 .. :try_end_305} :catchall_2ff

    throw v2

    .line 2178
    :sswitch_306
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2179
    :try_start_30b
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_312
    .catchall {:try_start_30b .. :try_end_312} :catchall_32c

    .line 2180
    :try_start_312
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v5

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v5, v6}, Lcom/android/server/audio/BtHelper;->onBtProfileDisconnected(I)V

    .line 2181
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v5, v6}, Lcom/android/server/audio/AudioDeviceInventory;->onBtProfileDisconnected(I)V

    .line 2182
    monitor-exit v3
    :try_end_329
    .catchall {:try_start_312 .. :try_end_329} :catchall_32e

    .line 2183
    :try_start_329
    monitor-exit v1
    :try_end_32a
    .catchall {:try_start_329 .. :try_end_32a} :catchall_32c

    .line 2184
    goto/16 :goto_60d

    .line 2183
    :catchall_32c
    move-exception v2

    goto :goto_331

    .line 2182
    :catchall_32e
    move-exception v2

    :try_start_32f
    monitor-exit v3
    :try_end_330
    .catchall {:try_start_32f .. :try_end_330} :catchall_32e

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_330
    throw v2

    .line 2183
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_331
    monitor-exit v1
    :try_end_332
    .catchall {:try_start_330 .. :try_end_332} :catchall_32c

    throw v2

    .line 2093
    :sswitch_333
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2094
    :try_start_338
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_33f
    .catchall {:try_start_338 .. :try_end_33f} :catchall_3d6

    .line 2095
    :try_start_33f
    iget-object v6, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v6}, Lcom/android/server/audio/AudioDeviceBroker;->isBluetoothScoRequested()Z

    move-result v6

    .line 2096
    .local v6, "wasBtScoRequested":Z
    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v8, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v8, Lcom/android/server/audio/AudioDeviceBroker$AudioModeInfo;

    invoke-static {v7, v8}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fputmAudioModeOwner(Lcom/android/server/audio/AudioDeviceBroker;Lcom/android/server/audio/AudioDeviceBroker$AudioModeInfo;)V

    .line 2097
    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioModeOwner(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceBroker$AudioModeInfo;

    move-result-object v7

    iget v7, v7, Lcom/android/server/audio/AudioDeviceBroker$AudioModeInfo;->mMode:I

    if-eq v7, v3, :cond_364

    .line 2098
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    const-string/jumbo v7, "setNewModeOwner"

    invoke-static {v3, v6, v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monUpdateCommunicationRouteClient(Lcom/android/server/audio/AudioDeviceBroker;ZLjava/lang/String;)V

    goto :goto_364

    .line 2117
    .end local v6    # "wasBtScoRequested":Z
    :catchall_361
    move-exception v2

    goto/16 :goto_3d8

    .line 2102
    .restart local v6    # "wasBtScoRequested":Z
    :cond_364
    :goto_364
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioModeOwner(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceBroker$AudioModeInfo;

    move-result-object v3

    iget v3, v3, Lcom/android/server/audio/AudioDeviceBroker$AudioModeInfo;->mMode:I

    if-nez v3, :cond_3d2

    .line 2103
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/audio/AudioService;->isVendorBeforeAndroidU()Z

    move-result v3

    if-eqz v3, :cond_398

    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    .line 2104
    invoke-virtual {v3}, Lcom/android/server/audio/AudioDeviceBroker;->isBleHDRecordActive()Z

    move-result v3

    if-nez v3, :cond_38a

    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v3}, Lcom/android/server/audio/AudioDeviceBroker;->isBleRecordingIdle()Z

    move-result v3

    if-nez v3, :cond_398

    .line 2105
    :cond_38a
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/audio/AudioService;->getAudioServiceExtInstance()Lcom/mediatek/server/audio/AudioServiceExt;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/server/audio/AudioServiceExt;->restartBleRecord()V

    goto :goto_3d2

    .line 2106
    :cond_398
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v3}, Lcom/android/server/audio/AudioDeviceBroker;->isBleRecordingIdle()Z

    move-result v3

    if-eqz v3, :cond_3d2

    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v3

    .line 2107
    invoke-virtual {v3}, Lcom/android/server/audio/AudioService;->isVendorBeforeAndroidU()Z

    move-result v3

    if-nez v3, :cond_3d2

    .line 2108
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$mrequestedCommunicationDevice(Lcom/android/server/audio/AudioDeviceBroker;)Landroid/media/AudioDeviceAttributes;

    move-result-object v3

    .line 2109
    .local v3, "device":Landroid/media/AudioDeviceAttributes;
    if-eqz v3, :cond_3bc

    invoke-virtual {v3}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v7

    const/16 v8, 0x1a

    if-eq v7, v8, :cond_3d2

    .line 2111
    :cond_3bc
    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v7

    invoke-virtual {v7, v4}, Lcom/android/server/audio/BtHelper;->updateBleCGStateToBt(Z)V

    .line 2112
    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/audio/AudioService;->getAudioServiceExtInstance()Lcom/mediatek/server/audio/AudioServiceExt;

    move-result-object v7

    .line 2113
    invoke-virtual {v7, v4}, Lcom/mediatek/server/audio/AudioServiceExt;->notifyCgState(Z)V

    .line 2117
    .end local v3    # "device":Landroid/media/AudioDeviceAttributes;
    .end local v6    # "wasBtScoRequested":Z
    :cond_3d2
    :goto_3d2
    monitor-exit v5
    :try_end_3d3
    .catchall {:try_start_33f .. :try_end_3d3} :catchall_361

    .line 2118
    :try_start_3d3
    monitor-exit v1
    :try_end_3d4
    .catchall {:try_start_3d3 .. :try_end_3d4} :catchall_3d6

    .line 2119
    goto/16 :goto_60d

    .line 2118
    :catchall_3d6
    move-exception v2

    goto :goto_3da

    .line 2117
    :goto_3d8
    :try_start_3d8
    monitor-exit v5
    :try_end_3d9
    .catchall {:try_start_3d8 .. :try_end_3d9} :catchall_361

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_3d9
    throw v2

    .line 2118
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_3da
    monitor-exit v1
    :try_end_3db
    .catchall {:try_start_3d9 .. :try_end_3db} :catchall_3d6

    throw v2

    .line 2088
    :sswitch_3dc
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 2089
    :try_start_3e3
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v3

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v5}, Lcom/android/server/audio/BtHelper;->setAvrcpAbsoluteVolumeIndex(I)V

    .line 2090
    monitor-exit v1

    .line 2091
    goto/16 :goto_60d

    .line 2090
    :catchall_3f1
    move-exception v2

    monitor-exit v1
    :try_end_3f3
    .catchall {:try_start_3e3 .. :try_end_3f3} :catchall_3f1

    throw v2

    .line 2077
    :sswitch_3f4
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 2078
    :try_start_3fb
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v3

    iget v5, p1, Landroid/os/Message;->arg1:I

    iget v6, p1, Landroid/os/Message;->arg2:I

    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v7

    .line 2079
    invoke-virtual {v7}, Lcom/android/server/audio/AudioDeviceInventory;->isHearingAidConnected()Z

    move-result v7

    .line 2078
    invoke-virtual {v3, v5, v6, v7}, Lcom/android/server/audio/BtHelper;->setHearingAidVolume(IIZ)V

    .line 2080
    monitor-exit v1

    .line 2081
    goto/16 :goto_60d

    .line 2080
    :catchall_415
    move-exception v2

    monitor-exit v1
    :try_end_417
    .catchall {:try_start_3fb .. :try_end_417} :catchall_415

    throw v2

    .line 2006
    :sswitch_418
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 2007
    :try_start_41f
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/audio/AudioDeviceInventory;->onReportNewRoutes()V

    .line 2008
    monitor-exit v1

    .line 2009
    goto/16 :goto_60d

    .line 2008
    :catchall_42b
    move-exception v2

    monitor-exit v1
    :try_end_42d
    .catchall {:try_start_41f .. :try_end_42d} :catchall_42b

    throw v2

    .line 2074
    :sswitch_42e
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monSendBecomingNoisyIntent(Lcom/android/server/audio/AudioDeviceBroker;)V

    .line 2075
    goto/16 :goto_60d

    .line 2063
    :sswitch_435
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;

    .line 2064
    .local v1, "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v3

    iget-object v5, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mDevice:Landroid/bluetooth/BluetoothDevice;

    iget v6, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mProfile:I

    iget-boolean v7, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mIsLeOutput:Z

    const-string v8, "MSG_L_BLUETOOTH_DEVICE_CONFIG_CHANGE"

    invoke-virtual {v3, v5, v6, v7, v8}, Lcom/android/server/audio/BtHelper;->getCodecWithFallback(Landroid/bluetooth/BluetoothDevice;IZLjava/lang/String;)Landroid/util/Pair;

    move-result-object v3

    .line 2067
    .local v3, "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5

    .line 2068
    :try_start_452
    iget-object v6, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v6

    iget-object v7, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    .line 2069
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v8, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    .line 2068
    invoke-virtual {v6, v1, v7, v8, v4}, Lcom/android/server/audio/AudioDeviceInventory;->onBluetoothDeviceConfigChange(Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;IZI)I

    move-result v6

    add-int/2addr v0, v6

    .line 2071
    monitor-exit v5

    .line 2072
    .end local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .end local v3    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    goto/16 :goto_60d

    .line 2071
    .restart local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .restart local v3    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    :catchall_470
    move-exception v2

    monitor-exit v5
    :try_end_472
    .catchall {:try_start_452 .. :try_end_472} :catchall_470

    throw v2

    .line 2050
    .end local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .end local v3    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    :sswitch_473
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 2051
    :try_start_47a
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v5, v6}, Lcom/android/server/audio/AudioDeviceInventory;->onMakeA2dpDeviceUnavailableNow(Ljava/lang/String;I)V

    .line 2053
    monitor-exit v1

    .line 2054
    goto/16 :goto_60d

    .line 2053
    :catchall_48c
    move-exception v2

    monitor-exit v1
    :try_end_48e
    .catchall {:try_start_47a .. :try_end_48e} :catchall_48c

    throw v2

    .line 2042
    :sswitch_48f
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2043
    :try_start_494
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_49b
    .catchall {:try_start_494 .. :try_end_49b} :catchall_4a8

    .line 2044
    :try_start_49b
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/audio/BtHelper;->resetBluetoothSco()V

    .line 2045
    monitor-exit v3
    :try_end_4a5
    .catchall {:try_start_49b .. :try_end_4a5} :catchall_4aa

    .line 2046
    :try_start_4a5
    monitor-exit v1
    :try_end_4a6
    .catchall {:try_start_4a5 .. :try_end_4a6} :catchall_4a8

    .line 2047
    goto/16 :goto_60d

    .line 2046
    :catchall_4a8
    move-exception v2

    goto :goto_4ad

    .line 2045
    :catchall_4aa
    move-exception v2

    :try_start_4ab
    monitor-exit v3
    :try_end_4ac
    .catchall {:try_start_4ab .. :try_end_4ac} :catchall_4aa

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_4ac
    throw v2

    .line 2046
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_4ad
    monitor-exit v1
    :try_end_4ae
    .catchall {:try_start_4ac .. :try_end_4ae} :catchall_4a8

    throw v2

    .line 2011
    :sswitch_4af
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;

    .line 2012
    .restart local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    iget v5, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mState:I

    nop

    if-ne v5, v2, :cond_4e9

    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v5

    iget v6, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mProfile:I

    .line 2013
    invoke-virtual {v5, v6}, Lcom/android/server/audio/BtHelper;->isProfilePoxyConnected(I)Z

    move-result v5

    if-nez v5, :cond_4e9

    .line 2014
    sget-object v3, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v5, Lcom/android/server/utils/EventLogger$StringEvent;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "msg: MSG_L_SET_BT_ACTIVE_DEVICE received with null profile proxy: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    const-string v6, "AS.AudioDeviceBroker"

    .line 2017
    invoke-virtual {v5, v6}, Lcom/android/server/utils/EventLogger$Event;->printLog(Ljava/lang/String;)Lcom/android/server/utils/EventLogger$Event;

    move-result-object v5

    .line 2014
    invoke-virtual {v3, v5}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    goto :goto_557

    .line 2019
    :cond_4e9
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v5

    iget-object v6, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mDevice:Landroid/bluetooth/BluetoothDevice;

    iget v7, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mProfile:I

    iget-boolean v8, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mIsLeOutput:Z

    const-string v9, "MSG_L_SET_BT_ACTIVE_DEVICE"

    .line 2020
    invoke-virtual {v5, v6, v7, v8, v9}, Lcom/android/server/audio/BtHelper;->getCodecWithFallback(Landroid/bluetooth/BluetoothDevice;IZLjava/lang/String;)Landroid/util/Pair;

    move-result-object v5

    .line 2023
    .local v5, "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    iget-object v6, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v6, v6, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v6

    .line 2024
    :try_start_500
    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v7}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_507
    .catchall {:try_start_500 .. :try_end_507} :catchall_559

    .line 2025
    :try_start_507
    iget-object v8, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v8}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v8

    iget-object v9, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 2026
    iget v10, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mProfile:I

    const/16 v11, 0x16

    if-ne v10, v11, :cond_51f

    iget-boolean v10, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mIsLeOutput:Z

    if-eqz v10, :cond_520

    :cond_51f
    goto :goto_524

    .line 2029
    :cond_520
    const/4 v10, -0x1

    goto :goto_52e

    .line 2037
    :catchall_522
    move-exception v2

    goto :goto_55b

    .line 2028
    :goto_524
    iget-object v10, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v10}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmAudioService(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioService;

    move-result-object v10

    invoke-virtual {v10}, Lcom/android/server/audio/AudioService;->getBluetoothContextualVolumeStream()I

    move-result v10

    .line 2025
    :goto_52e
    invoke-virtual {v8, v1, v9, v10}, Lcom/android/server/audio/AudioDeviceInventory;->onSetBtActiveDevice(Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;II)V

    .line 2030
    iget v8, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mProfile:I

    if-eq v8, v11, :cond_547

    iget v8, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mProfile:I

    const/16 v9, 0x15

    if-eq v8, v9, :cond_547

    iget-object v8, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v8}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmScoManagedByAudio(Lcom/android/server/audio/AudioDeviceBroker;)Z

    move-result v8

    if-eqz v8, :cond_555

    iget v8, v1, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;->mProfile:I

    if-ne v8, v3, :cond_555

    .line 2034
    :cond_547
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v8, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v8}, Lcom/android/server/audio/AudioDeviceBroker;->isBluetoothScoRequested()Z

    move-result v8

    const-string/jumbo v9, "setBluetoothActiveDevice"

    invoke-static {v3, v8, v9}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monUpdateCommunicationRouteClient(Lcom/android/server/audio/AudioDeviceBroker;ZLjava/lang/String;)V

    .line 2037
    :cond_555
    monitor-exit v7
    :try_end_556
    .catchall {:try_start_507 .. :try_end_556} :catchall_522

    .line 2038
    :try_start_556
    monitor-exit v6
    :try_end_557
    .catchall {:try_start_556 .. :try_end_557} :catchall_559

    .line 2040
    .end local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .end local v5    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    :goto_557
    goto/16 :goto_60d

    .line 2038
    .restart local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .restart local v5    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    :catchall_559
    move-exception v2

    goto :goto_55d

    .line 2037
    :goto_55b
    :try_start_55b
    monitor-exit v7
    :try_end_55c
    .catchall {:try_start_55b .. :try_end_55c} :catchall_522

    .end local v0    # "muteCheckDelayMs":I
    .end local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .end local v5    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_55c
    throw v2

    .line 2038
    .restart local v0    # "muteCheckDelayMs":I
    .restart local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .restart local v5    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_55d
    monitor-exit v6
    :try_end_55e
    .catchall {:try_start_55c .. :try_end_55e} :catchall_559

    throw v2

    .line 2173
    .end local v1    # "btInfo":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    .end local v5    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    :sswitch_55f
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 2174
    :try_start_566
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/audio/AudioDeviceInventory;->onToggleHdmi()V

    .line 2175
    monitor-exit v1

    .line 2176
    goto/16 :goto_60d

    .line 2175
    :catchall_572
    move-exception v2

    monitor-exit v1
    :try_end_574
    .catchall {:try_start_566 .. :try_end_574} :catchall_572

    throw v2

    .line 2000
    :sswitch_575
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBluetoothA2dpEnabled(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_583

    .line 2001
    move v1, v4

    goto :goto_585

    :cond_583
    const/16 v1, 0xa

    .line 2002
    .local v1, "forcedUsage":I
    :goto_585
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v5, v3, v1, v3, v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monSetForceUse(Lcom/android/server/audio/AudioDeviceBroker;IIZLjava/lang/String;)V

    .line 2003
    goto/16 :goto_60d

    .line 1996
    .end local v1    # "forcedUsage":I
    :sswitch_590
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget v5, p1, Landroid/os/Message;->arg2:I

    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v1, v3, v5, v4, v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$monSetForceUse(Lcom/android/server/audio/AudioDeviceBroker;IIZLjava/lang/String;)V

    .line 1997
    goto :goto_60d

    .line 1991
    :sswitch_59e
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 1992
    :try_start_5a5
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v3

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v5}, Lcom/android/server/audio/BtHelper;->onBroadcastScoConnectionState(I)V

    .line 1993
    monitor-exit v1

    .line 1994
    goto :goto_60d

    .line 1993
    :catchall_5b2
    move-exception v2

    monitor-exit v1
    :try_end_5b4
    .catchall {:try_start_5a5 .. :try_end_5b4} :catchall_5b2

    throw v2

    .line 1985
    :sswitch_5b5
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 1986
    :try_start_5bc
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v3

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Lcom/android/server/audio/AudioDeviceInventory$WiredDeviceConnectionState;

    invoke-virtual {v3, v5}, Lcom/android/server/audio/AudioDeviceInventory;->onSetWiredDeviceConnectionState(Lcom/android/server/audio/AudioDeviceInventory$WiredDeviceConnectionState;)V

    .line 1988
    monitor-exit v1

    .line 1989
    goto :goto_60d

    .line 1988
    :catchall_5cb
    move-exception v2

    monitor-exit v1
    :try_end_5cd
    .catchall {:try_start_5bc .. :try_end_5cd} :catchall_5cb

    throw v2

    .line 1971
    :sswitch_5ce
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    iget-object v1, v1, Lcom/android/server/audio/AudioDeviceBroker;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1972
    :try_start_5d3
    iget-object v3, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v3}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_5da
    .catchall {:try_start_5d3 .. :try_end_5da} :catchall_6bc

    .line 1973
    :try_start_5da
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$minitRoutingStrategyIds(Lcom/android/server/audio/AudioDeviceBroker;)V

    .line 1974
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v5}, Lcom/android/server/audio/AudioDeviceBroker;->updateActiveCommunicationDevice()V

    .line 1975
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmDeviceInventory(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/AudioDeviceInventory;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/audio/AudioDeviceInventory;->onRestoreDevices()V

    .line 1976
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBluetoothAudioStateLock(Lcom/android/server/audio/AudioDeviceBroker;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_5f4
    .catchall {:try_start_5da .. :try_end_5f4} :catchall_6be

    .line 1977
    :try_start_5f4
    iget-object v6, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$mreapplyAudioHalBluetoothState(Lcom/android/server/audio/AudioDeviceBroker;)V

    .line 1978
    monitor-exit v5
    :try_end_5fa
    .catchall {:try_start_5f4 .. :try_end_5fa} :catchall_6c0

    .line 1979
    :try_start_5fa
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBtHelper(Lcom/android/server/audio/AudioDeviceBroker;)Lcom/android/server/audio/BtHelper;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/audio/BtHelper;->onAudioServerDiedRestoreA2dp()V

    .line 1980
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    const-string v6, "MSG_RESTORE_DEVICES"

    invoke-static {v5, v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$mupdateCommunicationRoute(Lcom/android/server/audio/AudioDeviceBroker;Ljava/lang/String;)V

    .line 1981
    monitor-exit v3
    :try_end_60b
    .catchall {:try_start_5fa .. :try_end_60b} :catchall_6be

    .line 1982
    :try_start_60b
    monitor-exit v1
    :try_end_60c
    .catchall {:try_start_60b .. :try_end_60c} :catchall_6bc

    .line 1983
    nop

    .line 2302
    :cond_60d
    :goto_60d
    invoke-static {}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$sfgetMESSAGES_MUTE_MUSIC()Ljava/util/Set;

    move-result-object v1

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/16 v3, 0x23

    if-eqz v1, :cond_676

    .line 2304
    const/4 v1, 0x0

    .line 2305
    .local v1, "delay":I
    iget v5, p1, Landroid/os/Message;->what:I

    const/4 v6, 0x7

    if-eq v5, v6, :cond_631

    iget v5, p1, Landroid/os/Message;->what:I

    const/16 v6, 0xb

    if-eq v5, v6, :cond_631

    iget v5, p1, Landroid/os/Message;->what:I

    const/16 v6, 0x1d

    if-ne v5, v6, :cond_633

    .line 2309
    :cond_631
    const/16 v1, 0x190

    .line 2311
    :cond_633
    iget v5, p1, Landroid/os/Message;->what:I

    if-ne v5, v2, :cond_649

    .line 2318
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/audio/AudioDeviceInventory$WiredDeviceConnectionState;

    .line 2320
    .local v2, "wdcs":Lcom/android/server/audio/AudioDeviceInventory$WiredDeviceConnectionState;
    iget v5, v2, Lcom/android/server/audio/AudioDeviceInventory$WiredDeviceConnectionState;->mState:I

    if-nez v5, :cond_648

    .line 2321
    const/16 v1, 0x190

    .line 2322
    iget-object v5, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    add-int/lit8 v6, v1, 0x64

    invoke-static {v5, v3, v4, v6}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$msendMsg(Lcom/android/server/audio/AudioDeviceBroker;III)V

    .line 2324
    .end local v2    # "wdcs":Lcom/android/server/audio/AudioDeviceInventory$WiredDeviceConnectionState;
    :cond_648
    goto :goto_650

    .line 2325
    :cond_649
    iget-object v2, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    add-int/lit8 v5, v1, 0x64

    invoke-static {v2, v3, v4, v5}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$msendMsg(Lcom/android/server/audio/AudioDeviceBroker;III)V

    .line 2328
    :goto_650
    sget-boolean v2, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v2, :cond_676

    .line 2329
    add-int/lit8 v2, v1, 0x64

    .line 2330
    .local v2, "totalDelay":I
    const-string v5, "AS.AudioDeviceBroker"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Music stream\'s unmute delay is increased by"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " msfor A2DP/LE/Wired connection changes, msgid="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p1, Landroid/os/Message;->what:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2335
    .end local v1    # "delay":I
    .end local v2    # "totalDelay":I
    :cond_676
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x37

    if-ne v1, v2, :cond_6a1

    .line 2336
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/content/Intent;

    .line 2337
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 2338
    .local v2, "action":Ljava/lang/String;
    const-string v5, "android.bluetooth.headset.profile.action.ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6a1

    .line 2339
    const-string v5, "android.bluetooth.device.extra.DEVICE"

    const-class v6, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v1, v5, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/bluetooth/BluetoothDevice;

    .line 2341
    .local v5, "btDevice":Landroid/bluetooth/BluetoothDevice;
    if-eqz v5, :cond_6a1

    .line 2342
    const/16 v6, 0x190

    .line 2343
    .local v6, "delay":I
    iget-object v7, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    add-int/lit8 v8, v6, 0x64

    invoke-static {v7, v3, v4, v8}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$msendMsg(Lcom/android/server/audio/AudioDeviceBroker;III)V

    .line 2349
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "action":Ljava/lang/String;
    .end local v5    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    .end local v6    # "delay":I
    :cond_6a1
    iget v1, p1, Landroid/os/Message;->what:I

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$smisMessageHandledUnderWakelock(I)Z

    move-result v1

    if-eqz v1, :cond_6bb

    .line 2351
    :try_start_6a9
    iget-object v1, p0, Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;->this$0:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-static {v1}, Lcom/android/server/audio/AudioDeviceBroker;->-$$Nest$fgetmBrokerEventWakeLock(Lcom/android/server/audio/AudioDeviceBroker;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_6b2
    .catch Ljava/lang/Exception; {:try_start_6a9 .. :try_end_6b2} :catch_6b3

    .line 2354
    goto :goto_6bb

    .line 2352
    :catch_6b3
    move-exception v1

    .line 2353
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "AS.AudioDeviceBroker"

    const-string v3, "Exception releasing wakelock"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2356
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_6bb
    :goto_6bb
    return-void

    .line 1982
    :catchall_6bc
    move-exception v2

    goto :goto_6c5

    .line 1981
    :catchall_6be
    move-exception v2

    goto :goto_6c3

    .line 1978
    :catchall_6c0
    move-exception v2

    :try_start_6c1
    monitor-exit v5
    :try_end_6c2
    .catchall {:try_start_6c1 .. :try_end_6c2} :catchall_6c0

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_6c2
    throw v2

    .line 1981
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_6c3
    monitor-exit v3
    :try_end_6c4
    .catchall {:try_start_6c2 .. :try_end_6c4} :catchall_6be

    .end local v0    # "muteCheckDelayMs":I
    .end local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_6c4
    throw v2

    .line 1982
    .restart local v0    # "muteCheckDelayMs":I
    .restart local p0    # "this":Lcom/android/server/audio/AudioDeviceBroker$BrokerHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_6c5
    monitor-exit v1
    :try_end_6c6
    .catchall {:try_start_6c4 .. :try_end_6c6} :catchall_6bc

    throw v2

    nop

    :sswitch_data_6c8
    .sparse-switch
        0x1 -> :sswitch_5ce
        0x2 -> :sswitch_5b5
        0x3 -> :sswitch_59e
        0x4 -> :sswitch_590
        0x5 -> :sswitch_575
        0x6 -> :sswitch_55f
        0x7 -> :sswitch_4af
        0x9 -> :sswitch_48f
        0xa -> :sswitch_473
        0xb -> :sswitch_435
        0xc -> :sswitch_42e
        0xd -> :sswitch_418
        0xe -> :sswitch_3f4
        0xf -> :sswitch_3dc
        0x10 -> :sswitch_333
        0x16 -> :sswitch_306
        0x17 -> :sswitch_2e0
        0x20 -> :sswitch_2cf
        0x21 -> :sswitch_2c2
        0x22 -> :sswitch_2a2
        0x23 -> :sswitch_29b
        0x24 -> :sswitch_418
        0x25 -> :sswitch_28a
        0x26 -> :sswitch_27d
        0x27 -> :sswitch_25d
        0x2a -> :sswitch_20d
        0x2b -> :sswitch_1e7
        0x2d -> :sswitch_1a5
        0x2e -> :sswitch_190
        0x2f -> :sswitch_17f
        0x30 -> :sswitch_16e
        0x31 -> :sswitch_150
        0x34 -> :sswitch_147
        0x35 -> :sswitch_127
        0x36 -> :sswitch_120
        0x37 -> :sswitch_100
        0x38 -> :sswitch_e6
        0x39 -> :sswitch_c4
        0x3a -> :sswitch_a0
        0x3b -> :sswitch_8b
        0x3c -> :sswitch_575
        0x71 -> :sswitch_5f
    .end sparse-switch
.end method
