.class public Landroid/app/servertransaction/ClientTransactionListenerController;
.super Ljava/lang/Object;
.source "ClientTransactionListenerController.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "ClientTransactionListenerController"

.field private static blacklist sController:Landroid/app/servertransaction/ClientTransactionListenerController;


# instance fields
.field private final blacklist mActivityWindowInfoChangedListeners:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/util/function/BiConsumer<",
            "Landroid/os/IBinder;",
            "Landroid/window/ActivityWindowInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mContextToPreChangedConfigMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/content/Context;",
            "Landroid/content/res/Configuration;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDisplayManager:Landroid/hardware/display/DisplayManagerGlobal;

.field private blacklist mIsClientTransactionExecuting:Z

.field private final blacklist mLock:Ljava/lang/Object;


# direct methods
.method private constructor blacklist <init>(Landroid/hardware/display/DisplayManagerGlobal;)V
    .registers 3
    .param p1, "displayManager"    # Landroid/hardware/display/DisplayManagerGlobal;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    .line 60
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mActivityWindowInfoChangedListeners:Landroid/util/ArraySet;

    .line 68
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    .line 96
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManagerGlobal;

    iput-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mDisplayManager:Landroid/hardware/display/DisplayManagerGlobal;

    .line 97
    return-void
.end method

.method public static blacklist createInstanceForTesting(Landroid/hardware/display/DisplayManagerGlobal;)Landroid/app/servertransaction/ClientTransactionListenerController;
    .registers 2
    .param p0, "displayManager"    # Landroid/hardware/display/DisplayManagerGlobal;

    .line 92
    new-instance v0, Landroid/app/servertransaction/ClientTransactionListenerController;

    invoke-direct {v0, p0}, Landroid/app/servertransaction/ClientTransactionListenerController;-><init>(Landroid/hardware/display/DisplayManagerGlobal;)V

    return-object v0
.end method

.method public static blacklist getInstance()Landroid/app/servertransaction/ClientTransactionListenerController;
    .registers 3

    .line 78
    const-class v0, Landroid/app/servertransaction/ClientTransactionListenerController;

    monitor-enter v0

    .line 79
    :try_start_3
    sget-object v1, Landroid/app/servertransaction/ClientTransactionListenerController;->sController:Landroid/app/servertransaction/ClientTransactionListenerController;

    if-nez v1, :cond_12

    .line 80
    new-instance v1, Landroid/app/servertransaction/ClientTransactionListenerController;

    .line 81
    invoke-static {}, Landroid/hardware/display/DisplayManagerGlobal;->getInstance()Landroid/hardware/display/DisplayManagerGlobal;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/servertransaction/ClientTransactionListenerController;-><init>(Landroid/hardware/display/DisplayManagerGlobal;)V

    sput-object v1, Landroid/app/servertransaction/ClientTransactionListenerController;->sController:Landroid/app/servertransaction/ClientTransactionListenerController;

    .line 83
    :cond_12
    sget-object v1, Landroid/app/servertransaction/ClientTransactionListenerController;->sController:Landroid/app/servertransaction/ClientTransactionListenerController;

    monitor-exit v0

    return-object v1

    .line 84
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw v1
.end method

