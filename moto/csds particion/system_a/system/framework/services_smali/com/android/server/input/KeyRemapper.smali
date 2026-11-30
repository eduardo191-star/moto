.class final Lcom/android/server/input/KeyRemapper;
.super Ljava/lang/Object;
.source "KeyRemapper.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# static fields
.field private static final MSG_CLEAR_ALL_REMAPPING:I = 0x3

.field private static final MSG_REMAP_KEY:I = 0x2

.field private static final MSG_UPDATE_EXISTING_DEVICES:I = 0x1


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDataStore:Lcom/android/server/input/PersistentDataStore;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mDataStore"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mNative:Lcom/android/server/input/NativeInputManagerService;


# direct methods
.method public static synthetic $r8$lambda$JtEuTsEkxsOdlF8-sT6m_rMD7dc(Lcom/android/server/input/KeyRemapper;ILjava/lang/Integer;Ljava/lang/Integer;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/input/KeyRemapper;->lambda$onInputDeviceAdded$0(ILjava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N4TqxA4BYCMFcqyr3TCvlujPC84(Lcom/android/server/input/KeyRemapper;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/input/KeyRemapper;->handleMessage(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/input/NativeInputManagerService;Lcom/android/server/input/PersistentDataStore;Landroid/os/Looper;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "nativeService"    # Lcom/android/server/input/NativeInputManagerService;
    .param p3, "dataStore"    # Lcom/android/server/input/PersistentDataStore;
    .param p4, "looper"    # Landroid/os/Looper;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/android/server/input/KeyRemapper;->mContext:Landroid/content/Context;

    .line 54
    iput-object p2, p0, Lcom/android/server/input/KeyRemapper;->mNative:Lcom/android/server/input/NativeInputManagerService;

    .line 55
    iput-object p3, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    .line 56
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/android/server/input/KeyRemapper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/input/KeyRemapper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/input/KeyRemapper;)V

    invoke-direct {v0, p4, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    .line 57
    return-void
.end method

.method private addKeyRemapping(II)V
    .registers 10
    .param p1, "fromKey"    # I
    .param p2, "toKey"    # I

    .line 95
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/input/InputManager;

    .line 96
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 95
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 97
    .local v0, "inputManager":Landroid/hardware/input/InputManager;
    invoke-virtual {v0}, Landroid/hardware/input/InputManager;->getInputDeviceIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_15
    if-ge v3, v2, :cond_33

    aget v4, v1, v3

    .line 98
    .local v4, "deviceId":I
    invoke-virtual {v0, v4}, Landroid/hardware/input/InputManager;->getInputDevice(I)Landroid/view/InputDevice;

    move-result-object v5

    .line 99
    .local v5, "inputDevice":Landroid/view/InputDevice;
    if-eqz v5, :cond_30

    invoke-virtual {v5}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v6

    if-nez v6, :cond_30

    invoke-virtual {v5}, Landroid/view/InputDevice;->isFullKeyboard()Z

    move-result v6

    if-eqz v6, :cond_30

    .line 100
    iget-object v6, p0, Lcom/android/server/input/KeyRemapper;->mNative:Lcom/android/server/input/NativeInputManagerService;

    invoke-interface {v6, v4, p1, p2}, Lcom/android/server/input/NativeInputManagerService;->addKeyRemapping(III)V

    .line 97
    .end local v4    # "deviceId":I
    .end local v5    # "inputDevice":Landroid/view/InputDevice;
    :cond_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 103
    :cond_33
    return-void
.end method

.method private clearAllRemappingsInternal()V
    .registers 6

    .line 121
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    monitor-enter v0

    .line 123
    :try_start_3
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v1}, Lcom/android/server/input/PersistentDataStore;->getKeyRemapping()Ljava/util/Map;

    move-result-object v1

    .line 124
    .local v1, "keyRemapping":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 125
    .local v3, "fromKey":I
    iget-object v4, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v4, v3}, Lcom/android/server/input/PersistentDataStore;->clearMappedKey(I)Z

    .line 128
    invoke-direct {p0, v3, v3}, Lcom/android/server/input/KeyRemapper;->addKeyRemapping(II)V
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2a

    .line 129
    .end local v3    # "fromKey":I
    goto :goto_11

    .line 131
    .end local v1    # "keyRemapping":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :catchall_2a
    move-exception v1

    goto :goto_37

    .line 124
    .restart local v1    # "keyRemapping":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :cond_2c
    nop

    .line 131
    .end local v1    # "keyRemapping":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :try_start_2d
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v1}, Lcom/android/server/input/PersistentDataStore;->saveIfNeeded()V

    .line 132
    nop

    .line 133
    monitor-exit v0

    .line 134
    return-void

    .line 133
    :catchall_35
    move-exception v1

    goto :goto_3e

    .line 131
    :goto_37
    iget-object v2, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v2}, Lcom/android/server/input/PersistentDataStore;->saveIfNeeded()V

    .line 132
    nop

    .end local p0    # "this":Lcom/android/server/input/KeyRemapper;
    throw v1

    .line 133
    .restart local p0    # "this":Lcom/android/server/input/KeyRemapper;
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_2d .. :try_end_3f} :catchall_35

    throw v1
