.class Landroidx/window/extensions/WindowExtensionsImpl;
.super Ljava/lang/Object;
.source "WindowExtensionsImpl.java"

# interfaces
.implements Landroidx/window/extensions/WindowExtensions;


# static fields
.field static final EXTENSIONS_VERSION_CURRENT_PLATFORM:I = 0x6

.field private static final NO_LEVEL_OVERRIDE:I = -0x1

.field private static final TAG:Ljava/lang/String; = "WindowExtensionsImpl"


# instance fields
.field private volatile mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

.field private final mIsActivityEmbeddingEnabled:Z

.field private final mLock:Ljava/lang/Object;

.field private volatile mSplitController:Landroidx/window/extensions/embedding/SplitController;

.field private final mVersion:I

.field private volatile mWindowAreaComponent:Landroidx/window/extensions/area/WindowAreaComponent;

.field private volatile mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mLock:Ljava/lang/Object;

    .line 70
    const/4 v0, 0x6

    iput v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mVersion:I

    .line 74
    invoke-static {}, Landroidx/window/extensions/WindowExtensionsImpl;->isActivityEmbeddingEnabled()Z

    move-result v0

    iput-boolean v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mIsActivityEmbeddingEnabled:Z

    .line 76
    const-string v0, "WindowExtensionsImpl"

    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->generateLogMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void
.end method

.method private generateLogMessage()Ljava/lang/String;
    .registers 5

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initializing Window Extensions, vendor API level=6"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 82
    .local v0, "logBuilder":Ljava/lang/StringBuilder;
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getLevelOverride()I

    move-result v1

    .line 83
    .local v1, "levelOverride":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_17

    .line 84
    const-string v2, ", override to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    :cond_17
    const-string v2, ", activity embedding enabled="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mIsActivityEmbeddingEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private getApplication()Landroid/app/Application;
    .registers 2

    .line 103
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    return-object v0
.end method

.method private getDeviceStateManager()Landroid/hardware/devicestate/DeviceStateManager;
    .registers 3

    .line 108
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-class v1, Landroid/hardware/devicestate/DeviceStateManager;

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/devicestate/DeviceStateManager;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/devicestate/DeviceStateManager;

    return-object v0
.end method

.method private getFoldingFeatureProducer()Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;
    .registers 6

    .line 113
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    if-nez v0, :cond_24

    .line 114
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 115
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    if-nez v1, :cond_1f

    .line 116
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getApplication()Landroid/app/Application;

    move-result-object v1

    .line 117
    .local v1, "context":Landroid/content/Context;
    new-instance v2, Landroidx/window/common/RawFoldingFeatureProducer;

    invoke-direct {v2, v1}, Landroidx/window/common/RawFoldingFeatureProducer;-><init>(Landroid/content/Context;)V

    .line 119
    .local v2, "foldingFeatureProducer":Landroidx/window/common/RawFoldingFeatureProducer;
    new-instance v3, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    .line 121
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getDeviceStateManager()Landroid/hardware/devicestate/DeviceStateManager;

    move-result-object v4

    invoke-direct {v3, v1, v2, v4}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;-><init>(Landroid/content/Context;Landroidx/window/common/RawFoldingFeatureProducer;Landroid/hardware/devicestate/DeviceStateManager;)V

    iput-object v3, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    .line 123
    .end local v1    # "context":Landroid/content/Context;
    .end local v2    # "foldingFeatureProducer":Landroidx/window/common/RawFoldingFeatureProducer;
    :cond_1f
    monitor-exit v0

    goto :goto_24

    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_21

    throw v1

    .line 125
    :cond_24
    :goto_24
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    return-object v0
.end method