.method private blacklist shouldReportDisplayChange(Landroid/content/Context;Landroid/content/res/Configuration;)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "preChangedConfig"    # Landroid/content/res/Configuration;

    .line 243
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 244
    .local v0, "postChangedConfig":Landroid/content/res/Configuration;
    invoke-static {v0, p2}, Landroid/app/WindowConfiguration;->areConfigurationsEqualForDisplay(Landroid/content/res/Configuration;Landroid/content/res/Configuration;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method


# virtual methods
.method public blacklist onActivityWindowInfoChanged(Landroid/os/IBinder;Landroid/window/ActivityWindowInfo;)V
    .registers 9
    .param p1, "activityToken"    # Landroid/os/IBinder;
    .param p2, "activityWindowInfo"    # Landroid/window/ActivityWindowInfo;

    .line 134
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 135
    return-void

    .line 138
    :cond_7
    iget-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 139
    :try_start_a
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mActivityWindowInfoChangedListeners:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 140
    monitor-exit v0

    return-void

    .line 142
    :cond_14
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mActivityWindowInfoChangedListeners:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->toArray()[Ljava/lang/Object;

    move-result-object v1

    .line 143
    .local v1, "activityWindowInfoChangedListeners":[Ljava/lang/Object;
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_a .. :try_end_1b} :catchall_30

    .line 144
    array-length v0, v1

    const/4 v2, 0x0

    :goto_1d
    if-ge v2, v0, :cond_2f

    aget-object v3, v1, v2

    .line 145
    .local v3, "activityWindowInfoChangedListener":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Ljava/util/function/BiConsumer;

    new-instance v5, Landroid/window/ActivityWindowInfo;

    invoke-direct {v5, p2}, Landroid/window/ActivityWindowInfo;-><init>(Landroid/window/ActivityWindowInfo;)V

    .line 146
    invoke-interface {v4, p1, v5}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 144
    .end local v3    # "activityWindowInfoChangedListener":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 148
    :cond_2f
    return-void

    .line 143
    .end local v1    # "activityWindowInfoChangedListeners":[Ljava/lang/Object;
    :catchall_30
    move-exception v1

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw v1
.end method

.method public blacklist onClientTransactionFinished()V
    .registers 8

    .line 160
    iget-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 161
    const/4 v1, 0x0

    :try_start_4
    iput-boolean v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mIsClientTransactionExecuting:Z

    .line 165
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 166
    monitor-exit v0

    return-void

    .line 170
    :cond_10
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 171
    .local v1, "configUpdatedDisplayIds":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    iget-object v2, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_72

    .line 173
    .local v2, "contextCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1c
    if-ge v3, v2, :cond_4a

    .line 174
    :try_start_1e
    iget-object v4, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    .line 175
    .local v4, "context":Landroid/content/Context;
    iget-object v5, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/res/Configuration;

    .line 176
    .local v5, "preChangedConfig":Landroid/content/res/Configuration;
    invoke-direct {p0, v4, v5}, Landroid/app/servertransaction/ClientTransactionListenerController;->shouldReportDisplayChange(Landroid/content/Context;Landroid/content/res/Configuration;)Z

    move-result v6

    if-eqz v6, :cond_3f

    .line 177
    invoke-virtual {v4}, Landroid/content/Context;->getDisplayId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_3f
    .catchall {:try_start_1e .. :try_end_3f} :catchall_42

    .line 173
    .end local v4    # "context":Landroid/content/Context;
    .end local v5    # "preChangedConfig":Landroid/content/res/Configuration;
    :cond_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 181
    .end local v3    # "i":I
    :catchall_42
    move-exception v3

    :try_start_43
    iget-object v4, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->clear()V

    .line 182
    nop

    .end local p0    # "this":Landroid/app/servertransaction/ClientTransactionListenerController;
    throw v3

    .line 181
    .restart local p0    # "this":Landroid/app/servertransaction/ClientTransactionListenerController;
    :cond_4a
    iget-object v3, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->clear()V

    .line 182
    nop

    .line 183
    .end local v2    # "contextCount":I
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_43 .. :try_end_51} :catchall_72

    .line 187
    :try_start_51
    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v0

    .line 188
    .local v0, "displayCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_56
    if-ge v2, v0, :cond_68

    .line 189
    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 190
    .local v3, "displayId":I
    invoke-virtual {p0, v3}, Landroid/app/servertransaction/ClientTransactionListenerController;->onDisplayChanged(I)V
    :try_end_65
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_51 .. :try_end_65} :catch_69

    .line 188
    .end local v3    # "displayId":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_56

    .line 194
    .end local v0    # "displayCount":I
    .end local v2    # "i":I
    :cond_68
    goto :goto_71

    .line 192
    :catch_69
    move-exception v0

    .line 193
    .local v0, "e":Ljava/util/concurrent/RejectedExecutionException;
    const-string v2, "ClientTransactionListenerController"

    const-string v3, "Failed to notify DisplayListener because the Handler is shutting down"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    .end local v0    # "e":Ljava/util/concurrent/RejectedExecutionException;
    :goto_71
    return-void

    .line 183
    .end local v1    # "configUpdatedDisplayIds":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    :catchall_72
    move-exception v1

    :try_start_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_72

    throw v1
.end method

