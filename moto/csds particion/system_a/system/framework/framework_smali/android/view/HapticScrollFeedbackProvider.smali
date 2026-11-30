.class public Landroid/view/HapticScrollFeedbackProvider;
.super Ljava/lang/Object;
.source "HapticScrollFeedbackProvider.java"

# interfaces
.implements Landroid/view/ScrollFeedbackProvider;


# static fields
.field private static final blacklist INITIAL_END_OF_LIST_HAPTICS_ENABLED:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "HapticScrollFeedbackProvider"

.field private static final blacklist TICK_INTERVAL_NO_TICK:I


# instance fields
.field private blacklist mAxis:I

.field private blacklist mCanPlayLimitFeedback:Z

.field private blacklist mDeviceId:I

.field private final blacklist mDisabledIfViewPlaysScrollHaptics:Z

.field private blacklist mHapticScrollFeedbackEnabled:Z

.field private blacklist mSource:I

.field private blacklist mTickIntervalPixels:I

.field private blacklist mTotalScrollPixels:I

.field private final blacklist mView:Landroid/view/View;

.field private final blacklist mViewConfig:Landroid/view/ViewConfiguration;


# direct methods
.method public constructor blacklist <init>(Landroid/view/View;)V
    .registers 4
    .param p1, "view"    # Landroid/view/View;

    .line 68
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Landroid/view/HapticScrollFeedbackProvider;-><init>(Landroid/view/View;Landroid/view/ViewConfiguration;Z)V

    .line 70
    return-void
.end method

.method public constructor blacklist <init>(Landroid/view/View;Landroid/view/ViewConfiguration;Z)V
    .registers 5
    .param p1, "view"    # Landroid/view/View;
    .param p2, "viewConfig"    # Landroid/view/ViewConfiguration;
    .param p3, "disabledIfViewPlaysScrollHaptics"    # Z

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    const/4 v0, -0x1

    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mDeviceId:I

    .line 57
    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mAxis:I

    .line 59
    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mSource:I

    .line 62
    const/4 v0, 0x0

    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTickIntervalPixels:I

    .line 63
    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTotalScrollPixels:I

    .line 64
    iput-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mCanPlayLimitFeedback:Z

    .line 65
    iput-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mHapticScrollFeedbackEnabled:Z

    .line 76
    iput-object p1, p0, Landroid/view/HapticScrollFeedbackProvider;->mView:Landroid/view/View;

    .line 77
    iput-object p2, p0, Landroid/view/HapticScrollFeedbackProvider;->mViewConfig:Landroid/view/ViewConfiguration;

    .line 78
    iput-boolean p3, p0, Landroid/view/HapticScrollFeedbackProvider;->mDisabledIfViewPlaysScrollHaptics:Z

    .line 79
    return-void
.end method

.method private blacklist maybeUpdateCurrentConfig(III)V
    .registers 6
    .param p1, "deviceId"    # I
    .param p2, "source"    # I
    .param p3, "axis"    # I

    .line 137
    iget v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mAxis:I

    if-ne v0, p3, :cond_c

    iget v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mSource:I

    if-ne v0, p2, :cond_c

    iget v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mDeviceId:I

    if-eq v0, p1, :cond_35

    .line 138
    :cond_c
    iget-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mDisabledIfViewPlaysScrollHaptics:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    const/high16 v0, 0x400000

    if-ne p2, v0, :cond_20

    iget-object v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mViewConfig:Landroid/view/ViewConfiguration;

    .line 140
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->isViewBasedRotaryEncoderHapticScrollFeedbackEnabled()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 141
    iput-boolean v1, p0, Landroid/view/HapticScrollFeedbackProvider;->mHapticScrollFeedbackEnabled:Z

    .line 142
    return-void

    .line 144
    :cond_20
    iput p2, p0, Landroid/view/HapticScrollFeedbackProvider;->mSource:I

    .line 145
    iput p3, p0, Landroid/view/HapticScrollFeedbackProvider;->mAxis:I

    .line 146
    iput p1, p0, Landroid/view/HapticScrollFeedbackProvider;->mDeviceId:I

    .line 148
    iget-object v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mViewConfig:Landroid/view/ViewConfiguration;

    .line 149
    invoke-virtual {v0, p1, p3, p2}, Landroid/view/ViewConfiguration;->isHapticScrollFeedbackEnabled(III)Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mHapticScrollFeedbackEnabled:Z

    .line 150
    iput-boolean v1, p0, Landroid/view/HapticScrollFeedbackProvider;->mCanPlayLimitFeedback:Z

    .line 151
    iput v1, p0, Landroid/view/HapticScrollFeedbackProvider;->mTotalScrollPixels:I

    .line 152
    invoke-direct {p0, p1, p2, p3}, Landroid/view/HapticScrollFeedbackProvider;->updateTickIntervals(III)V

    .line 154
    :cond_35
    return-void
