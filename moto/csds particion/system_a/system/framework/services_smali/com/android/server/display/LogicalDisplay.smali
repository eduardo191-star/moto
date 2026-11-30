.class final Lcom/android/server/display/LogicalDisplay;
.super Ljava/lang/Object;
.source "LogicalDisplay.java"


# static fields
.field private static final BLANK_LAYER_STACK:I = -0x1

.field private static final EMPTY_DISPLAY_INFO:Landroid/view/DisplayInfo;

.field private static final TAG:Ljava/lang/String; = "LogicalDisplay"


# instance fields
.field private mAlwaysRotateDisplayDeviceEnabled:Z

.field private final mBaseDisplayInfo:Landroid/view/DisplayInfo;

.field private mDesiredDisplayModeSpecs:Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

.field private mDevicePosition:I

.field private mDirty:Z

.field private mDisplayGroupId:I

.field private mDisplayGroupName:Ljava/lang/String;

.field private final mDisplayId:I

.field private mDisplayOffloadSession:Lcom/android/server/display/DisplayOffloadSessionImpl;

.field private mDisplayOffsetX:I

.field private mDisplayOffsetY:I

.field private final mDisplayPosition:Landroid/graphics/Point;

.field private mDisplayScalingDisabled:Z

.field private mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

.field private mHasContent:Z

.field private final mInfo:Lcom/android/server/display/DisplayInfoProxy;

.field private final mIsAnisotropyCorrectionEnabled:Z

.field private mIsEnabled:Z

.field private mIsInTransition:Z

.field private final mLayerStack:I

.field private mLayoutLimitedRefreshRate:Landroid/view/SurfaceControl$RefreshRateRange;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mLeadDisplayId:I

.field private mOverrideDisplayInfo:Landroid/view/DisplayInfo;

.field private mPendingFrameRateOverrideUids:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mPowerThrottlingDataId:Ljava/lang/String;

.field private mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

.field private mPrimaryDisplayDeviceInfo:Lcom/android/server/display/DisplayDeviceInfo;

.field private mRequestedColorMode:I

.field private mRequestedMinimalPostProcessing:Z

.field private final mTempDisplayRect:Landroid/graphics/Rect;

.field private final mTempFrameRateOverride:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final mTempLayerStackRect:Landroid/graphics/Rect;

.field private mThermalBrightnessThrottlingDataId:Ljava/lang/String;

.field private mThermalRefreshRateThrottling:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/SurfaceControl$RefreshRateRange;",
            ">;"
        }
    .end annotation
.end field

.field private mUserDisabledHdrTypes:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 78
    new-instance v0, Landroid/view/DisplayInfo;

    invoke-direct {v0}, Landroid/view/DisplayInfo;-><init>()V

    sput-object v0, Lcom/android/server/display/LogicalDisplay;->EMPTY_DISPLAY_INFO:Landroid/view/DisplayInfo;

    return-void
.end method

.method constructor <init>(IILcom/android/server/display/DisplayDevice;)V
    .registers 10
    .param p1, "displayId"    # I
    .param p2, "layerStack"    # I
    .param p3, "primaryDisplayDevice"    # Lcom/android/server/display/DisplayDevice;

    .line 231
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/display/LogicalDisplay;-><init>(IILcom/android/server/display/DisplayDevice;ZZ)V

    .line 232
    return-void
.end method