.method public blacklist onClientTransactionStarted()V
    .registers 3

    .line 152
    iget-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 153
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mIsClientTransactionExecuting:Z

    .line 154
    monitor-exit v0

    .line 155
    return-void

    .line 154
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public blacklist onContextConfigurationPostChanged(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 215
    invoke-static {}, Lcom/android/window/flags/Flags;->bundleClientTransactionFlag()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-static {}, Landroid/app/ActivityThread;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_40

    .line 219
    :cond_d
    const/4 v0, -0x1

    .line 220
    .local v0, "changedDisplayId":I
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 221
    :try_start_11
    iget-boolean v2, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mIsClientTransactionExecuting:Z

    if-eqz v2, :cond_17

    .line 224
    monitor-exit v1

    return-void

    .line 226
    :cond_17
    iget-object v2, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/res/Configuration;

    .line 227
    .local v2, "preChangedConfig":Landroid/content/res/Configuration;
    if-eqz v2, :cond_2c

    invoke-direct {p0, p1, v2}, Landroid/app/servertransaction/ClientTransactionListenerController;->shouldReportDisplayChange(Landroid/content/Context;Landroid/content/res/Configuration;)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 228
    invoke-virtual {p1}, Landroid/content/Context;->getDisplayId()I

    move-result v3

    move v0, v3

    .line 230
    .end local v2    # "preChangedConfig":Landroid/content/res/Configuration;
    :cond_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_11 .. :try_end_2d} :catchall_3d

    .line 232
    const/4 v1, -0x1

    if-eq v0, v1, :cond_3c

    .line 234
    :try_start_30
    invoke-virtual {p0, v0}, Landroid/app/servertransaction/ClientTransactionListenerController;->onDisplayChanged(I)V
    :try_end_33
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_30 .. :try_end_33} :catch_34

    .line 237
    goto :goto_3c

    .line 235
    :catch_34
    move-exception v1

    .line 236
    .local v1, "e":Ljava/util/concurrent/RejectedExecutionException;
    const-string v2, "ClientTransactionListenerController"

    const-string v3, "Failed to notify DisplayListener because the Handler is shutting down"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    .end local v1    # "e":Ljava/util/concurrent/RejectedExecutionException;
    :cond_3c
    :goto_3c
    return-void

    .line 230
    :catchall_3d
    move-exception v2

    :try_start_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw v2

    .line 217
    .end local v0    # "changedDisplayId":I
    :cond_40
    :goto_40
    return-void
.end method

.method public blacklist onContextConfigurationPreChanged(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 199
    invoke-static {}, Lcom/android/window/flags/Flags;->bundleClientTransactionFlag()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-static {}, Landroid/app/ActivityThread;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_31

    .line 203
    :cond_d
    iget-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 204
    :try_start_10
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 206
    monitor-exit v0

    return-void

    .line 208
    :cond_1a
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mContextToPreChangedConfigMap:Landroid/util/ArrayMap;

    new-instance v2, Landroid/content/res/Configuration;

    .line 209
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 208
    invoke-virtual {v1, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    monitor-exit v0

    .line 211
    return-void

    .line 210
    :catchall_2e
    move-exception v1

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_10 .. :try_end_30} :catchall_2e

    throw v1

    .line 201
    :cond_31
    :goto_31
    return-void
.end method

.method public blacklist onDisplayChanged(I)V
    .registers 3
    .param p1, "displayId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/RejectedExecutionException;
        }
    .end annotation

    .line 255
    iget-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mDisplayManager:Landroid/hardware/display/DisplayManagerGlobal;

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManagerGlobal;->handleDisplayChangeFromWindowManager(I)V

    .line 256
    return-void
.end method

.method public blacklist registerActivityWindowInfoChangedListener(Ljava/util/function/BiConsumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiConsumer<",
            "Landroid/os/IBinder;",
            "Landroid/window/ActivityWindowInfo;",
            ">;)V"
        }
    .end annotation

    .line 106
    .local p1, "listener":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Landroid/os/IBinder;Landroid/window/ActivityWindowInfo;>;"
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 107
    return-void

    .line 109
    :cond_7
    iget-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 110
    :try_start_a
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mActivityWindowInfoChangedListeners:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 111
    monitor-exit v0

    .line 112
    return-void

    .line 111
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_11

    throw v1
.end method

.method public blacklist unregisterActivityWindowInfoChangedListener(Ljava/util/function/BiConsumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiConsumer<",
            "Landroid/os/IBinder;",
            "Landroid/window/ActivityWindowInfo;",
            ">;)V"
        }
    .end annotation

    .line 120
    .local p1, "listener":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Landroid/os/IBinder;Landroid/window/ActivityWindowInfo;>;"
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 121
    return-void

    .line 123
    :cond_7
    iget-object v0, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 124
    :try_start_a
    iget-object v1, p0, Landroid/app/servertransaction/ClientTransactionListenerController;->mActivityWindowInfoChangedListeners:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 125
    monitor-exit v0

    .line 126
    return-void

    .line 125
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_11

    throw v1
.end method