.end method

.method private blacklist updateTickIntervals(III)V
    .registers 5
    .param p1, "deviceId"    # I
    .param p2, "source"    # I
    .param p3, "axis"    # I

    .line 157
    iget-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mHapticScrollFeedbackEnabled:Z

    if-eqz v0, :cond_b

    .line 158
    iget-object v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mViewConfig:Landroid/view/ViewConfiguration;

    invoke-virtual {v0, p1, p3, p2}, Landroid/view/ViewConfiguration;->getHapticScrollFeedbackTickInterval(III)I

    move-result v0

    goto :goto_c

    .line 159
    :cond_b
    const/4 v0, 0x0

    :goto_c
    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTickIntervalPixels:I

    .line 160
    return-void
.end method


# virtual methods
.method public whitelist onScrollLimit(IIIZ)V
    .registers 7
    .param p1, "inputDeviceId"    # I
    .param p2, "source"    # I
    .param p3, "axis"    # I
    .param p4, "isStart"    # Z

    .line 110
    invoke-direct {p0, p1, p2, p3}, Landroid/view/HapticScrollFeedbackProvider;->maybeUpdateCurrentConfig(III)V

    .line 111
    iget-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mHapticScrollFeedbackEnabled:Z

    if-nez v0, :cond_8

    .line 112
    return-void

    .line 115
    :cond_8
    iget-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mCanPlayLimitFeedback:Z

    if-nez v0, :cond_d

    .line 116
    return-void

    .line 120
    :cond_d
    iget-object v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mView:Landroid/view/View;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 122
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mCanPlayLimitFeedback:Z

    .line 123
    return-void
.end method

.method public whitelist onScrollProgress(IIII)V
    .registers 7
    .param p1, "inputDeviceId"    # I
    .param p2, "source"    # I
    .param p3, "axis"    # I
    .param p4, "deltaInPixels"    # I

    .line 83
    invoke-direct {p0, p1, p2, p3}, Landroid/view/HapticScrollFeedbackProvider;->maybeUpdateCurrentConfig(III)V

    .line 84
    iget-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mHapticScrollFeedbackEnabled:Z

    if-nez v0, :cond_8

    .line 85
    return-void

    .line 90
    :cond_8
    if-eqz p4, :cond_d

    .line 91
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mCanPlayLimitFeedback:Z

    .line 94
    :cond_d
    iget v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTickIntervalPixels:I

    if-nez v0, :cond_12

    .line 96
    return-void

    .line 99
    :cond_12
    iget v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTotalScrollPixels:I

    add-int/2addr v0, p4

    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTotalScrollPixels:I

    .line 101
    iget v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTotalScrollPixels:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Landroid/view/HapticScrollFeedbackProvider;->mTickIntervalPixels:I

    if-lt v0, v1, :cond_2f

    .line 102
    iget v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTotalScrollPixels:I

    iget v1, p0, Landroid/view/HapticScrollFeedbackProvider;->mTickIntervalPixels:I

    rem-int/2addr v0, v1

    iput v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mTotalScrollPixels:I

    .line 104
    iget-object v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mView:Landroid/view/View;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 106
    :cond_2f
    return-void
.end method

.method public whitelist onSnapToItem(III)V
    .registers 6
    .param p1, "inputDeviceId"    # I
    .param p2, "source"    # I
    .param p3, "axis"    # I

    .line 127
    invoke-direct {p0, p1, p2, p3}, Landroid/view/HapticScrollFeedbackProvider;->maybeUpdateCurrentConfig(III)V

    .line 128
    iget-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mHapticScrollFeedbackEnabled:Z

    if-nez v0, :cond_8

    .line 129
    return-void

    .line 132
    :cond_8
    iget-object v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mView:Landroid/view/View;

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/HapticScrollFeedbackProvider;->mCanPlayLimitFeedback:Z

    .line 134
    return-void
.end method
