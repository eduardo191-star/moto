.class public Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;
.super Ljava/lang/Object;
.source "RefreshRateInfo.java"


# static fields
.field private static final blacklist DEFAULT_MIN_SUPPORT_REFRESHRATE_NUMBER:I = 0x3

.field private static final blacklist DEFAULT_MIN_SUPPORT_WHEN_FLING:I = 0x1e

.field private static final blacklist DEFAULT_MIN_SUPPORT_WHEN_FLING_WITH_VIDEO:I = 0x3c

.field private static final blacklist DEFAULT_SUPPORT_REFRESHRATE_NUMBER:I = 0x4

.field private static final blacklist DEFAULT_TOUCH_SCROLL_VELOCITY_THRESHOLED:I = 0x96

.field private static final blacklist INFLEXION_DEFAULT:F = 0.35f

.field private static final blacklist INFLEXION_MSYNC:F = 0.26f

.field private static final blacklist TAG:Ljava/lang/String; = "M-ProMotion"

.field private static final blacklist USER_CONFIG_DEFAULT_VALUE:Ljava/lang/String; = "-1"


# instance fields
.field private blacklist mCurrentActivityName:Ljava/lang/String;

.field private blacklist mCustomerConfig:I

.field private blacklist mFlingRefreshRateChangeGap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingSupportedRefreshRate:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingSupportedRefreshRateSize:I

.field private blacklist mFlingVelocityThreshhold:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mHardwareSupportedRefreshRate:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mInflextion:F

.field private blacklist mIsDataInited:Z

.field private blacklist mIsSameActivity:Z

.field private blacklist mMaximumVelocity:F

.field private blacklist mPackageName:Ljava/lang/String;

.field private blacklist mTouchScrollSpeedLow:I

.field private blacklist mTouchScrollVelocityThreshold:I

.field private blacklist mVideoFloorRefreshRate:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    .line 83
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mIsDataInited:Z

    .line 84
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mIsSameActivity:Z

    .line 85
    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRateSize:I

    .line 86
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollSpeedLow:I

    .line 87
    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mVideoFloorRefreshRate:I

    .line 88
    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollVelocityThreshold:I

    .line 89
    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCustomerConfig:I

    .line 92
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3SmoothFlingEnabled()Z

    move-result v0

    if-eqz v0, :cond_47

    const v0, 0x3e851eb8    # 0.26f

    goto :goto_4a

    :cond_47
    const v0, 0x3eb33333    # 0.35f

    :goto_4a
    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mInflextion:F

    .line 93
    return-void
.end method


# virtual methods
.method public blacklist getCurrentActivityName()Ljava/lang/String;
    .registers 2

    .line 247
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCurrentActivityName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getCustomerFlingPolicyIndex()I
    .registers 2

    .line 296
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCustomerConfig:I

    return v0
.end method

.method public blacklist getFlingRefreshRateChangeGap()Ljava/util/ArrayList;
    .registers 2

    .line 255
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getFlingRefreshRateTimeOffset()Ljava/util/ArrayList;
    .registers 2

    .line 259
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getFlingRefreshRateVSyncTime()Ljava/util/ArrayList;
    .registers 2

    .line 263
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getFlingSupportedRefreshRate()Ljava/util/ArrayList;
    .registers 2

    .line 251
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getFlingSupportedRefreshRateCount()I
    .registers 2

    .line 287
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRateSize:I

    return v0
.end method

.method public blacklist getFlingVelocityThreshhold()Ljava/util/ArrayList;
    .registers 2

    .line 267
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getInflextion()F
    .registers 2

    .line 308
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mInflextion:F

    return v0
.end method

.method public blacklist getIsCustomerFlingPolicy()Z
    .registers 3

    .line 300
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCustomerConfig:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public blacklist getIsDataInited()Z
    .registers 2

    .line 304
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mIsDataInited:Z

    return v0
.end method

.method public blacklist getMaxFlingSupportedRefreshRate()I
    .registers 3

    .line 271
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_b

    const/4 v0, -0x1

    return v0

    .line 272
    :cond_b
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public blacklist getMaximumVelocity()F
    .registers 2

    .line 239
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mMaximumVelocity:F

    return v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 243
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSlowScrollRefreshRate()I
    .registers 4

    .line 276
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, -0x1

    if-ge v0, v1, :cond_b

    return v2

    .line 277
    :cond_b
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollSpeedLow:I

    if-eq v0, v2, :cond_12

    .line 278
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollSpeedLow:I

    goto :goto_1f

    :cond_12
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 277
    :goto_1f
    return v0
.end method

.method public blacklist getTouchScrollVelocityThreshold()I
    .registers 3

    .line 291
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollVelocityThreshold:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_8

    .line 292
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollVelocityThreshold:I

    goto :goto_a

    :cond_8
    const/16 v0, 0x96

    .line 291
    :goto_a
    return v0
.end method