.end method

.method private handleMessage(Landroid/os/Message;)Z
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 160
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_24

    .line 173
    return v1

    .line 170
    :pswitch_8
    invoke-direct {p0}, Lcom/android/server/input/KeyRemapper;->clearAllRemappingsInternal()V

    .line 171
    return v2

    .line 167
    :pswitch_c
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/input/KeyRemapper;->remapKeyInternal(II)V

    .line 168
    return v2

    .line 162
    :pswitch_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [I

    array-length v3, v0

    :goto_19
    if-ge v1, v3, :cond_23

    aget v4, v0, v1

    .line 163
    .local v4, "deviceId":I
    invoke-virtual {p0, v4}, Lcom/android/server/input/KeyRemapper;->onInputDeviceAdded(I)V

    .line 162
    .end local v4    # "deviceId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 165
    :cond_23
    return v2

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_14
        :pswitch_c
        :pswitch_8
    .end packed-switch
.end method

.method private synthetic lambda$onInputDeviceAdded$0(ILjava/lang/Integer;Ljava/lang/Integer;)V
    .registers 7
    .param p1, "deviceId"    # I
    .param p2, "fromKey"    # Ljava/lang/Integer;
    .param p3, "toKey"    # Ljava/lang/Integer;

    .line 147
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mNative:Lcom/android/server/input/NativeInputManagerService;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, p1, v1, v2}, Lcom/android/server/input/NativeInputManagerService;->addKeyRemapping(III)V

    return-void
.end method

.method private remapKeyInternal(II)V
    .registers 6
    .param p1, "fromKey"    # I
    .param p2, "toKey"    # I

    .line 106
    invoke-direct {p0, p1, p2}, Lcom/android/server/input/KeyRemapper;->addKeyRemapping(II)V

    .line 107
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    monitor-enter v0

    .line 109
    if-ne p1, p2, :cond_10

    .line 110
    :try_start_8
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v1, p1}, Lcom/android/server/input/PersistentDataStore;->clearMappedKey(I)Z

    goto :goto_15

    .line 115
    :catchall_e
    move-exception v1

    goto :goto_1f

    .line 112
    :cond_10
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v1, p1, p2}, Lcom/android/server/input/PersistentDataStore;->remapKey(II)Z
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_e

    .line 115
    :goto_15
    :try_start_15
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v1}, Lcom/android/server/input/PersistentDataStore;->saveIfNeeded()V

    .line 116
    nop

    .line 117
    monitor-exit v0

    .line 118
    return-void

    .line 117
    :catchall_1d
    move-exception v1

    goto :goto_26

    .line 115
    :goto_1f
    iget-object v2, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v2}, Lcom/android/server/input/PersistentDataStore;->saveIfNeeded()V

    .line 116
    nop

    .end local p0    # "this":Lcom/android/server/input/KeyRemapper;
    .end local p1    # "fromKey":I
    .end local p2    # "toKey":I
    throw v1

    .line 117
    .restart local p0    # "this":Lcom/android/server/input/KeyRemapper;
    .restart local p1    # "fromKey":I
    .restart local p2    # "toKey":I
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_15 .. :try_end_27} :catchall_1d

    throw v1
