.class public Landroidx/window/extensions/area/WindowAreaComponentImpl;
.super Ljava/lang/Object;
.source "WindowAreaComponentImpl.java"

# interfaces
.implements Landroidx/window/extensions/area/WindowAreaComponent;
.implements Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;
    }
.end annotation


# static fields
.field private static final INVALID_DISPLAY_ADDRESS:I = -0x1


# instance fields
.field private final mConcurrentDisplayState:I

.field private mCurrentDeviceState:I

.field private mCurrentSupportedDeviceStates:[I

.field private final mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

.field private final mDisplayManager:Landroid/hardware/display/DisplayManager;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mFoldedDeviceStates:[I

.field private mLastReportedRearDisplayPresentationStatus:I

.field private final mLock:Ljava/lang/Object;

.field private mRearDisplayAddress:J

.field private mRearDisplayMetrics:Landroid/util/DisplayMetrics;

.field private mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

.field private final mRearDisplayPresentationStatusListeners:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/area/ExtensionWindowAreaStatus;",
            ">;>;"
        }
    .end annotation
.end field

.field private mRearDisplaySessionStatus:I

.field private final mRearDisplayState:I

.field private mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

.field private final mRearDisplayStatusListeners:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$18rsMB7OiMUy-lOqFPdMUSrqhuA(Landroidx/window/extensions/area/WindowAreaComponentImpl;Landroidx/window/extensions/core/util/function/Consumer;Ljava/lang/Integer;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->lambda$startRearDisplayPresentationSession$0(Landroidx/window/extensions/core/util/function/Consumer;Ljava/lang/Integer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Landroidx/window/extensions/area/WindowAreaComponentImpl;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRearDisplaySessionStatus(Landroidx/window/extensions/area/WindowAreaComponentImpl;)I
    .registers 1

    iget p0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplaySessionStatus:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRearDisplayStateRequest(Landroidx/window/extensions/area/WindowAreaComponentImpl;)Landroid/hardware/devicestate/DeviceStateRequest;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmRearDisplaySessionStatus(Landroidx/window/extensions/area/WindowAreaComponentImpl;I)V
    .registers 2

    iput p1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplaySessionStatus:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRearDisplayStateRequest(Landroidx/window/extensions/area/WindowAreaComponentImpl;Landroid/hardware/devicestate/DeviceStateRequest;)V
    .registers 2

    iput-object p1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    .line 70
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStatusListeners:Landroid/util/ArraySet;

    .line 72
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationStatusListeners:Landroid/util/ArraySet;

    .line 79
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayAddress:J

    .line 80
    const/4 v0, 0x0

    iput v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplaySessionStatus:I

    .line 83
    const/4 v0, -0x1

    iput v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentDeviceState:I

    .line 102
    const-class v0, Landroid/hardware/devicestate/DeviceStateManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/devicestate/DeviceStateManager;

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    .line 103
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    .line 104
    invoke-virtual {p1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mExecutor:Ljava/util/concurrent/Executor;

    .line 107
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    .line 108
    invoke-virtual {v0}, Landroid/hardware/devicestate/DeviceStateManager;->getSupportedDeviceStates()Ljava/util/List;

    move-result-object v0

    .line 107
    invoke-direct {p0, v0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getSupportedStateIdentifiers(Ljava/util/List;)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentSupportedDeviceStates:[I

    .line 109
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1070079

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mFoldedDeviceStates:[I

    .line 113
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e006d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayState:I

    .line 116
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e006c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mConcurrentDisplayState:I

    .line 119
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/devicestate/DeviceStateManager;->registerCallback(Ljava/util/concurrent/Executor;Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;)V

    .line 120
    invoke-direct {p0, p1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getRearDisplayAddress(Landroid/content/Context;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayAddress:J

    .line 121
    return-void
.end method

.method private getCurrentRearDisplayModeStatus()I
    .registers 3

    .line 476
    iget v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayState:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    .line 477
    const/4 v0, 0x0

    return v0

    .line 480
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentSupportedDeviceStates:[I

    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayState:I

    invoke-static {v0, v1}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v0

    if-nez v0, :cond_13

    .line 481
    const/4 v0, 0x1

    return v0

    .line 484
    :cond_13
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->isRearDisplayActive()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 485
    const/4 v0, 0x3

    return v0

    .line 488
    :cond_1b
    const/4 v0, 0x2

    return v0
.end method

.method private getCurrentRearDisplayPresentationModeStatus()I
    .registers 3

    .line 525
    iget v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mConcurrentDisplayState:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    .line 526
    const/4 v0, 0x0

    return v0

    .line 529
    :cond_7
    iget v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentDeviceState:I

    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mConcurrentDisplayState:I

    if-ne v0, v1, :cond_f

    .line 530
    const/4 v0, 0x3

    return v0

    .line 533
    :cond_f
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentSupportedDeviceStates:[I

    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mConcurrentDisplayState:I

    invoke-static {v0, v1}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 534
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->isDeviceFolded()Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_22

    .line 537
    :cond_20
    const/4 v0, 0x2

    return v0

    .line 535
    :cond_22
    :goto_22
    const/4 v0, 0x1

    return v0
.end method

.method private getLastReportedRearDisplayPresentationStatus()I
    .registers 2

    .line 569
    iget v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLastReportedRearDisplayPresentationStatus:I

    return v0
.end method

.method private getRearDisplayAddress(Landroid/content/Context;)J
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 561
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10402a5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 563
    .local v0, "address":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    const-wide/16 v1, -0x1

    goto :goto_18

    :cond_14
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    :goto_18
    return-wide v1
.end method

.method private getSupportedStateIdentifiers(Ljava/util/List;)[I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/devicestate/DeviceState;",
            ">;)[I"
        }
    .end annotation

    .line 493
    .local p1, "states":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/devicestate/DeviceState;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 494
    .local v0, "identifiers":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 495
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/devicestate/DeviceState;

    invoke-virtual {v2}, Landroid/hardware/devicestate/DeviceState;->getIdentifier()I

    move-result v2

    aput v2, v0, v1

    .line 494
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 497
    .end local v1    # "i":I
    :cond_1c
    return-object v0
.end method

.method private isDeviceFolded()Z
    .registers 3

    .line 542
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mFoldedDeviceStates:[I

    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentDeviceState:I

    invoke-static {v0, v1}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v0

    return v0
.end method

.method private isRearDisplayActive()Z
    .registers 3

    .line 508
    iget v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentDeviceState:I

    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayState:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private synthetic lambda$startRearDisplayPresentationSession$0(Landroidx/window/extensions/core/util/function/Consumer;Ljava/lang/Integer;)V
    .registers 6
    .param p1, "consumer"    # Landroidx/window/extensions/core/util/function/Consumer;
    .param p2, "stateStatus"    # Ljava/lang/Integer;

    .line 380
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 381
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_1b

    .line 386
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getLastReportedRearDisplayPresentationStatus()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_18

    .line 388
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 390
    :cond_18
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    .line 392
    :cond_1b
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLastReportedRearDisplayPresentationStatus:I

    .line 393
    invoke-interface {p1, p2}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 394
    monitor-exit v0

    .line 395
    return-void

    .line 394
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_26

    throw v1
.end method

.method static rotateRearDisplayMetricsIfNeeded(IILandroid/util/DisplayMetrics;)V
    .registers 7
    .param p0, "defaultDisplayRotation"    # I
    .param p1, "rearDisplayRotation"    # I
    .param p2, "inOutMetrics"    # Landroid/util/DisplayMetrics;

    .line 579
    if-eqz p1, :cond_3

    .line 580
    return-void

    .line 584
    :cond_3
    if-eqz p0, :cond_1a

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    goto :goto_1a

    .line 589
    :cond_9
    iget v0, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 590
    .local v0, "heightPixels":I
    iget v1, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 591
    .local v1, "widthPixels":I
    iput v0, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 592
    iput v1, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 594
    iget v2, p2, Landroid/util/DisplayMetrics;->noncompatHeightPixels:I

    .line 595
    .local v2, "noncompatHeightPixels":I
    iget v3, p2, Landroid/util/DisplayMetrics;->noncompatWidthPixels:I

    .line 596
    .local v3, "noncompatWidthPixels":I
    iput v2, p2, Landroid/util/DisplayMetrics;->noncompatWidthPixels:I

    .line 597
    iput v3, p2, Landroid/util/DisplayMetrics;->noncompatHeightPixels:I

    .line 598
    return-void

    .line 586
    .end local v0    # "heightPixels":I
    .end local v1    # "widthPixels":I
    .end local v2    # "noncompatHeightPixels":I
    .end local v3    # "noncompatWidthPixels":I
    :cond_1a
    :goto_1a
    return-void
.end method

.method private updateRearDisplayPresentationStatusListeners(I)V
    .registers 6
    .param p1, "windowAreaStatus"    # I

    .line 548
    iget v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mConcurrentDisplayState:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 549
    return-void

    .line 551
    :cond_6
    new-instance v0, Landroidx/window/extensions/area/RearDisplayPresentationStatus;

    .line 552
    invoke-virtual {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getRearDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroidx/window/extensions/area/RearDisplayPresentationStatus;-><init>(ILandroid/util/DisplayMetrics;)V

    .line 553
    .local v0, "consumerValue":Landroidx/window/extensions/area/RearDisplayPresentationStatus;
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 554
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_13
    :try_start_13
    iget-object v3, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->size()I

    move-result v3

    if-ge v2, v3, :cond_29

    .line 555
    iget-object v3, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v3, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/core/util/function/Consumer;

    invoke-interface {v3, v0}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 554
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 557
    .end local v2    # "i":I
    :cond_29
    monitor-exit v1

    .line 558
    return-void

    .line 557
    :catchall_2b
    move-exception v2

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_13 .. :try_end_2d} :catchall_2b

    throw v2
.end method

.method private updateRearDisplayStatusListeners(I)V
    .registers 6
    .param p1, "windowAreaStatus"    # I

    .line 513
    iget v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayState:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 514
    return-void

    .line 516
    :cond_6
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 517
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    :try_start_a
    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v2

    if-ge v1, v2, :cond_24

    .line 518
    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/core/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 517
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 520
    .end local v1    # "i":I
    :cond_24
    monitor-exit v0

    .line 521
    return-void

    .line 520
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_a .. :try_end_28} :catchall_26

    throw v1
.end method


# virtual methods
.method public addRearDisplayPresentationStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/area/ExtensionWindowAreaStatus;",
            ">;)V"
        }
    .end annotation

    .line 311
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/area/ExtensionWindowAreaStatus;>;"
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 312
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 315
    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentDeviceState:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    .line 316
    monitor-exit v0

    return-void

    .line 318
    :cond_f
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getCurrentRearDisplayPresentationModeStatus()I

    move-result v1

    .line 319
    .local v1, "currentStatus":I
    if-nez v1, :cond_1b

    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    goto :goto_1f

    .line 320
    :cond_1b
    invoke-virtual {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getRearDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    :goto_1f
    nop

    .line 321
    .local v2, "metrics":Landroid/util/DisplayMetrics;
    new-instance v3, Landroidx/window/extensions/area/RearDisplayPresentationStatus;

    invoke-direct {v3, v1, v2}, Landroidx/window/extensions/area/RearDisplayPresentationStatus;-><init>(ILandroid/util/DisplayMetrics;)V

    invoke-interface {p1, v3}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 323
    .end local v1    # "currentStatus":I
    .end local v2    # "metrics":Landroid/util/DisplayMetrics;
    monitor-exit v0

    .line 324
    return-void

    .line 323
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    throw v1
.end method

.method public addRearDisplayStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 146
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 147
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 150
    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentDeviceState:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    .line 151
    monitor-exit v0

    return-void

    .line 153
    :cond_f
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getCurrentRearDisplayModeStatus()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 154
    monitor-exit v0

    .line 155
    return-void

    .line 154
    :catchall_1c
    move-exception v1

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw v1
.end method

.method public endRearDisplayPresentationSession()V
    .registers 3

    .line 433
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 434
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    if-eqz v1, :cond_c

    .line 435
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    invoke-virtual {v1}, Landroid/hardware/devicestate/DeviceStateManager;->cancelStateRequest()V

    .line 437
    :cond_c
    monitor-exit v0

    .line 438
    return-void

    .line 437
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public endRearDisplaySession()V
    .registers 3

    .line 216
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 217
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

    if-nez v1, :cond_d

    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->isRearDisplayActive()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 218
    :cond_d
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

    .line 219
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    invoke-virtual {v1}, Landroid/hardware/devicestate/DeviceStateManager;->cancelStateRequest()V

    .line 221
    :cond_15
    monitor-exit v0

    .line 222
    return-void

    .line 221
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public getRearDisplayMetrics()Landroid/util/DisplayMetrics;
    .registers 9

    .line 237
    const/4 v0, 0x0

    .line 241
    .local v0, "rearDisplayMetrics":Landroid/util/DisplayMetrics;
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    const-string v2, "android.hardware.display.category.ALL_INCLUDING_DISABLED"

    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object v1

    .line 245
    .local v1, "displays":[Landroid/view/Display;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    array-length v3, v1

    if-ge v2, v3, :cond_48

    .line 246
    aget-object v3, v1, v2

    .line 247
    invoke-virtual {v3}, Landroid/view/Display;->getAddress()Landroid/view/DisplayAddress;

    move-result-object v3

    check-cast v3, Landroid/view/DisplayAddress$Physical;

    .line 248
    .local v3, "address":Landroid/view/DisplayAddress$Physical;
    if-eqz v3, :cond_45

    iget-wide v4, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayAddress:J

    invoke-virtual {v3}, Landroid/view/DisplayAddress$Physical;->getPhysicalDisplayId()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_45

    .line 249
    new-instance v4, Landroid/util/DisplayMetrics;

    invoke-direct {v4}, Landroid/util/DisplayMetrics;-><init>()V

    move-object v0, v4

    .line 250
    aget-object v4, v1, v2

    .line 254
    .local v4, "rearDisplay":Landroid/view/Display;
    invoke-virtual {v4, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 258
    invoke-virtual {v4}, Landroid/view/Display;->getDisplayId()I

    move-result v5

    if-eqz v5, :cond_48

    .line 259
    iget-object v5, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    .line 260
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v5

    .line 261
    .local v5, "defaultDisplay":Landroid/view/Display;
    invoke-virtual {v5}, Landroid/view/Display;->getRotation()I

    move-result v6

    .line 262
    invoke-virtual {v4}, Landroid/view/Display;->getRotation()I

    move-result v7

    .line 261
    invoke-static {v6, v7, v0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->rotateRearDisplayMetricsIfNeeded(IILandroid/util/DisplayMetrics;)V

    .line 263
    .end local v5    # "defaultDisplay":Landroid/view/Display;
    goto :goto_48

    .line 245
    .end local v3    # "address":Landroid/view/DisplayAddress$Physical;
    .end local v4    # "rearDisplay":Landroid/view/Display;
    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 268
    .end local v2    # "i":I
    :cond_48
    :goto_48
    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 270
    if-eqz v0, :cond_4f

    .line 271
    :try_start_4d
    iput-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayMetrics:Landroid/util/DisplayMetrics;

    .line 274
    :cond_4f
    iget-object v3, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayMetrics:Landroid/util/DisplayMetrics;

    new-instance v4, Landroidx/window/extensions/area/WindowAreaComponentImpl$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Landroidx/window/extensions/area/WindowAreaComponentImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v3, v4}, Ljava/util/Objects;->requireNonNullElseGet(Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/DisplayMetrics;

    monitor-exit v2

    return-object v3

    .line 275
    :catchall_5e
    move-exception v3

    monitor-exit v2
    :try_end_60
    .catchall {:try_start_4d .. :try_end_60} :catchall_5e

    throw v3
.end method

.method public getRearDisplayPresentation()Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;
    .registers 4

    .line 443
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 444
    const/4 v1, 0x0

    .line 445
    .local v1, "presentation":Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;
    :try_start_4
    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    if-eqz v2, :cond_f

    .line 446
    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    invoke-virtual {v2}, Landroidx/window/extensions/area/RearDisplayPresentationController;->getWindowAreaPresentation()Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;

    move-result-object v2

    move-object v1, v2

    .line 448
    :cond_f
    monitor-exit v0

    return-object v1

    .line 449
    .end local v1    # "presentation":Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public onDeviceStateChanged(Landroid/hardware/devicestate/DeviceState;)V
    .registers 4
    .param p1, "state"    # Landroid/hardware/devicestate/DeviceState;

    .line 465
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 467
    :try_start_3
    invoke-virtual {p1}, Landroid/hardware/devicestate/DeviceState;->getIdentifier()I

    move-result v1

    iput v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentDeviceState:I

    .line 468
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getCurrentRearDisplayModeStatus()I

    move-result v1

    invoke-direct {p0, v1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->updateRearDisplayStatusListeners(I)V

    .line 469
    nop

    .line 470
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getCurrentRearDisplayPresentationModeStatus()I

    move-result v1

    .line 469
    invoke-direct {p0, v1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->updateRearDisplayPresentationStatusListeners(I)V

    .line 471
    monitor-exit v0

    .line 472
    return-void

    .line 471
    :catchall_1a
    move-exception v1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public onSupportedStatesChanged(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/devicestate/DeviceState;",
            ">;)V"
        }
    .end annotation

    .line 454
    .local p1, "supportedStates":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/devicestate/DeviceState;>;"
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 456
    :try_start_3
    invoke-direct {p0, p1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getSupportedStateIdentifiers(Ljava/util/List;)[I

    move-result-object v1

    iput-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mCurrentSupportedDeviceStates:[I

    .line 457
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getCurrentRearDisplayModeStatus()I

    move-result v1

    invoke-direct {p0, v1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->updateRearDisplayStatusListeners(I)V

    .line 458
    nop

    .line 459
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getCurrentRearDisplayPresentationModeStatus()I

    move-result v1

    .line 458
    invoke-direct {p0, v1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->updateRearDisplayPresentationStatusListeners(I)V

    .line 460
    monitor-exit v0

    .line 461
    return-void

    .line 460
    :catchall_1a
    move-exception v1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public removeRearDisplayPresentationStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/area/ExtensionWindowAreaStatus;",
            ">;)V"
        }
    .end annotation

    .line 333
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/area/ExtensionWindowAreaStatus;>;"
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 334
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 335
    monitor-exit v0

    .line 336
    return-void

    .line 335
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public removeRearDisplayStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 164
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 165
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStatusListeners:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 166
    monitor-exit v0

    .line 167
    return-void

    .line 166
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public startRearDisplayPresentationSession(Landroid/app/Activity;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 8
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 364
    .local p2, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 365
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    if-nez v1, :cond_43

    .line 371
    invoke-direct {p0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->getCurrentRearDisplayPresentationModeStatus()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3b

    .line 378
    new-instance v1, Landroidx/window/extensions/area/RearDisplayPresentationController;

    new-instance v2, Landroidx/window/extensions/area/WindowAreaComponentImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p2}, Landroidx/window/extensions/area/WindowAreaComponentImpl$$ExternalSyntheticLambda1;-><init>(Landroidx/window/extensions/area/WindowAreaComponentImpl;Landroidx/window/extensions/core/util/function/Consumer;)V

    invoke-direct {v1, p1, v2}, Landroidx/window/extensions/area/RearDisplayPresentationController;-><init>(Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;)V

    iput-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    .line 396
    new-instance v1, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    invoke-direct {v1, p1, v2}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;-><init>(Landroid/content/Context;Landroidx/window/extensions/area/RearDisplayPresentationController;)V

    .line 399
    .local v1, "deviceStateCallback":Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;
    iget v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mConcurrentDisplayState:I

    invoke-static {v2}, Landroid/hardware/devicestate/DeviceStateRequest;->newBuilder(I)Landroid/hardware/devicestate/DeviceStateRequest$Builder;

    move-result-object v2

    .line 400
    invoke-virtual {v2}, Landroid/hardware/devicestate/DeviceStateRequest$Builder;->build()Landroid/hardware/devicestate/DeviceStateRequest;

    move-result-object v2
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_4b

    .line 403
    .local v2, "concurrentDisplayStateRequest":Landroid/hardware/devicestate/DeviceStateRequest;
    :try_start_2b
    iget-object v3, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    iget-object v4, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {v3, v2, v4, v1}, Landroid/hardware/devicestate/DeviceStateManager;->requestState(Landroid/hardware/devicestate/DeviceStateRequest;Ljava/util/concurrent/Executor;Landroid/hardware/devicestate/DeviceStateRequest$Callback;)V
    :try_end_32
    .catch Ljava/lang/SecurityException; {:try_start_2b .. :try_end_32} :catch_35
    .catchall {:try_start_2b .. :try_end_32} :catchall_4b

    .line 416
    nop

    .line 417
    .end local v1    # "deviceStateCallback":Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;
    .end local v2    # "concurrentDisplayStateRequest":Landroid/hardware/devicestate/DeviceStateRequest;
    :try_start_33
    monitor-exit v0

    .line 418
    return-void

    .line 408
    .restart local v1    # "deviceStateCallback":Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;
    .restart local v2    # "concurrentDisplayStateRequest":Landroid/hardware/devicestate/DeviceStateRequest;
    :catch_35
    move-exception v3

    .line 414
    .local v3, "e":Ljava/lang/SecurityException;
    const/4 v4, 0x0

    iput-object v4, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    .line 415
    nop

    .end local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .end local p1    # "activity":Landroid/app/Activity;
    .end local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    throw v3

    .line 373
    .end local v1    # "deviceStateCallback":Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;
    .end local v2    # "concurrentDisplayStateRequest":Landroid/hardware/devicestate/DeviceStateRequest;
    .end local v3    # "e":Ljava/lang/SecurityException;
    .restart local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .restart local p1    # "activity":Landroid/app/Activity;
    .restart local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unable to start new rear display presentation session as the feature is is not currently available"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .end local p1    # "activity":Landroid/app/Activity;
    .end local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    throw v1

    .line 367
    .restart local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .restart local p1    # "activity":Landroid/app/Activity;
    .restart local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    :cond_43
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unable to start new rear display presentation session as one is already active"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .end local p1    # "activity":Landroid/app/Activity;
    .end local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    throw v1

    .line 417
    .restart local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .restart local p1    # "activity":Landroid/app/Activity;
    .restart local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    :catchall_4b
    move-exception v1

    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_33 .. :try_end_4d} :catchall_4b

    throw v1
.end method

.method public startRearDisplaySession(Landroid/app/Activity;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 8
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 193
    .local p2, "rearDisplaySessionCallback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 194
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

    if-nez v1, :cond_23

    .line 199
    iget v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayState:I

    invoke-static {v1}, Landroid/hardware/devicestate/DeviceStateRequest;->newBuilder(I)Landroid/hardware/devicestate/DeviceStateRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/hardware/devicestate/DeviceStateRequest$Builder;->build()Landroid/hardware/devicestate/DeviceStateRequest;

    move-result-object v1

    iput-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

    .line 200
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mDeviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mRearDisplayStateRequest:Landroid/hardware/devicestate/DeviceStateRequest;

    iget-object v3, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v4, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;

    invoke-direct {v4, p0, p2}, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;-><init>(Landroidx/window/extensions/area/WindowAreaComponentImpl;Landroidx/window/extensions/core/util/function/Consumer;)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/hardware/devicestate/DeviceStateManager;->requestState(Landroid/hardware/devicestate/DeviceStateRequest;Ljava/util/concurrent/Executor;Landroid/hardware/devicestate/DeviceStateRequest$Callback;)V

    .line 205
    monitor-exit v0

    .line 206
    return-void

    .line 196
    :cond_23
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unable to start new rear display session as one is already active"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .end local p1    # "activity":Landroid/app/Activity;
    .end local p2    # "rearDisplaySessionCallback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    throw v1

    .line 205
    .restart local p0    # "this":Landroidx/window/extensions/area/WindowAreaComponentImpl;
    .restart local p1    # "activity":Landroid/app/Activity;
    .restart local p2    # "rearDisplaySessionCallback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2b

    throw v1
.end method