.method constructor <init>(IILcom/android/server/display/DisplayDevice;ZZ)V
    .registers 9
    .param p1, "displayId"    # I
    .param p2, "layerStack"    # I
    .param p3, "primaryDisplayDevice"    # Lcom/android/server/display/DisplayDevice;
    .param p4, "isAnisotropyCorrectionEnabled"    # Z
    .param p5, "isAlwaysRotateDisplayDeviceEnabled"    # Z

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance v0, Landroid/view/DisplayInfo;

    invoke-direct {v0}, Landroid/view/DisplayInfo;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    .line 88
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/display/LogicalDisplay;->mLeadDisplayId:I

    .line 90
    iput v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayGroupId:I

    .line 104
    new-instance v1, Lcom/android/server/display/DisplayInfoProxy;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/server/display/DisplayInfoProxy;-><init>(Landroid/view/DisplayInfo;)V

    iput-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    .line 117
    const/4 v1, 0x0

    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mUserDisabledHdrTypes:[I

    .line 119
    new-instance v2, Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    invoke-direct {v2}, Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;-><init>()V

    iput-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mDesiredDisplayModeSpecs:Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    .line 129
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    iput-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayPosition:Landroid/graphics/Point;

    .line 140
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mTempLayerStackRect:Landroid/graphics/Rect;

    .line 141
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    .line 176
    iput v0, p0, Lcom/android/server/display/LogicalDisplay;->mDevicePosition:I

    .line 180
    iput-boolean v1, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 203
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mThermalRefreshRateThrottling:Landroid/util/SparseArray;

    .line 236
    iput p1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayId:I

    .line 237
    iput p2, p0, Lcom/android/server/display/LogicalDisplay;->mLayerStack:I

    .line 238
    iput-object p3, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 239
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPendingFrameRateOverrideUids:Landroid/util/ArraySet;

    .line 240
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    .line 241
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mIsEnabled:Z

    .line 242
    iput-boolean v1, p0, Lcom/android/server/display/LogicalDisplay;->mIsInTransition:Z

    .line 243
    const-string v0, "default"

    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 244
    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPowerThrottlingDataId:Ljava/lang/String;

    .line 245
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    iput-object v1, v0, Landroid/view/DisplayInfo;->thermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 246
    iput-boolean p4, p0, Lcom/android/server/display/LogicalDisplay;->mIsAnisotropyCorrectionEnabled:Z

    .line 247
    iput-boolean p5, p0, Lcom/android/server/display/LogicalDisplay;->mAlwaysRotateDisplayDeviceEnabled:Z

    .line 248
    return-void
.end method

.method private static getMaskingInsets(Lcom/android/server/display/DisplayDeviceInfo;)Landroid/graphics/Rect;
    .registers 3
    .param p0, "deviceInfo"    # Lcom/android/server/display/DisplayDeviceInfo;

    .line 614
    iget v0, p0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 615
    .local v0, "maskCutout":Z
    :goto_9
    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/android/server/display/DisplayDeviceInfo;->displayCutout:Landroid/view/DisplayCutout;

    if-eqz v1, :cond_16

    .line 617
    iget-object v1, p0, Lcom/android/server/display/DisplayDeviceInfo;->displayCutout:Landroid/view/DisplayCutout;

    invoke-virtual {v1}, Landroid/view/DisplayCutout;->getSafeInsets()Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    .line 619
    :cond_16
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    return-object v1
.end method

.method private updateFrameRateOverrides(Lcom/android/server/display/DisplayDeviceInfo;)V
    .registers 10
    .param p1, "deviceInfo"    # Lcom/android/server/display/DisplayDeviceInfo;

    .line 573
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 574
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 576
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    array-length v2, v0

    move v3, v1

    :goto_e
    nop

    if-ge v3, v2, :cond_23

    aget-object v4, v0, v3

    .line 577
    .local v4, "frameRateOverride":Landroid/view/DisplayEventReceiver$FrameRateOverride;
    iget-object v5, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    iget v6, v4, Landroid/view/DisplayEventReceiver$FrameRateOverride;->uid:I

    iget v7, v4, Landroid/view/DisplayEventReceiver$FrameRateOverride;->frameRateHz:F

    .line 578
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 577
    invoke-virtual {v5, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 576
    .end local v4    # "frameRateOverride":Landroid/view/DisplayEventReceiver$FrameRateOverride;
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 581
    :cond_23
    iget-object v0, p1, Lcom/android/server/display/DisplayDeviceInfo;->frameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    .line 582
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    if-eqz v0, :cond_69

    .line 584
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    array-length v2, v0

    :goto_2e
    nop

    if-ge v1, v2, :cond_69

    aget-object v3, v0, v1

    .line 585
    .local v3, "frameRateOverride":Landroid/view/DisplayEventReceiver$FrameRateOverride;
    iget-object v4, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    iget v5, v3, Landroid/view/DisplayEventReceiver$FrameRateOverride;->uid:I

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    .line 586
    .local v4, "refreshRate":F
    cmpl-float v5, v4, v6

    if-eqz v5, :cond_50

    iget v5, v3, Landroid/view/DisplayEventReceiver$FrameRateOverride;->frameRateHz:F

    cmpl-float v5, v5, v4

    if-eqz v5, :cond_51

    :cond_50
    goto :goto_59

    .line 590
    :cond_51
    iget-object v5, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    iget v6, v3, Landroid/view/DisplayEventReceiver$FrameRateOverride;->uid:I

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->delete(I)V

    goto :goto_66

    .line 587
    :goto_59
    iget-object v5, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    iget v6, v3, Landroid/view/DisplayEventReceiver$FrameRateOverride;->uid:I

    iget v7, v3, Landroid/view/DisplayEventReceiver$FrameRateOverride;->frameRateHz:F

    .line 588
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 587
    invoke-virtual {v5, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 584
    .end local v3    # "frameRateOverride":Landroid/view/DisplayEventReceiver$FrameRateOverride;
    .end local v4    # "refreshRate":F
    :goto_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_2e

    .line 594
    :cond_69
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6a
    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_84

    .line 595
    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mPendingFrameRateOverrideUids:Landroid/util/ArraySet;

    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mTempFrameRateOverride:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 594
    add-int/lit8 v0, v0, 0x1

    goto :goto_6a

    :cond_84
    nop

    .line 597
    .end local v0    # "i":I
    return-void
.end method


# virtual methods
.method public clearPendingFrameRateOverrideUids()V
    .registers 2

    .line 313
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPendingFrameRateOverrideUids:Landroid/util/ArraySet;

    .line 314
    return-void
.end method

.method public configureDisplayLocked(Landroid/view/SurfaceControl$Transaction;Lcom/android/server/display/DisplayDevice;Z)V
    .registers 24
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "device"    # Lcom/android/server/display/DisplayDevice;
    .param p3, "isBlanked"    # Z

    .line 654
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz p3, :cond_a

    const/4 v3, -0x1

    goto :goto_c

    :cond_a
    iget v3, v0, Lcom/android/server/display/LogicalDisplay;->mLayerStack:I

    :goto_c
    iget v4, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayId:I

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/server/display/DisplayDevice;->setLayerStackLocked(Landroid/view/SurfaceControl$Transaction;II)V

    .line 658
    nop

    .line 659
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/LogicalDisplay;->isEnabledLocked()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_24

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v3

    iget v3, v3, Lcom/android/server/display/DisplayDeviceInfo;->touch:I

    if-eqz v3, :cond_24

    .line 660
    move v3, v4

    goto :goto_25

    .line 661
    :cond_24
    move v3, v5

    .line 658
    :goto_25
    invoke-virtual {v2, v1, v3}, Lcom/android/server/display/DisplayDevice;->setDisplayFlagsLocked(Landroid/view/SurfaceControl$Transaction;I)V

    .line 664
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    if-ne v2, v3, :cond_37

    .line 665
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mDesiredDisplayModeSpecs:Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    invoke-virtual {v2, v3}, Lcom/android/server/display/DisplayDevice;->setDesiredDisplayModeSpecsLocked(Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;)V

    .line 666
    iget v3, v0, Lcom/android/server/display/LogicalDisplay;->mRequestedColorMode:I

    invoke-virtual {v2, v3}, Lcom/android/server/display/DisplayDevice;->setRequestedColorModeLocked(I)V

    goto :goto_42

    .line 669
    :cond_37
    new-instance v3, Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    invoke-direct {v3}, Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;-><init>()V

    invoke-virtual {v2, v3}, Lcom/android/server/display/DisplayDevice;->setDesiredDisplayModeSpecsLocked(Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;)V

    .line 671
    invoke-virtual {v2, v5}, Lcom/android/server/display/DisplayDevice;->setRequestedColorModeLocked(I)V

    .line 674
    :goto_42
    iget-boolean v3, v0, Lcom/android/server/display/LogicalDisplay;->mRequestedMinimalPostProcessing:Z

    invoke-virtual {v2, v3}, Lcom/android/server/display/DisplayDevice;->setAutoLowLatencyModeLocked(Z)V

    .line 675
    iget-boolean v3, v0, Lcom/android/server/display/LogicalDisplay;->mRequestedMinimalPostProcessing:Z

    invoke-virtual {v2, v3}, Lcom/android/server/display/DisplayDevice;->setGameContentTypeLocked(Z)V

    .line 678
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/LogicalDisplay;->getDisplayInfoLocked()Landroid/view/DisplayInfo;

    move-result-object v3

    .line 679
    .local v3, "displayInfo":Landroid/view/DisplayInfo;
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v6

    .line 684
    .local v6, "displayDeviceInfo":Lcom/android/server/display/DisplayDeviceInfo;
    iget-object v7, v0, Lcom/android/server/display/LogicalDisplay;->mTempLayerStackRect:Landroid/graphics/Rect;

    iget v8, v3, Landroid/view/DisplayInfo;->logicalWidth:I

    iget v9, v3, Landroid/view/DisplayInfo;->logicalHeight:I

    invoke-virtual {v7, v5, v5, v8, v9}, Landroid/graphics/Rect;->set(IIII)V

    .line 689
    const/4 v7, 0x0

    .line 694
    .local v7, "orientation":I
    iget v8, v6, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    const/4 v9, 0x2

    and-int/2addr v8, v9

    if-nez v8, :cond_68

    iget-boolean v8, v0, Lcom/android/server/display/LogicalDisplay;->mAlwaysRotateDisplayDeviceEnabled:Z

    if-eqz v8, :cond_6a

    .line 696
    :cond_68
    iget v7, v3, Landroid/view/DisplayInfo;->rotation:I

    .line 700
    :cond_6a
    iget v8, v6, Lcom/android/server/display/DisplayDeviceInfo;->rotation:I

    add-int/2addr v8, v7

    rem-int/lit8 v8, v8, 0x4

    .line 707
    .end local v7    # "orientation":I
    .local v8, "orientation":I
    if-eq v8, v4, :cond_74

    const/4 v7, 0x3

    if-ne v8, v7, :cond_75

    :cond_74
    move v5, v4

    .line 709
    .local v5, "rotated":Z
    :cond_75
    if-eqz v5, :cond_7a

    iget v7, v6, Lcom/android/server/display/DisplayDeviceInfo;->height:I

    goto :goto_7c

    :cond_7a
    iget v7, v6, Lcom/android/server/display/DisplayDeviceInfo;->width:I

    .line 710
    .local v7, "physWidth":I
    :goto_7c
    if-eqz v5, :cond_81

    iget v10, v6, Lcom/android/server/display/DisplayDeviceInfo;->width:I

    goto :goto_83

    :cond_81
    iget v10, v6, Lcom/android/server/display/DisplayDeviceInfo;->height:I

    .line 712
    .local v10, "physHeight":I
    :goto_83
    invoke-static {v6}, Lcom/android/server/display/LogicalDisplay;->getMaskingInsets(Lcom/android/server/display/DisplayDeviceInfo;)Landroid/graphics/Rect;

    move-result-object v11

    .line 713
    .local v11, "maskingInsets":Landroid/graphics/Rect;
    invoke-static {v11, v8}, Lcom/android/server/wm/utils/InsetUtils;->rotateInsets(Landroid/graphics/Rect;I)V

    .line 715
    iget v12, v11, Landroid/graphics/Rect;->left:I

    iget v13, v11, Landroid/graphics/Rect;->right:I

    add-int/2addr v12, v13

    sub-int/2addr v7, v12

    .line 716
    iget v12, v11, Landroid/graphics/Rect;->top:I

    iget v13, v11, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v12, v13

    sub-int/2addr v10, v12

    .line 718
    iget v12, v3, Landroid/view/DisplayInfo;->logicalWidth:I

    .line 719
    .local v12, "displayLogicalWidth":I
    iget v13, v3, Landroid/view/DisplayInfo;->logicalHeight:I

    .line 721
    .local v13, "displayLogicalHeight":I
    iget-boolean v14, v0, Lcom/android/server/display/LogicalDisplay;->mIsAnisotropyCorrectionEnabled:Z

    if-eqz v14, :cond_f8

    iget v14, v6, Lcom/android/server/display/DisplayDeviceInfo;->type:I

    if-ne v14, v9, :cond_f8

    iget v14, v6, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    const/4 v15, 0x0

    cmpl-float v14, v14, v15

    if-lez v14, :cond_f8

    iget v14, v6, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    cmpl-float v14, v14, v15

    if-lez v14, :cond_f8

    .line 723
    iget v14, v6, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    iget v15, v6, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    const v16, 0x3f833333    # 1.025f

    mul-float v15, v15, v16

    cmpl-float v14, v14, v15

    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    if-lez v14, :cond_d7

    .line 724
    iget v14, v6, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    iget v15, v6, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    div-float/2addr v14, v15

    .line 725
    .local v14, "scalingFactor":F
    if-eqz v5, :cond_ce

    .line 726
    int-to-float v15, v12

    mul-float/2addr v15, v14

    move/from16 v19, v10

    .end local v10    # "physHeight":I
    .local v19, "physHeight":I
    float-to-double v9, v15

    add-double v9, v9, v17

    double-to-int v12, v9

    goto :goto_d6

    .line 728
    .end local v19    # "physHeight":I
    .restart local v10    # "physHeight":I
    :cond_ce
    move/from16 v19, v10

    .end local v10    # "physHeight":I
    .restart local v19    # "physHeight":I
    int-to-float v9, v13

    mul-float/2addr v9, v14

    float-to-double v9, v9

    add-double v9, v9, v17

    double-to-int v13, v9

    .line 731
    .end local v14    # "scalingFactor":F
    :cond_d6
    :goto_d6
    goto :goto_fa

    .end local v19    # "physHeight":I
    .restart local v10    # "physHeight":I
    :cond_d7
    move/from16 v19, v10

    .end local v10    # "physHeight":I
    .restart local v19    # "physHeight":I
    iget v9, v6, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    mul-float v9, v9, v16

    iget v10, v6, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    cmpg-float v9, v9, v10

    if-gez v9, :cond_d6

    .line 733
    iget v9, v6, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    iget v10, v6, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    div-float/2addr v9, v10

    .line 734
    .local v9, "scalingFactor":F
    if-eqz v5, :cond_f1

    .line 735
    int-to-float v10, v13

    mul-float/2addr v10, v9

    float-to-double v14, v10

    add-double v14, v14, v17

    double-to-int v13, v14

    goto :goto_fa

    .line 738
    :cond_f1
    int-to-float v10, v12

    mul-float/2addr v10, v9

    float-to-double v14, v10

    add-double v14, v14, v17

    double-to-int v12, v14

    goto :goto_fa

    .line 721
    .end local v9    # "scalingFactor":F
    .end local v19    # "physHeight":I
    .restart local v10    # "physHeight":I
    :cond_f8
    move/from16 v19, v10

    .line 751
    .end local v10    # "physHeight":I
    .restart local v19    # "physHeight":I
    :goto_fa
    iget v9, v3, Landroid/view/DisplayInfo;->flags:I

    const/high16 v10, 0x40000000    # 2.0f

    and-int/2addr v9, v10

    if-nez v9, :cond_105

    iget-boolean v9, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayScalingDisabled:Z

    if-eqz v9, :cond_106

    :cond_105
    goto :goto_118

    .line 754
    :cond_106
    mul-int v9, v7, v13

    mul-int v10, v19, v12

    if-ge v9, v10, :cond_111

    .line 757
    move v9, v7

    .line 758
    .local v9, "displayRectWidth":I
    mul-int v10, v13, v7

    div-int/2addr v10, v12

    .local v10, "displayRectHeight":I
    goto :goto_11a

    .line 761
    .end local v9    # "displayRectWidth":I
    .end local v10    # "displayRectHeight":I
    :cond_111
    mul-int v10, v12, v19

    div-int v9, v10, v13

    .line 762
    .restart local v9    # "displayRectWidth":I
    move/from16 v10, v19

    .restart local v10    # "displayRectHeight":I
    goto :goto_11a

    .line 752
    .end local v9    # "displayRectWidth":I
    .end local v10    # "displayRectHeight":I
    :goto_118
    move v9, v12

    .line 753
    .restart local v9    # "displayRectWidth":I
    move v10, v13

    .line 764
    .restart local v10    # "displayRectHeight":I
    :goto_11a
    sub-int v14, v19, v10

    const/4 v15, 0x2

    div-int/2addr v14, v15

    .line 765
    .local v14, "displayRectTop":I
    sub-int v16, v7, v9

    div-int/lit8 v4, v16, 0x2

    .line 766
    .local v4, "displayRectLeft":I
    iget-object v15, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    move-object/from16 v16, v3

    .end local v3    # "displayInfo":Landroid/view/DisplayInfo;
    .local v16, "displayInfo":Landroid/view/DisplayInfo;
    add-int v3, v4, v9

    move/from16 v18, v5

    .end local v5    # "rotated":Z
    .local v18, "rotated":Z
    add-int v5, v14, v10

    invoke-virtual {v15, v4, v14, v3, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 770
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    iget v5, v11, Landroid/graphics/Rect;->left:I

    iget v15, v11, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3, v5, v15}, Landroid/graphics/Rect;->offset(II)V

    .line 772
    if-nez v8, :cond_144

    .line 773
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    iget v5, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetX:I

    iget v15, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetY:I

    invoke-virtual {v3, v5, v15}, Landroid/graphics/Rect;->offset(II)V

    goto :goto_16b

    .line 774
    :cond_144
    const/4 v3, 0x1

    if-ne v8, v3, :cond_152

    .line 775
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    iget v5, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetY:I

    iget v15, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetX:I

    neg-int v15, v15

    invoke-virtual {v3, v5, v15}, Landroid/graphics/Rect;->offset(II)V

    goto :goto_16b

    .line 776
    :cond_152
    const/4 v3, 0x2

    if-ne v8, v3, :cond_161

    .line 777
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    iget v5, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetX:I

    neg-int v5, v5

    iget v15, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetY:I

    neg-int v15, v15

    invoke-virtual {v3, v5, v15}, Landroid/graphics/Rect;->offset(II)V

    goto :goto_16b

    .line 779
    :cond_161
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    iget v5, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetY:I

    neg-int v5, v5

    iget v15, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetX:I

    invoke-virtual {v3, v5, v15}, Landroid/graphics/Rect;->offset(II)V

    .line 782
    :goto_16b
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mDisplayPosition:Landroid/graphics/Point;

    iget-object v5, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    iget-object v15, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    iget v15, v15, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3, v5, v15}, Landroid/graphics/Point;->set(II)V

    .line 783
    iget-object v3, v0, Lcom/android/server/display/LogicalDisplay;->mTempLayerStackRect:Landroid/graphics/Rect;

    iget-object v5, v0, Lcom/android/server/display/LogicalDisplay;->mTempDisplayRect:Landroid/graphics/Rect;

    invoke-virtual {v2, v1, v8, v3, v5}, Lcom/android/server/display/DisplayDevice;->setProjectionLocked(Landroid/view/SurfaceControl$Transaction;ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 784
    return-void
.end method

.method public dumpLocked(Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 1042
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mDisplayId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1043
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mIsEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/LogicalDisplay;->mIsEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1044
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mIsInTransition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/LogicalDisplay;->mIsInTransition:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1045
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mLayerStack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mLayerStack:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1046
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mDevicePosition:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1047
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mHasContent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/LogicalDisplay;->mHasContent:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1048
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mDesiredDisplayModeSpecs={"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mDesiredDisplayModeSpecs:Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1049
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mRequestedColorMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mRequestedColorMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1050
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mDisplayOffset=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1051
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mDisplayScalingDisabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayScalingDisabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1052
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mPrimaryDisplayDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    if-eqz v1, :cond_111

    .line 1053
    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayDevice;->getNameLocked()Ljava/lang/String;

    move-result-object v1

    goto :goto_114

    :cond_111
    const-string/jumbo v1, "null"

    :goto_114
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1052
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1054
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mBaseDisplayInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1055
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mOverrideDisplayInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1056
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mRequestedMinimalPostProcessing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/LogicalDisplay;->mRequestedMinimalPostProcessing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1057
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mFrameRateOverrides="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1058
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mPendingFrameRateOverrideUids="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mPendingFrameRateOverrideUids:Landroid/util/ArraySet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1059
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mDisplayGroupName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayGroupName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1060
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mThermalBrightnessThrottlingDataId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1061
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mLeadDisplayId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mLeadDisplayId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1062
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mLayoutLimitedRefreshRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mLayoutLimitedRefreshRate:Landroid/view/SurfaceControl$RefreshRateRange;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1063
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mThermalRefreshRateThrottling="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mThermalRefreshRateThrottling:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1064
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mPowerThrottlingDataId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mPowerThrottlingDataId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1065
    return-void
.end method

.method public getDesiredDisplayModeSpecsLocked()Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;
    .registers 2

    .line 821
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mDesiredDisplayModeSpecs:Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    return-object v0
.end method

.method public getDevicePositionLocked()I
    .registers 2

    .line 257
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDevicePosition:I

    return v0
.end method

.method public getDisplayGroupNameLocked()Ljava/lang/String;
    .registers 2

    .line 1030
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayGroupName:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayIdLocked()I
    .registers 2

    .line 266
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayId:I

    return v0
.end method

.method public getDisplayInfoLocked()Landroid/view/DisplayInfo;
    .registers 5

    .line 286
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayInfoProxy;->get()Landroid/view/DisplayInfo;

    move-result-object v0

    if-nez v0, :cond_1b

    .line 287
    new-instance v0, Landroid/view/DisplayInfo;

    invoke-direct {v0}, Landroid/view/DisplayInfo;-><init>()V

    .line 288
    .local v0, "info":Landroid/view/DisplayInfo;
    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    sget-object v3, Lcom/android/server/wm/utils/DisplayInfoOverrides;->WM_OVERRIDE_FIELDS:Lcom/android/server/wm/utils/DisplayInfoOverrides$DisplayInfoFieldsUpdater;

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wm/utils/DisplayInfoOverrides;->copyDisplayInfoFields(Landroid/view/DisplayInfo;Landroid/view/DisplayInfo;Landroid/view/DisplayInfo;Lcom/android/server/wm/utils/DisplayInfoOverrides$DisplayInfoFieldsUpdater;)V

    .line 290
    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v1, v0}, Lcom/android/server/display/DisplayInfoProxy;->set(Landroid/view/DisplayInfo;)V

    .line 292
    .end local v0    # "info":Landroid/view/DisplayInfo;
    :cond_1b
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayInfoProxy;->get()Landroid/view/DisplayInfo;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayOffloadSessionLocked()Lcom/android/server/display/DisplayOffloadSessionImpl;
    .registers 2

    .line 1038
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffloadSession:Lcom/android/server/display/DisplayOffloadSessionImpl;

    return-object v0
.end method

.method public getDisplayOffsetXLocked()I
    .registers 2

    .line 857
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetX:I

    return v0
.end method

.method public getDisplayOffsetYLocked()I
    .registers 2

    .line 864
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetY:I

    return v0
.end method

.method getDisplayPosition()Landroid/graphics/Point;
    .registers 3

    .line 630
    new-instance v0, Landroid/graphics/Point;

    iget-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayPosition:Landroid/graphics/Point;

    invoke-direct {v0, v1}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    return-object v0
.end method

.method public getFrameRateOverrides()[Landroid/view/DisplayEventReceiver$FrameRateOverride;
    .registers 2

    .line 299
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mFrameRateOverrides:[Landroid/view/DisplayEventReceiver$FrameRateOverride;

    return-object v0
.end method

.method public getInsets()Landroid/graphics/Rect;
    .registers 2

    .line 607
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDeviceInfo:Lcom/android/server/display/DisplayDeviceInfo;

    invoke-static {v0}, Lcom/android/server/display/LogicalDisplay;->getMaskingInsets(Lcom/android/server/display/DisplayDeviceInfo;)Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public getLeadDisplayIdLocked()I
    .registers 2

    .line 1016
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mLeadDisplayId:I

    return v0
.end method

.method getNonOverrideDisplayInfoLocked(Landroid/view/DisplayInfo;)V
    .registers 3
    .param p1, "outInfo"    # Landroid/view/DisplayInfo;

    .line 320
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    invoke-virtual {p1, v0}, Landroid/view/DisplayInfo;->copyFrom(Landroid/view/DisplayInfo;)V

    .line 321
    return-void
.end method

.method public getPendingFrameRateOverrideUids()Landroid/util/ArraySet;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 306
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPendingFrameRateOverrideUids:Landroid/util/ArraySet;

    return-object v0
.end method

.method public getPowerThrottlingDataIdLocked()Ljava/lang/String;
    .registers 2

    .line 996
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPowerThrottlingDataId:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;
    .registers 2

    .line 275
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    return-object v0
.end method

.method public getRequestedColorModeLocked()I
    .registers 2

    .line 850
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mRequestedColorMode:I

    return v0
.end method

.method public getRequestedMinimalPostProcessingLocked()Z
    .registers 2

    .line 835
    iget-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mRequestedMinimalPostProcessing:Z

    return v0
.end method

.method public hasContentLocked()Z
    .registers 2

    .line 797
    iget-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mHasContent:Z

    return v0
.end method

.method isDirtyLocked()Z
    .registers 2

    .line 362
    iget-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    return v0
.end method

.method public isDisplayScalingDisabled()Z
    .registers 2

    .line 880
    iget-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayScalingDisabled:Z

    return v0
.end method

.method public isEnabledLocked()Z
    .registers 2

    .line 937
    iget-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mIsEnabled:Z

    return v0
.end method

.method public isInTransitionLocked()Z
    .registers 2

    .line 958
    iget-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mIsInTransition:Z

    return v0
.end method

.method public isValidLocked()Z
    .registers 2

    .line 358
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public setDesiredDisplayModeSpecsLocked(Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;)V
    .registers 2
    .param p1, "specs"    # Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    .line 814
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mDesiredDisplayModeSpecs:Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs;

    .line 815
    return-void
.end method

.method public setDevicePositionLocked(I)V
    .registers 3
    .param p1, "position"    # I

    .line 251
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDevicePosition:I

    if-eq v0, p1, :cond_9

    .line 252
    iput p1, p0, Lcom/android/server/display/LogicalDisplay;->mDevicePosition:I

    .line 253
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 255
    :cond_9
    return-void
.end method

.method public setDisplayGroupNameLocked(Ljava/lang/String;)V
    .registers 2
    .param p1, "displayGroupName"    # Ljava/lang/String;

    .line 1023
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayGroupName:Ljava/lang/String;

    .line 1024
    return-void
.end method

.method public setDisplayInfoOverrideFromWindowManagerLocked(Landroid/view/DisplayInfo;)Z
    .registers 5
    .param p1, "info"    # Landroid/view/DisplayInfo;

    .line 331
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_28

    .line 332
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    if-nez v2, :cond_15

    .line 333
    new-instance v2, Landroid/view/DisplayInfo;

    invoke-direct {v2, p1}, Landroid/view/DisplayInfo;-><init>(Landroid/view/DisplayInfo;)V

    iput-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    .line 334
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v2, v1}, Lcom/android/server/display/DisplayInfoProxy;->set(Landroid/view/DisplayInfo;)V

    .line 335
    return v0

    .line 336
    :cond_15
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    invoke-virtual {v2, p1}, Landroid/view/DisplayInfo;->equals(Landroid/view/DisplayInfo;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 337
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    invoke-virtual {v2, p1}, Landroid/view/DisplayInfo;->copyFrom(Landroid/view/DisplayInfo;)V

    .line 338
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v2, v1}, Lcom/android/server/display/DisplayInfoProxy;->set(Landroid/view/DisplayInfo;)V

    .line 339
    return v0

    .line 341
    :cond_28
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    if-eqz v2, :cond_34

    .line 342
    iput-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mOverrideDisplayInfo:Landroid/view/DisplayInfo;

    .line 343
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v2, v1}, Lcom/android/server/display/DisplayInfoProxy;->set(Landroid/view/DisplayInfo;)V

    .line 344
    return v0

    .line 346
    :cond_34
    const/4 v0, 0x0

    return v0
.end method

.method public setDisplayOffloadSessionLocked(Lcom/android/server/display/DisplayOffloadSessionImpl;)V
    .registers 2
    .param p1, "session"    # Lcom/android/server/display/DisplayOffloadSessionImpl;

    .line 1034
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffloadSession:Lcom/android/server/display/DisplayOffloadSessionImpl;

    .line 1035
    return-void
.end method

.method public setDisplayOffsetsLocked(II)V
    .registers 3
    .param p1, "x"    # I
    .param p2, "y"    # I

    .line 871
    iput p1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetX:I

    .line 872
    iput p2, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayOffsetY:I

    .line 873
    return-void
.end method

.method public setDisplayScalingDisabledLocked(Z)V
    .registers 2
    .param p1, "disableScaling"    # Z

    .line 890
    iput-boolean p1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayScalingDisabled:Z

    .line 891
    return-void
.end method

.method public setEnabledLocked(Z)V
    .registers 3
    .param p1, "enabled"    # Z

    .line 946
    iget-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mIsEnabled:Z

    if-eq p1, v0, :cond_9

    .line 947
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 948
    iput-boolean p1, p0, Lcom/android/server/display/LogicalDisplay;->mIsEnabled:Z

    .line 950
    :cond_9
    return-void
.end method

.method public setHasContentLocked(Z)V
    .registers 2
    .param p1, "hasContent"    # Z

    .line 806
    iput-boolean p1, p0, Lcom/android/server/display/LogicalDisplay;->mHasContent:Z

    .line 807
    return-void
.end method

.method public setIsInTransitionLocked(Z)V
    .registers 2
    .param p1, "isInTransition"    # Z

    .line 966
    iput-boolean p1, p0, Lcom/android/server/display/LogicalDisplay;->mIsInTransition:Z

    .line 967
    return-void
.end method

.method public setLeadDisplayLocked(I)V
    .registers 4
    .param p1, "displayId"    # I

    .line 1010
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayId:I

    iget v1, p0, Lcom/android/server/display/LogicalDisplay;->mLeadDisplayId:I

    if-eq v0, v1, :cond_c

    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayId:I

    if-eq v0, p1, :cond_c

    .line 1011
    iput p1, p0, Lcom/android/server/display/LogicalDisplay;->mLeadDisplayId:I

    .line 1013
    :cond_c
    return-void
.end method

.method public setPowerThrottlingDataIdLocked(Ljava/lang/String;)V
    .registers 3
    .param p1, "powerThrottlingDataId"    # Ljava/lang/String;

    .line 985
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPowerThrottlingDataId:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 986
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mPowerThrottlingDataId:Ljava/lang/String;

    .line 987
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 989
    :cond_d
    return-void
.end method

.method public setPrimaryDisplayDeviceLocked(Lcom/android/server/display/DisplayDevice;)Lcom/android/server/display/DisplayDevice;
    .registers 6
    .param p1, "device"    # Lcom/android/server/display/DisplayDevice;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 920
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 921
    .local v0, "old":Lcom/android/server/display/DisplayDevice;
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 924
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDeviceInfo:Lcom/android/server/display/DisplayDeviceInfo;

    .line 925
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    sget-object v3, Lcom/android/server/display/LogicalDisplay;->EMPTY_DISPLAY_INFO:Landroid/view/DisplayInfo;

    invoke-virtual {v2, v3}, Landroid/view/DisplayInfo;->copyFrom(Landroid/view/DisplayInfo;)V

    .line 926
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v2, v1}, Lcom/android/server/display/DisplayInfoProxy;->set(Landroid/view/DisplayInfo;)V

    .line 928
    return-object v0
.end method

.method public setRequestedColorModeLocked(I)V
    .registers 2
    .param p1, "colorMode"    # I

    .line 828
    iput p1, p0, Lcom/android/server/display/LogicalDisplay;->mRequestedColorMode:I

    .line 829
    return-void
.end method

.method public setRequestedMinimalPostProcessingLocked(Z)V
    .registers 2
    .param p1, "on"    # Z

    .line 845
    iput-boolean p1, p0, Lcom/android/server/display/LogicalDisplay;->mRequestedMinimalPostProcessing:Z

    .line 846
    return-void
.end method

.method public setThermalBrightnessThrottlingDataIdLocked(Ljava/lang/String;)V
    .registers 3
    .param p1, "brightnessThrottlingDataId"    # Ljava/lang/String;

    .line 974
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 975
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 976
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 978
    :cond_d
    return-void
.end method

.method public setUserDisabledHdrTypes([I)V
    .registers 4
    .param p1, "userDisabledHdrTypes"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 894
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mUserDisabledHdrTypes:[I

    if-eq v0, p1, :cond_10

    .line 895
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mUserDisabledHdrTypes:[I

    .line 896
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput-object p1, v0, Landroid/view/DisplayInfo;->userDisabledHdrTypes:[I

    .line 897
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/display/DisplayInfoProxy;->set(Landroid/view/DisplayInfo;)V

    .line 899
    :cond_10
    return-void
.end method

.method public swapDisplaysLocked(Lcom/android/server/display/LogicalDisplay;)V
    .registers 3
    .param p1, "targetDisplay"    # Lcom/android/server/display/LogicalDisplay;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 908
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 909
    invoke-virtual {p1, v0}, Lcom/android/server/display/LogicalDisplay;->setPrimaryDisplayDeviceLocked(Lcom/android/server/display/DisplayDevice;)Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    .line 910
    .local v0, "oldTargetDevice":Lcom/android/server/display/DisplayDevice;
    invoke-virtual {p0, v0}, Lcom/android/server/display/LogicalDisplay;->setPrimaryDisplayDeviceLocked(Lcom/android/server/display/DisplayDevice;)Lcom/android/server/display/DisplayDevice;

    .line 911
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1069
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 1070
    .local v0, "sw":Ljava/io/StringWriter;
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v1}, Lcom/android/server/display/LogicalDisplay;->dumpLocked(Ljava/io/PrintWriter;)V

    .line 1071
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public updateDisplayGroupIdLocked(I)V
    .registers 3
    .param p1, "groupId"    # I

    .line 371
    iget v0, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayGroupId:I

    if-eq p1, v0, :cond_9

    .line 372
    iput p1, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayGroupId:I

    .line 373
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 375
    :cond_9
    return-void
.end method

.method public updateLayoutLimitedRefreshRateLocked(Landroid/view/SurfaceControl$RefreshRateRange;)V
    .registers 3
    .param p1, "layoutLimitedRefreshRate"    # Landroid/view/SurfaceControl$RefreshRateRange;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 384
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mLayoutLimitedRefreshRate:Landroid/view/SurfaceControl$RefreshRateRange;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 385
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mLayoutLimitedRefreshRate:Landroid/view/SurfaceControl$RefreshRateRange;

    .line 386
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 388
    :cond_d
    return-void
.end method

.method public updateLocked(Lcom/android/server/display/DisplayDeviceRepository;Lcom/android/server/display/mode/SyntheticModeManager;)V
    .registers 16
    .param p1, "deviceRepo"    # Lcom/android/server/display/DisplayDeviceRepository;
    .param p2, "syntheticModeManager"    # Lcom/android/server/display/mode/SyntheticModeManager;

    .line 415
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    if-nez v0, :cond_5

    .line 416
    return-void

    .line 420
    :cond_5
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {p1, v0}, Lcom/android/server/display/DisplayDeviceRepository;->containsLocked(Lcom/android/server/display/DisplayDevice;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    .line 421
    invoke-virtual {p0, v1}, Lcom/android/server/display/LogicalDisplay;->setPrimaryDisplayDeviceLocked(Lcom/android/server/display/DisplayDevice;)Lcom/android/server/display/DisplayDevice;

    .line 422
    return-void

    .line 430
    :cond_12
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v0

    .line 431
    .local v0, "deviceInfo":Lcom/android/server/display/DisplayDeviceInfo;
    iget-object v2, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v2}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceConfig()Lcom/android/server/display/DisplayDeviceConfig;

    move-result-object v2

    .line 432
    .local v2, "config":Lcom/android/server/display/DisplayDeviceConfig;
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDeviceInfo:Lcom/android/server/display/DisplayDeviceInfo;

    invoke-static {v3, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    iget-boolean v3, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    if-eqz v3, :cond_2bd

    .line 433
    :cond_2a
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v4, p0, Lcom/android/server/display/LogicalDisplay;->mLayerStack:I

    iput v4, v3, Landroid/view/DisplayInfo;->layerStack:I

    .line 434
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    const/4 v4, 0x0

    iput v4, v3, Landroid/view/DisplayInfo;->flags:I

    .line 436
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v4, v3, Landroid/view/DisplayInfo;->removeMode:I

    .line 437
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit8 v3, v3, 0x8

    const/4 v5, 0x1

    if-eqz v3, :cond_47

    .line 438
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v6, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/2addr v6, v5

    iput v6, v3, Landroid/view/DisplayInfo;->flags:I

    .line 440
    :cond_47
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit8 v3, v3, 0x4

    const/4 v6, 0x2

    if-eqz v3, :cond_55

    .line 441
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/2addr v7, v6

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 443
    :cond_55
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_67

    .line 444
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit8 v7, v7, 0x4

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 446
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v5, v3, Landroid/view/DisplayInfo;->removeMode:I

    .line 448
    :cond_67
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v3, v3, 0x400

    if-eqz v3, :cond_71

    .line 449
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v5, v3, Landroid/view/DisplayInfo;->removeMode:I

    .line 451
    :cond_71
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_7f

    .line 452
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit8 v7, v7, 0x8

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 454
    :cond_7f
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v3, v3, 0x100

    if-eqz v3, :cond_8d

    .line 455
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit8 v7, v7, 0x10

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 457
    :cond_8d
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v3, v3, 0x200

    if-eqz v3, :cond_9b

    .line 458
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit8 v7, v7, 0x20

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 460
    :cond_9b
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v3, v3, 0x1000

    if-eqz v3, :cond_a9

    .line 461
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit8 v7, v7, 0x40

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 463
    :cond_a9
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v3, v3, 0x2000

    if-eqz v3, :cond_b7

    .line 464
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v7, v7, 0x80

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 466
    :cond_b7
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v3, v3, 0x4000

    if-eqz v3, :cond_c5

    .line 467
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v7, v7, 0x100

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 469
    :cond_c5
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    const v7, 0x8000

    and-int/2addr v3, v7

    if-eqz v3, :cond_d5

    .line 470
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v7, v7, 0x200

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 472
    :cond_d5
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/2addr v3, v6

    if-eqz v3, :cond_e2

    .line 473
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v7, v7, 0x4000

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 475
    :cond_e2
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    const/high16 v7, 0x10000

    and-int/2addr v3, v7

    if-eqz v3, :cond_f1

    .line 476
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v7, v7, 0x400

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 478
    :cond_f1
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    const/high16 v7, 0x20000

    and-int/2addr v3, v7

    if-eqz v3, :cond_100

    .line 479
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v7, v7, 0x800

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 481
    :cond_100
    iget v3, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    const/high16 v7, 0x80000

    and-int/2addr v3, v7

    if-eqz v3, :cond_10f

    .line 482
    iget-object v3, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v7, v3, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v7, v7, 0x1000

    iput v7, v3, Landroid/view/DisplayInfo;->flags:I

    .line 484
    :cond_10f
    invoke-static {v0}, Lcom/android/server/display/LogicalDisplay;->getMaskingInsets(Lcom/android/server/display/DisplayDeviceInfo;)Landroid/graphics/Rect;

    move-result-object v3

    .line 485
    .local v3, "maskingInsets":Landroid/graphics/Rect;
    iget v7, v0, Lcom/android/server/display/DisplayDeviceInfo;->width:I

    iget v8, v3, Landroid/graphics/Rect;->left:I

    sub-int/2addr v7, v8

    iget v8, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr v7, v8

    .line 486
    .local v7, "maskedWidth":I
    iget v8, v0, Lcom/android/server/display/DisplayDeviceInfo;->height:I

    iget v9, v3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v8, v9

    iget v9, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v8, v9

    .line 488
    .local v8, "maskedHeight":I
    iget-boolean v9, p0, Lcom/android/server/display/LogicalDisplay;->mIsAnisotropyCorrectionEnabled:Z

    if-eqz v9, :cond_164

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->type:I

    if-ne v9, v6, :cond_164

    iget v6, v0, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    const/4 v9, 0x0

    cmpl-float v6, v6, v9

    if-lez v6, :cond_164

    iget v6, v0, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    cmpl-float v6, v6, v9

    if-lez v6, :cond_164

    .line 490
    iget v6, v0, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    const v10, 0x3f833333    # 1.025f

    mul-float/2addr v9, v10

    cmpl-float v6, v6, v9

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    if-lez v6, :cond_151

    .line 491
    int-to-float v6, v8

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    mul-float/2addr v6, v9

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    div-float/2addr v6, v9

    float-to-double v9, v6

    add-double/2addr v9, v11

    double-to-int v8, v9

    goto :goto_164

    .line 492
    :cond_151
    iget v6, v0, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    mul-float/2addr v6, v10

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    cmpg-float v6, v6, v9

    if-gez v6, :cond_164

    .line 493
    int-to-float v6, v7

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    mul-float/2addr v6, v9

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    div-float/2addr v6, v9

    float-to-double v9, v6

    add-double/2addr v9, v11

    double-to-int v7, v9

    .line 497
    :cond_164
    :goto_164
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->type:I

    iput v9, v6, Landroid/view/DisplayInfo;->type:I

    .line 498
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->address:Landroid/view/DisplayAddress;

    iput-object v9, v6, Landroid/view/DisplayInfo;->address:Landroid/view/DisplayAddress;

    .line 499
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->deviceProductInfo:Landroid/hardware/display/DeviceProductInfo;

    iput-object v9, v6, Landroid/view/DisplayInfo;->deviceProductInfo:Landroid/hardware/display/DeviceProductInfo;

    .line 500
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->name:Ljava/lang/String;

    iput-object v9, v6, Landroid/view/DisplayInfo;->name:Ljava/lang/String;

    .line 501
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->uniqueId:Ljava/lang/String;

    iput-object v9, v6, Landroid/view/DisplayInfo;->uniqueId:Ljava/lang/String;

    .line 502
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v7, v6, Landroid/view/DisplayInfo;->appWidth:I

    .line 503
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v8, v6, Landroid/view/DisplayInfo;->appHeight:I

    .line 504
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v7, v6, Landroid/view/DisplayInfo;->logicalWidth:I

    .line 505
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v8, v6, Landroid/view/DisplayInfo;->logicalHeight:I

    .line 506
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v4, v6, Landroid/view/DisplayInfo;->rotation:I

    .line 507
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->modeId:I

    iput v9, v6, Landroid/view/DisplayInfo;->modeId:I

    .line 508
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->renderFrameRate:F

    iput v9, v6, Landroid/view/DisplayInfo;->renderFrameRate:F

    .line 509
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->defaultModeId:I

    iput v9, v6, Landroid/view/DisplayInfo;->defaultModeId:I

    .line 510
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->userPreferredModeId:I

    iput v9, v6, Landroid/view/DisplayInfo;->userPreferredModeId:I

    .line 511
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->supportedModes:[Landroid/view/Display$Mode;

    iget-object v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->supportedModes:[Landroid/view/Display$Mode;

    array-length v10, v10

    invoke-static {v9, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Landroid/view/Display$Mode;

    iput-object v9, v6, Landroid/view/DisplayInfo;->supportedModes:[Landroid/view/Display$Mode;

    .line 513
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v9, Landroid/view/DisplayInfo;->supportedModes:[Landroid/view/Display$Mode;

    invoke-virtual {p2, v2, v9}, Lcom/android/server/display/mode/SyntheticModeManager;->createAppSupportedModes(Lcom/android/server/display/DisplayDeviceConfig;[Landroid/view/Display$Mode;)[Landroid/view/Display$Mode;

    move-result-object v9

    iput-object v9, v6, Landroid/view/DisplayInfo;->appsSupportedModes:[Landroid/view/Display$Mode;

    .line 516
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->colorMode:I

    iput v9, v6, Landroid/view/DisplayInfo;->colorMode:I

    .line 517
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->supportedColorModes:[I

    iget-object v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->supportedColorModes:[I

    array-length v10, v10

    invoke-static {v9, v10}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v9

    iput-object v9, v6, Landroid/view/DisplayInfo;->supportedColorModes:[I

    .line 520
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->hdrCapabilities:Landroid/view/Display$HdrCapabilities;

    iput-object v9, v6, Landroid/view/DisplayInfo;->hdrCapabilities:Landroid/view/Display$HdrCapabilities;

    .line 521
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mUserDisabledHdrTypes:[I

    iput-object v9, v6, Landroid/view/DisplayInfo;->userDisabledHdrTypes:[I

    .line 522
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-boolean v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->allmSupported:Z

    if-nez v9, :cond_1f2

    iget-boolean v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->gameContentTypeSupported:Z

    if-eqz v9, :cond_1f3

    :cond_1f2
    goto :goto_1f5

    :cond_1f3
    move v9, v4

    goto :goto_1f6

    :goto_1f5
    move v9, v5

    :goto_1f6
    iput-boolean v9, v6, Landroid/view/DisplayInfo;->minimalPostProcessingSupported:Z

    .line 524
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->densityDpi:I

    iput v9, v6, Landroid/view/DisplayInfo;->logicalDensityDpi:I

    .line 525
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->xDpi:F

    iput v9, v6, Landroid/view/DisplayInfo;->physicalXDpi:F

    .line 526
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->yDpi:F

    iput v9, v6, Landroid/view/DisplayInfo;->physicalYDpi:F

    .line 527
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-wide v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->appVsyncOffsetNanos:J

    iput-wide v9, v6, Landroid/view/DisplayInfo;->appVsyncOffsetNanos:J

    .line 528
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-wide v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->presentationDeadlineNanos:J

    iput-wide v9, v6, Landroid/view/DisplayInfo;->presentationDeadlineNanos:J

    .line 529
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->state:I

    iput v9, v6, Landroid/view/DisplayInfo;->state:I

    .line 530
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->committedState:I

    iput v9, v6, Landroid/view/DisplayInfo;->committedState:I

    .line 531
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v7, v6, Landroid/view/DisplayInfo;->smallestNominalAppWidth:I

    .line 532
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v8, v6, Landroid/view/DisplayInfo;->smallestNominalAppHeight:I

    .line 533
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v7, v6, Landroid/view/DisplayInfo;->largestNominalAppWidth:I

    .line 534
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v8, v6, Landroid/view/DisplayInfo;->largestNominalAppHeight:I

    .line 535
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->ownerUid:I

    iput v9, v6, Landroid/view/DisplayInfo;->ownerUid:I

    .line 536
    iget-object v6, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, v0, Lcom/android/server/display/DisplayDeviceInfo;->ownerPackageName:Ljava/lang/String;

    iput-object v9, v6, Landroid/view/DisplayInfo;->ownerPackageName:Ljava/lang/String;

    .line 537
    iget v6, v0, Lcom/android/server/display/DisplayDeviceInfo;->flags:I

    and-int/lit16 v6, v6, 0x800

    if-eqz v6, :cond_246

    move v6, v5

    goto :goto_247

    :cond_246
    move v6, v4

    .line 539
    .local v6, "maskCutout":Z
    :goto_247
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    if-eqz v6, :cond_24d

    move-object v10, v1

    goto :goto_24f

    :cond_24d
    iget-object v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->displayCutout:Landroid/view/DisplayCutout;

    :goto_24f
    iput-object v10, v9, Landroid/view/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    .line 540
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayId:I

    iput v10, v9, Landroid/view/DisplayInfo;->displayId:I

    .line 541
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, p0, Lcom/android/server/display/LogicalDisplay;->mDisplayGroupId:I

    iput v10, v9, Landroid/view/DisplayInfo;->displayGroupId:I

    .line 542
    invoke-direct {p0, v0}, Lcom/android/server/display/LogicalDisplay;->updateFrameRateOverrides(Lcom/android/server/display/DisplayDeviceInfo;)V

    .line 543
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->brightnessMinimum:F

    iput v10, v9, Landroid/view/DisplayInfo;->brightnessMinimum:F

    .line 544
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->brightnessMaximum:F

    iput v10, v9, Landroid/view/DisplayInfo;->brightnessMaximum:F

    .line 545
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->brightnessDefault:F

    iput v10, v9, Landroid/view/DisplayInfo;->brightnessDefault:F

    .line 546
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->hdrSdrRatio:F

    iput v10, v9, Landroid/view/DisplayInfo;->hdrSdrRatio:F

    .line 547
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->roundedCorners:Landroid/view/RoundedCorners;

    iput-object v10, v9, Landroid/view/DisplayInfo;->roundedCorners:Landroid/view/RoundedCorners;

    .line 548
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->installOrientation:I

    iput v10, v9, Landroid/view/DisplayInfo;->installOrientation:I

    .line 549
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v10, v0, Lcom/android/server/display/DisplayDeviceInfo;->displayShape:Landroid/view/DisplayShape;

    iput-object v10, v9, Landroid/view/DisplayInfo;->displayShape:Landroid/view/DisplayShape;

    .line 551
    iget v9, p0, Lcom/android/server/display/LogicalDisplay;->mDevicePosition:I

    if-ne v9, v5, :cond_2a2

    .line 557
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, v9, Landroid/view/DisplayInfo;->flags:I

    or-int/lit16 v10, v10, 0x2000

    iput v10, v9, Landroid/view/DisplayInfo;->flags:I

    .line 558
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget v10, v9, Landroid/view/DisplayInfo;->flags:I

    or-int/lit8 v10, v10, 0x8

    iput v10, v9, Landroid/view/DisplayInfo;->flags:I

    .line 559
    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iput v5, v9, Landroid/view/DisplayInfo;->removeMode:I

    .line 562
    :cond_2a2
    iget-object v5, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mLayoutLimitedRefreshRate:Landroid/view/SurfaceControl$RefreshRateRange;

    iput-object v9, v5, Landroid/view/DisplayInfo;->layoutLimitedRefreshRate:Landroid/view/SurfaceControl$RefreshRateRange;

    .line 563
    iget-object v5, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mThermalRefreshRateThrottling:Landroid/util/SparseArray;

    iput-object v9, v5, Landroid/view/DisplayInfo;->thermalRefreshRateThrottling:Landroid/util/SparseArray;

    .line 564
    iget-object v5, p0, Lcom/android/server/display/LogicalDisplay;->mBaseDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v9, p0, Lcom/android/server/display/LogicalDisplay;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    iput-object v9, v5, Landroid/view/DisplayInfo;->thermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 566
    iput-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mPrimaryDisplayDeviceInfo:Lcom/android/server/display/DisplayDeviceInfo;

    .line 567
    iget-object v5, p0, Lcom/android/server/display/LogicalDisplay;->mInfo:Lcom/android/server/display/DisplayInfoProxy;

    invoke-virtual {v5, v1}, Lcom/android/server/display/DisplayInfoProxy;->set(Landroid/view/DisplayInfo;)V

    .line 568
    iput-boolean v4, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 570
    .end local v3    # "maskingInsets":Landroid/graphics/Rect;
    .end local v6    # "maskCutout":Z
    .end local v7    # "maskedWidth":I
    .end local v8    # "maskedHeight":I
    :cond_2bd
    return-void
.end method

.method public updateThermalRefreshRateThrottling(Landroid/util/SparseArray;)V
    .registers 3
    .param p1    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/view/SurfaceControl$RefreshRateRange;",
            ">;)V"
        }
    .end annotation

    .line 396
    .local p1, "refreshRanges":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/SurfaceControl$RefreshRateRange;>;"
    if-nez p1, :cond_8

    .line 397
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    move-object p1, v0

    .line 399
    :cond_8
    iget-object v0, p0, Lcom/android/server/display/LogicalDisplay;->mThermalRefreshRateThrottling:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contentEquals(Landroid/util/SparseArray;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 400
    iput-object p1, p0, Lcom/android/server/display/LogicalDisplay;->mThermalRefreshRateThrottling:Landroid/util/SparseArray;

    .line 401
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/LogicalDisplay;->mDirty:Z

    .line 403
    :cond_15
    return-void
.end method