.end method

.method private supportRemapping()Z
    .registers 3

    .line 177
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "settings_new_keyboard_modifier_key"

    invoke-static {v0, v1}, Landroid/util/FeatureFlagUtils;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public clearAllKeyRemappings()V
    .registers 3

    .line 78
    invoke-direct {p0}, Lcom/android/server/input/KeyRemapper;->supportRemapping()Z

    move-result v0

    if-nez v0, :cond_7

    .line 79
    return-void

    .line 81
    :cond_7
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 82
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 83
    return-void
.end method

.method public getKeyRemapping()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Lcom/android/server/input/KeyRemapper;->supportRemapping()Z

    move-result v0

    if-nez v0, :cond_c

    .line 87
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    return-object v0

    .line 89
    :cond_c
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    monitor-enter v0

    .line 90
    :try_start_f
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mDataStore:Lcom/android/server/input/PersistentDataStore;

    invoke-virtual {v1}, Lcom/android/server/input/PersistentDataStore;->getKeyRemapping()Ljava/util/Map;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 91
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_17

    throw v1
.end method

.method public onInputDeviceAdded(I)V
    .registers 6
    .param p1, "deviceId"    # I

    .line 138
    invoke-direct {p0}, Lcom/android/server/input/KeyRemapper;->supportRemapping()Z

    move-result v0

    if-nez v0, :cond_7

    .line 139
    return-void

    .line 141
    :cond_7
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/input/InputManager;

    .line 142
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 141
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 143
    .local v0, "inputManager":Landroid/hardware/input/InputManager;
    invoke-virtual {v0, p1}, Landroid/hardware/input/InputManager;->getInputDevice(I)Landroid/view/InputDevice;

    move-result-object v1

    .line 144
    .local v1, "inputDevice":Landroid/view/InputDevice;
    if-eqz v1, :cond_34

    invoke-virtual {v1}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v2

    if-nez v2, :cond_34

    invoke-virtual {v1}, Landroid/view/InputDevice;->isFullKeyboard()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 145
    invoke-virtual {p0}, Lcom/android/server/input/KeyRemapper;->getKeyRemapping()Ljava/util/Map;

    move-result-object v2

    .line 146
    .local v2, "remapping":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    new-instance v3, Lcom/android/server/input/KeyRemapper$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/android/server/input/KeyRemapper$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/input/KeyRemapper;I)V

    invoke-interface {v2, v3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 149
    .end local v2    # "remapping":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :cond_34
    return-void
.end method

.method public onInputDeviceChanged(I)V
    .registers 2
    .param p1, "deviceId"    # I

    .line 157
    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .registers 2
    .param p1, "deviceId"    # I

    .line 153
    return-void
.end method

.method public remapKey(II)V
    .registers 5
    .param p1, "fromKey"    # I
    .param p2, "toKey"    # I

    .line 70
    invoke-direct {p0}, Lcom/android/server/input/KeyRemapper;->supportRemapping()Z

    move-result v0

    if-nez v0, :cond_7

    .line 71
    return-void

    .line 73
    :cond_7
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-static {v0, v1, p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    .line 74
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 75
    return-void
.end method

.method public systemRunning()V
    .registers 5

    .line 60
    iget-object v0, p0, Lcom/android/server/input/KeyRemapper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/input/InputManager;

    .line 61
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 60
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 62
    .local v0, "inputManager":Landroid/hardware/input/InputManager;
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 64
    iget-object v1, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    .line 65
    invoke-virtual {v0}, Landroid/hardware/input/InputManager;->getInputDeviceIds()[I

    move-result-object v2

    .line 64
    const/4 v3, 0x1

    invoke-static {v1, v3, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 66
    .local v1, "msg":Landroid/os/Message;
    iget-object v2, p0, Lcom/android/server/input/KeyRemapper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 67
    return-void
.end method