.method private getLevelOverride()I
    .registers 3

    .line 98
    const-string v0, "persist.wm.debug.ext_version_override"

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private getWindowLayoutComponentImpl()Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
    .registers 5

    .line 130
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    if-nez v0, :cond_20

    .line 131
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    if-nez v1, :cond_1b

    .line 133
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getApplication()Landroid/app/Application;

    move-result-object v1

    .line 134
    .local v1, "context":Landroid/content/Context;
    nop

    .line 135
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getFoldingFeatureProducer()Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    move-result-object v2

    .line 136
    .local v2, "producer":Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;
    new-instance v3, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-direct {v3, v1, v2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;-><init>(Landroid/content/Context;Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V

    iput-object v3, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    .line 138
    .end local v1    # "context":Landroid/content/Context;
    .end local v2    # "producer":Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;
    :cond_1b
    monitor-exit v0

    goto :goto_20

    :catchall_1d
    move-exception v1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_1d

    throw v1

    .line 140
    :cond_20
    :goto_20
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    return-object v0
.end method

.method static isActivityEmbeddingEnabled()Z
    .registers 2

    .line 209
    sget-boolean v0, Landroid/view/WindowManager;->ACTIVITY_EMBEDDING_GUARD_WITH_ANDROID_15:Z

    if-nez v0, :cond_6

    .line 212
    const/4 v0, 0x1

    return v0

    .line 215
    :cond_6
    const-wide/32 v0, 0x12475a62

    invoke-static {v0, v1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public getActivityEmbeddingComponent()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
    .registers 5

    .line 169
    iget-boolean v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mIsActivityEmbeddingEnabled:Z

    if-nez v0, :cond_6

    .line 170
    const/4 v0, 0x0

    return-object v0

    .line 172
    :cond_6
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    if-nez v0, :cond_25

    .line 173
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 174
    :try_start_d
    iget-object v1, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    if-nez v1, :cond_20

    .line 175
    new-instance v1, Landroidx/window/extensions/embedding/SplitController;

    .line 176
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getWindowLayoutComponentImpl()Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    move-result-object v2

    .line 177
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getFoldingFeatureProducer()Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroidx/window/extensions/embedding/SplitController;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V

    iput-object v1, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    .line 180
    :cond_20
    monitor-exit v0

    goto :goto_25

    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_d .. :try_end_24} :catchall_22

    throw v1

    .line 182
    :cond_25
    :goto_25
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    return-object v0
.end method

.method public getVendorApiLevel()I
    .registers 3

    .line 93
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getLevelOverride()I

    move-result v0

    .line 94
    .local v0, "levelOverride":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    move v1, v0

    goto :goto_a

    :cond_9
    const/4 v1, 0x6

    :goto_a
    return v1
.end method

.method public getWindowAreaComponent()Landroidx/window/extensions/area/WindowAreaComponent;
    .registers 4

    .line 196
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowAreaComponent:Landroidx/window/extensions/area/WindowAreaComponent;

    if-nez v0, :cond_1b

    .line 197
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 198
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowAreaComponent:Landroidx/window/extensions/area/WindowAreaComponent;

    if-nez v1, :cond_16

    .line 199
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getApplication()Landroid/app/Application;

    move-result-object v1

    .line 200
    .local v1, "context":Landroid/content/Context;
    new-instance v2, Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-direct {v2, v1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowAreaComponent:Landroidx/window/extensions/area/WindowAreaComponent;

    .line 202
    .end local v1    # "context":Landroid/content/Context;
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw v1

    .line 204
    :cond_1b
    :goto_1b
    iget-object v0, p0, Landroidx/window/extensions/WindowExtensionsImpl;->mWindowAreaComponent:Landroidx/window/extensions/area/WindowAreaComponent;

    return-object v0
.end method

.method public getWindowLayoutComponent()Landroidx/window/extensions/layout/WindowLayoutComponent;
    .registers 2

    .line 154
    invoke-direct {p0}, Landroidx/window/extensions/WindowExtensionsImpl;->getWindowLayoutComponentImpl()Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    move-result-object v0

    return-object v0
.end method