.method public blacklist getVideoFloorRefreshRate()I
    .registers 3

    .line 282
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mVideoFloorRefreshRate:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_8

    .line 283
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mVideoFloorRefreshRate:I

    goto :goto_a

    :cond_8
    const/16 v0, 0x3c

    .line 282
    :goto_a
    return v0
.end method

.method public blacklist initHardwareSupportRefreshRate(Landroid/content/Context;)V
    .registers 8
    .param p1, "activityContext"    # Landroid/content/Context;

    .line 118
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 119
    .local v0, "display":Landroid/view/Display;
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    .line 120
    .local v1, "displayMode":[Landroid/view/Display$Mode;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_10
    array-length v3, v1

    if-ge v2, v3, :cond_32

    .line 121
    aget-object v3, v1, v2

    invoke-virtual {v3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    float-to-int v3, v3

    .line 122
    .local v3, "refreshRate":I
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2f

    .line 123
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    .end local v3    # "refreshRate":I
    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 126
    .end local v2    # "i":I
    :cond_32
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-static {}, Ljava/util/Comparator;->reverseOrder()Ljava/util/Comparator;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 127
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_5d

    .line 128
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mHardwareSupportedRefreshRate = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    .line 129
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 128
    const-string v3, "M-ProMotion"

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    :cond_5d
    return-void
.end method

.method public blacklist initMSync3SupportRefreshRate()Z
    .registers 14

    .line 134
    const/4 v0, 0x0

    .line 137
    .local v0, "isInitSuccess":Z
    sget-object v1, Lcom/mediatek/boostfwk/utils/Config;->MSYNC3_FLING_SUPPORT_REFRESHRATE:Ljava/lang/String;

    .line 138
    .local v1, "userConfigRefreshRate":Ljava/lang/String;
    sget-object v2, Lcom/mediatek/boostfwk/utils/Config;->MSYNC3_FLING_REFRESHRATE_CHANGE_GAP:Ljava/lang/String;

    .line 139
    .local v2, "userConfigRefreshChangeGap":Ljava/lang/String;
    sget-object v3, Lcom/mediatek/boostfwk/utils/Config;->MSYNC3_TOUCH_SCROLL_VELOCITY:Ljava/lang/String;

    .line 141
    .local v3, "touchScrollVelocityThreshold":Ljava/lang/String;
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const-string v5, "M-ProMotion"

    if-eqz v4, :cond_37

    .line 142
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "userConfigRefreshRate = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " userConfigRefreshChangeGap = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " touchScrollVelocityThreshold = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :cond_37
    const-string v4, "-1"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, " isInitSuccess = "

    const/4 v8, 0x3

    if-nez v6, :cond_ca

    .line 148
    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ca

    .line 149
    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 150
    .local v6, "userConfigRefreshRates":[Ljava/lang/String;
    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 151
    .local v9, "userConfigRefreshChangeGaps":[Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 152
    .local v4, "touchScrollVelocityThresholds":[Ljava/lang/String;
    array-length v10, v6

    if-ge v10, v8, :cond_5b

    .line 153
    const/4 v0, 0x0

    goto :goto_92

    .line 155
    :cond_5b
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_5c
    array-length v11, v6

    if-ge v10, v11, :cond_6d

    .line 156
    iget-object v11, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    aget-object v12, v6, v10

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    add-int/lit8 v10, v10, 0x1

    goto :goto_5c

    .line 159
    .end local v10    # "i":I
    :cond_6d
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_6e
    array-length v11, v9

    if-ge v10, v11, :cond_7f

    .line 160
    iget-object v11, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    aget-object v12, v9, v10

    invoke-static {v12}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    add-int/lit8 v10, v10, 0x1

    goto :goto_6e

    .line 164
    .end local v10    # "i":I
    :cond_7f
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_80
    array-length v11, v4

    if-ge v10, v11, :cond_91

    .line 165
    iget-object v11, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    aget-object v12, v4, v10

    invoke-static {v12}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    add-int/lit8 v10, v10, 0x1

    goto :goto_80

    .line 167
    .end local v10    # "i":I
    :cond_91
    const/4 v0, 0x1

    .line 169
    :goto_92
    sget-boolean v10, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v10, :cond_ca

    .line 170
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Userconfig mMSyncSupportedRefreshRate = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    .line 171
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " mFlingRefreshRateChangeGap = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    .line 172
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 170
    invoke-static {v5, v10}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    .end local v4    # "touchScrollVelocityThresholds":[Ljava/lang/String;
    .end local v6    # "userConfigRefreshRates":[Ljava/lang/String;
    .end local v9    # "userConfigRefreshChangeGaps":[Ljava/lang/String;
    :cond_ca
    sget-object v4, Lcom/mediatek/boostfwk/utils/Config;->MSYNC3_TOUCHSCROLL_REFRESHRATE_SPEED_LOW:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollSpeedLow:I

    .line 179
    sget-object v4, Lcom/mediatek/boostfwk/utils/Config;->MSYNC3_VIDEO_FLOOR_FPS:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mVideoFloorRefreshRate:I

    .line 180
    sget-object v4, Lcom/mediatek/boostfwk/utils/Config;->MSYNC3_MSYNC3_CUSTOMERCONFIG:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCustomerConfig:I

    .line 182
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_116

    .line 183
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Userconfig  = mTouchScrollSpeedLow = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mTouchScrollSpeedLow:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " mVideoFloorRefreshRate = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mVideoFloorRefreshRate:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    :cond_116
    if-nez v0, :cond_173

    .line 189
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 190
    .local v4, "totalSupportRefreshRateSize":I
    if-ge v4, v8, :cond_122

    .line 191
    const/4 v0, 0x0

    goto :goto_173

    .line 192
    :cond_122
    const v6, 0x3fea3d71    # 1.83f

    const/4 v9, 0x4

    if-eq v4, v8, :cond_12a

    if-ne v4, v9, :cond_154

    :cond_12a
    iget-object v8, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    add-int/lit8 v10, v4, -0x1

    .line 194
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/16 v10, 0x1e

    if-lt v8, v10, :cond_154

    .line 196
    iget-object v8, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    iget-object v9, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 197
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_144
    if-ge v8, v4, :cond_152

    .line 198
    iget-object v9, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    add-int/lit8 v8, v8, 0x1

    goto :goto_144

    .line 200
    .end local v8    # "i":I
    :cond_152
    const/4 v0, 0x1

    goto :goto_173

    .line 202
    :cond_154
    if-le v4, v9, :cond_173

    .line 203
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_157
    if-ge v8, v9, :cond_172

    .line 204
    iget-object v10, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    iget-object v11, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mHardwareSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    iget-object v10, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    add-int/lit8 v8, v8, 0x1

    goto :goto_157

    .line 207
    .end local v8    # "i":I
    :cond_172
    const/4 v0, 0x1

    .line 212
    .end local v4    # "totalSupportRefreshRateSize":I
    :cond_173
    :goto_173
    if-eqz v0, :cond_1f4

    .line 213
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    iput v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRateSize:I

    .line 214
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_17e
    iget v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRateSize:I

    add-int/lit8 v6, v6, -0x1

    const/high16 v8, 0x447a0000    # 1000.0f

    const/high16 v9, 0x3f800000    # 1.0f

    if-ge v4, v6, :cond_1d0

    .line 215
    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    .line 216
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-float v6, v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    div-float v6, v9, v6

    mul-float/2addr v6, v8

    .line 217
    .local v6, "currentRefreshRateVsyncIntervalMS":F
    iget-object v10, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    add-int/lit8 v11, v4, 0x1

    .line 218
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    int-to-float v10, v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v10

    div-float/2addr v9, v10

    mul-float/2addr v9, v8

    .line 219
    .local v9, "nextLevelRefreshRateVsyncIntervalMS":F
    iget-object v8, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;

    sub-float v10, v9, v6

    .line 220
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    .line 219
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    iget-object v8, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    .end local v6    # "currentRefreshRateVsyncIntervalMS":F
    .end local v9    # "nextLevelRefreshRateVsyncIntervalMS":F
    add-int/lit8 v4, v4, 0x1

    goto :goto_17e

    .line 223
    .end local v4    # "i":I
    :cond_1d0
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    iget v10, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRateSize:I

    add-int/lit8 v10, v10, -0x1

    .line 224
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-float v6, v6

    .line 223
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    div-float/2addr v9, v6

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    :cond_1f4
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_25c

    .line 228
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SupportedRefreshRate = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " mFlingChangeGap = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    .line 229
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " mFlingChangeTimeOffset = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;

    .line 230
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " mFlingRefreshRateVSyncTime = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;

    .line 231
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " mFlingRefreshRateSpeed = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    .line 232
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 228
    invoke-static {v5, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    :cond_25c
    return v0
.end method

.method public blacklist initPackageInfo(Landroid/content/Context;)V
    .registers 4
    .param p1, "activityContext"    # Landroid/content/Context;

    .line 108
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 109
    .local v0, "configuration":Landroid/view/ViewConfiguration;
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mMaximumVelocity:F

    .line 110
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mPackageName:Ljava/lang/String;

    .line 111
    return-void
.end method

.method public blacklist isSameActivity(Landroid/content/Context;)Z
    .registers 3
    .param p1, "activityContext"    # Landroid/content/Context;

    .line 104
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mIsSameActivity:Z

    return v0
.end method

.method public blacklist updateCurrentActivityName(Landroid/content/Context;)V
    .registers 6
    .param p1, "activityContext"    # Landroid/content/Context;

    .line 96
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    .line 97
    .local v0, "activity":Landroid/app/Activity;
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCurrentActivityName:Ljava/lang/String;

    .line 98
    .local v1, "lastActivityName":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCurrentActivityName:Ljava/lang/String;

    .line 99
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCurrentActivityName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mIsSameActivity:Z

    .line 100
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mCurrentActivityName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->mCurrentActivityName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "M-ProMotion"

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    return-void
.end method
