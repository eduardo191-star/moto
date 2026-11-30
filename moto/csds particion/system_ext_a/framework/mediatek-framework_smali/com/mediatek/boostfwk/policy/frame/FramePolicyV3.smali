.class public Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
.super Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;
.source "FramePolicyV3.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;,
        Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;,
        Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;
    }
.end annotation


# static fields
.field private static final blacklist CHECK_TIME_OFFSET_THRESHOLD_NS:J = 0x7a120L

.field private static final blacklist DEFAULT_FRAME_ID:J = -0x80000000L

.field private static final blacklist DEFAULT_FRAME_TIME:J = -0x1L

.field private static final blacklist ENBALE_FRAME_RESCUE:Z

.field private static final blacklist FRAME_STEP_BASIC:I = -0x1

.field private static final blacklist FRAME_STEP_DEFAULT:I = -0x1

.field private static final blacklist FRAME_STEP_DO_FRAME_ANIMATION:I = 0x3

.field private static final blacklist FRAME_STEP_DO_FRAME_INPUT:I = 0x2

.field private static final blacklist FRAME_STEP_DO_FRAME_TRAVERSAL:I = 0x4

.field private static final blacklist FRAME_STEP_VSYNC_FOR_APP_TO_INPUT:I = 0x1

.field private static final blacklist FRAME_STEP_VSYNC_FOR_SBE_TO_APP_VSYNC:I = 0x0

.field private static final blacklist LOCK:Ljava/lang/Object;

.field private static final blacklist MAX_WAITING_FRAME_COUNT:I = 0x5

.field public static final blacklist MSG_DELAY_STOP_HWUI_HINT:I = 0x9

.field public static final blacklist MSG_FRAME_BEGIN:I = 0x1

.field public static final blacklist MSG_FRAME_END:I = 0x2

.field public static final blacklist MSG_ON_VSYNC:I = 0x4

.field public static final blacklist MSG_REQUEST_VSYNC:I = 0x8

.field public static final blacklist MSG_RESCUE_HALF_VSYNC_CHECK:I = 0x3

.field public static final blacklist MSG_RESCUE_ONE_VSYNC_CHECK:I = 0x5

.field public static final blacklist MSG_RESCUE_PRE_ANIMATION_CHECK:I = 0xc

.field public static final blacklist MSG_RESCUE_SECOND_CHECK:I = 0xd

.field public static final blacklist MSG_RESCUE_TIME_OUT:I = 0x6

.field public static final blacklist MSG_SCROLL_END:I = 0xb

.field public static final blacklist MSG_SCROLL_START:I = 0xa

.field public static final blacklist MSG_UPDATE_RESCUE_FRAME_ID:I = 0x7

.field private static final blacklist NANOS_PER_MS:J = 0xf4240L

.field private static final blacklist NANOS_PER_MS_F:F = 1000000.0f

.field private static final blacklist NON_RENDER_THREAD_TID:I = -0x1

.field private static final blacklist NO_DRAW_FRAME_VSYNC_RATIO:D = 0.1

.field private static final blacklist PERF_RES_FPS_FBT_RESCUE_SBE_RESCUE:I = 0x203ca00

.field private static final blacklist PERF_RES_FPS_FPSGO_STOP_BOOST:I = 0x2004200

.field private static final blacklist PERF_RES_UX_SBE_RESCUE_ENHANS:I = 0x3004300

.field private static final blacklist PREFETCHER_FRAME_ID:J = -0x1L

.field private static final blacklist RESCUE_COUNT_DOWN_THRESHOLD:I = 0x1

.field private static final blacklist RESCUE_TO_NEXT_FRAME:Z = true

.field private static final blacklist RUNING_CHECK_STATUS_DEFAULT:I = 0x1

.field private static final blacklist RUNING_CHECK_STATUS_EXCUTED:I = 0x3

.field private static final blacklist RUNING_CHECK_STATUS_WAITING:I = 0x2

.field private static blacklist mDelayStopHWUIHintTime:J

.field private static blacklist mFrameIntervalTime:F

.field private static blacklist mFrameIntervalTimeNS:J

.field private static blacklist mFrameStep:I

.field private static blacklist mHalfVsyncCheckTime:F

.field private static blacklist mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

.field private static blacklist mIsAnimationStepEnd:Z

.field private static blacklist mIsPreAnimation:Z

.field private static blacklist mIsScrolling:Z

.field private static blacklist mIsTraversalStepEnd:Z

.field private static blacklist mNewPageStarted:Z

.field private static blacklist mOneVsyncCheckTime:F

.field private static final blacklist mRunningCheck:Ljava/lang/Runnable;

.field private static blacklist mRunningCheckMsgStatus:I


# instance fields
.field private final blacklist OBTIANVIEW_INFLATE_THRESHOLD:I

.field private final blacklist RESCUE_BUFFER_COUNT_THRESHOLD:I

.field private final blacklist RESCUE_DOFRAME_TIMEOUT_OUT_MS:J

.field private final blacklist RESCUE_SCROLLING_INFO_MAX:I

.field private final blacklist RESCUE_SCROLLING_INFO_MIN:I

.field private final blacklist RESCUE_WAIT_VSYNC_TIMEOUT_OUT_MS:J

.field private final blacklist SBE_RESCUE_TYPE_BUFFER_COUNT_FILTER:I

.field private final blacklist SBE_RESCUE_TYPE_COUNTINUE_RESCUE:I

.field private final blacklist SBE_RESCUE_TYPE_ENABLE_MARGIN:I

.field private final blacklist SBE_RESCUE_TYPE_MAX_ENHANCE:I

.field private final blacklist SBE_RESCUE_TYPE_OI:I

.field private final blacklist SBE_RESCUE_TYPE_PRE_ANIMATION:I

.field private final blacklist SBE_RESCUE_TYPE_RUNNING:I

.field private final blacklist SBE_RESCUE_TYPE_SECOND_RESCUE:I

.field private final blacklist SBE_RESCUE_TYPE_TRAVERSAL_DYNAMIC:I

.field private final blacklist SBE_RESCUE_TYPE_TRAVERSAL_OVER_VSYNC:I

.field private final blacklist SBE_RESCUE_TYPE_WAITING_ANIMATION_END:I

.field private final blacklist SBE_RESCUE_TYPE_WAITING_VSYNC:I

.field private final blacklist SBE_RESUCE_MODE_END:I

.field private final blacklist SBE_RESUCE_MODE_START:I

.field private final blacklist SBE_RESUCE_MODE_TO_QUEUE_END:I

.field private final blacklist SECOND_RESCUE_THRESHOLD:I

.field private final blacklist TRAVERSAL_THRESHOLD:I

.field private blacklist mBLASTBufferCount:I

.field private blacklist mBufferCountFilterBufferTimeNS:J

.field private blacklist mCheckTimeOffset:F

.field private volatile blacklist mCurFrameId:J

.field private blacklist mCurFrameRescueMode:I

.field private blacklist mCurFrameRescueType:I

.field private blacklist mCurFrameStartTimeNanos:J

.field private blacklist mCurFrameTraversalStartTimeNanos:J

.field private blacklist mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

.field private volatile blacklist mCurScrollingBufferFilterDropCount:I

.field private volatile blacklist mCurScrollingOIHintCount:I

.field private volatile blacklist mCurScrollingOIRescueCount:I

.field private volatile blacklist mCurScrollingRescueCount:I

.field private volatile blacklist mCurScrollingTraversalDropCount:I

.field private volatile blacklist mCurScrollingTraversalOverCount:I

.field private blacklist mDisableBufferCountFilterDy:Z

.field private blacklist mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

.field private blacklist mEnableOIDynamicRescue:Z

.field private blacklist mEnableTraversalDynamicRescue:Z

.field private blacklist mFrameHintMask:I

.field private blacklist mHasNextFrame:Z

.field private blacklist mLastFrameDurMS:J

.field private blacklist mLastFrameEndFrameId:J

.field private blacklist mLastFrameEndVsyncDeadLineNanos:J

.field private blacklist mLastFrameEndVsyncWakeupTimeNanos:J

.field private blacklist mLastValidFrameId:J

.field private blacklist mLastVsyncDeadLineTimeNanos:J

.field private blacklist mMainHandler:Landroid/os/Handler;

.field private blacklist mMsgCheckTime:J

.field private blacklist mRenderThreadTid:I

.field private blacklist mRescueCheckAgain:Z

.field private blacklist mRescueCheckByBufferCount:Z

.field private blacklist mRescueDoFrame:Z

.field private blacklist mRescueInfoOfScrollList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mRescueNextFrame:Z

.field private blacklist mRescuePreAnimation:Z

.field private volatile blacklist mRescueRunning:Z

.field private blacklist mRescueStrength:I

.field private blacklist mRescueStrengthWhenHint:I

.field private blacklist mRescueTargetTimeNS:J

.field private blacklist mRescueWhenWaitNextVsync:Z

.field private blacklist mRescuingFrameId:J

.field private blacklist mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

.field private blacklist mSecondRescueTimeMS:J

.field private blacklist mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

.field private blacklist mTouchRescueCheckPointOffset:F

.field private blacklist mTraversalOverTimeThreshold:F

.field private blacklist mTraversalOvertimeNS:J

.field private blacklist mUnlockPowerHandle:I

.field private volatile blacklist mUpdateFrameId:Z

.field private blacklist mUpdateStrength:Z

.field private blacklist mVsyncFrameId:J

.field private blacklist mVsyncTimeNanos:J

.field private volatile blacklist mWaitNextVsync:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$monTouchEventInternal(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;Landroid/view/MotionEvent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onTouchEventInternal(Landroid/view/MotionEvent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monVsyncInternal(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onVsyncInternal(JJ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
    .registers 1

    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputmRunningCheckMsgStatus(I)V
    .registers 1

    sput p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 88
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableFrameRescue()Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->ENBALE_FRAME_RESCUE:Z

    .line 89
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->LOCK:Ljava/lang/Object;

    .line 91
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    .line 142
    const/4 v0, 0x0

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    .line 143
    const-wide v1, 0x7fffffffffffffffL

    sput-wide v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTimeNS:J

    .line 144
    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    .line 145
    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mOneVsyncCheckTime:F

    .line 146
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDelayStopHWUIHintTime:J

    .line 147
    const/4 v0, -0x1

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    .line 148
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsAnimationStepEnd:Z

    .line 149
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    .line 150
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsScrolling:Z

    .line 151
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsPreAnimation:Z

    .line 153
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mNewPageStarted:Z

    .line 210
    const/4 v0, 0x1

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    .line 211
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$1;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$1;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheck:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 13

    .line 330
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;-><init>()V

    .line 114
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESUCE_MODE_END:I

    .line 115
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESUCE_MODE_START:I

    .line 116
    const/4 v2, 0x2

    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESUCE_MODE_TO_QUEUE_END:I

    .line 117
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    .line 120
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_WAITING_ANIMATION_END:I

    .line 121
    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_TRAVERSAL_OVER_VSYNC:I

    .line 122
    const/4 v3, 0x4

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_RUNNING:I

    .line 123
    const/16 v3, 0x8

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_COUNTINUE_RESCUE:I

    .line 124
    const/16 v3, 0x10

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_WAITING_VSYNC:I

    .line 125
    const/16 v4, 0x20

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_TRAVERSAL_DYNAMIC:I

    .line 126
    const/16 v4, 0x40

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_OI:I

    .line 127
    const/16 v4, 0x80

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_MAX_ENHANCE:I

    .line 128
    const/16 v4, 0x100

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_SECOND_RESCUE:I

    .line 129
    const/16 v4, 0x200

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_BUFFER_COUNT_FILTER:I

    .line 130
    const/16 v4, 0x400

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_PRE_ANIMATION:I

    .line 131
    const/16 v4, 0x800

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SBE_RESCUE_TYPE_ENABLE_MARGIN:I

    .line 132
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    .line 134
    const/4 v4, 0x3

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameHintMask:I

    .line 136
    const/16 v5, 0x32

    iput v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrength:I

    .line 137
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateStrength:Z

    .line 138
    const/4 v5, -0x1

    iput v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    .line 140
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUnlockPowerHandle:I

    .line 156
    iput v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRenderThreadTid:I

    .line 158
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    .line 159
    iput-object v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 163
    const-wide/16 v6, 0x46

    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->RESCUE_DOFRAME_TIMEOUT_OUT_MS:J

    .line 164
    const-wide/16 v6, 0x32

    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->RESCUE_WAIT_VSYNC_TIMEOUT_OUT_MS:J

    .line 166
    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->RESCUE_BUFFER_COUNT_THRESHOLD:I

    .line 167
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->SECOND_RESCUE_THRESHOLD:I

    .line 168
    const/4 v6, 0x5

    iput v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->OBTIANVIEW_INFLATE_THRESHOLD:I

    .line 169
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->TRAVERSAL_THRESHOLD:I

    .line 170
    const/high16 v6, 0x3fc00000    # 1.5f

    iput v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOverTimeThreshold:F

    .line 171
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mBLASTBufferCount:I

    .line 172
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    .line 173
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableOIDynamicRescue:Z

    .line 174
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 175
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    .line 176
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 177
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuePreAnimation:Z

    .line 178
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckByBufferCount:Z

    .line 179
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    .line 180
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateFrameId:Z

    .line 181
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWaitNextVsync:Z

    .line 182
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckAgain:Z

    .line 183
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHasNextFrame:Z

    .line 184
    const-wide/16 v6, -0x1

    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameStartTimeNanos:J

    .line 185
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameTraversalStartTimeNanos:J

    .line 186
    const-wide/32 v8, -0x80000000

    iput-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    .line 187
    iput-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    .line 188
    iput-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastValidFrameId:J

    .line 189
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndVsyncWakeupTimeNanos:J

    .line 190
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndVsyncDeadLineNanos:J

    .line 191
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameDurMS:J

    .line 192
    iput-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    .line 193
    iput-object v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMainHandler:Landroid/os/Handler;

    .line 194
    const-wide v10, 0x7fffffffffffffffL

    iput-wide v10, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMsgCheckTime:J

    .line 197
    iput-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mVsyncFrameId:J

    .line 198
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mVsyncTimeNanos:J

    .line 199
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastVsyncDeadLineTimeNanos:J

    .line 200
    const/4 v6, 0x0

    iput v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckTimeOffset:F

    .line 201
    iput-wide v10, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOvertimeNS:J

    .line 202
    const-wide/16 v6, 0x0

    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueTargetTimeNS:J

    .line 203
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mBufferCountFilterBufferTimeNS:J

    .line 204
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mSecondRescueTimeMS:J

    .line 205
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableBufferCountFilterDy:Z

    .line 221
    const v6, 0x3d4ccccd    # 0.05f

    iput v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTouchRescueCheckPointOffset:F

    .line 222
    iput-object v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 231
    const/4 v6, 0x6

    iput v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->RESCUE_SCROLLING_INFO_MAX:I

    .line 232
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->RESCUE_SCROLLING_INFO_MIN:I

    .line 244
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingRescueCount:I

    .line 245
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalOverCount:I

    .line 246
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIHintCount:I

    .line 247
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIRescueCount:I

    .line 248
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingBufferFilterDropCount:I

    .line 249
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalDropCount:I

    .line 250
    iput-object v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    .line 251
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    .line 331
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    if-gt v0, v2, :cond_de

    .line 332
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameHintMask:I

    goto :goto_109

    .line 334
    :cond_de
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    if-eqz v0, :cond_ec

    .line 335
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMainHandler:Landroid/os/Handler;

    .line 338
    :cond_ec
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->ENBALE_FRAME_RESCUE:Z

    if-eqz v0, :cond_100

    .line 341
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$2;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$2;-><init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 347
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->registerTouchEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;)V

    .line 350
    :cond_100
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/Config;->isBufferCountFilterFpsgo:Z

    if-eqz v0, :cond_109

    .line 351
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameHintMask:I

    or-int/2addr v0, v3

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameHintMask:I

    .line 354
    :cond_109
    :goto_109
    return-void
.end method

.method private blacklist adjustCheckTime(FF)F
    .registers 6
    .param p1, "defaultCheckTime"    # F
    .param p2, "offset"    # F

    .line 995
    const v0, 0x49742400    # 1000000.0f

    mul-float v1, p1, v0

    sub-float/2addr v1, p2

    div-float/2addr v1, v0

    .line 996
    .local v1, "checkTime":F
    const/4 v0, 0x0

    cmpl-float v2, v1, v0

    if-lez v2, :cond_d

    move v0, v1

    :cond_d
    return v0
.end method

.method private blacklist checkWhenRescueTimeOut()V
    .registers 5

    .line 1165
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2f

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    if-eqz v0, :cond_2f

    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_2f

    .line 1169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkWhenRescueTimeOut() rescue to frame end for frame->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1171
    return-void

    .line 1173
    :cond_2f
    const-string v0, "time out"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->shutdownSBERescue(Ljava/lang/String;)V

    .line 1174
    return-void
.end method

.method private blacklist clearAllCheckMsg()V
    .registers 3

    .line 887
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    if-eqz v0, :cond_1c

    .line 888
    const-string v0, "clearAllCheckMsg"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 889
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 890
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 891
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 893
    :cond_1c
    return-void
.end method

.method private blacklist clearRescueInfo()V
    .registers 4

    .line 1184
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    .line 1185
    const-wide/32 v1, -0x80000000

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    .line 1186
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 1187
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 1188
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    .line 1189
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 1190
    return-void
.end method

.method private blacklist dleayStopHwuiHint()V
    .registers 3

    .line 592
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    if-nez v0, :cond_a

    .line 593
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameHintMask:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateFrameTask(IZ)V

    .line 595
    :cond_a
    return-void
.end method

.method private blacklist doSBERescue(I)V
    .registers 9
    .param p1, "type"    # I

    .line 1126
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    .line 1128
    .local v0, "frameId":J
    const-wide/32 v2, -0x80000000

    cmp-long v2, v0, v2

    if-nez v2, :cond_19

    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    if-eqz v2, :cond_19

    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuePreAnimation:Z

    if-nez v2, :cond_19

    .line 1130
    const-string v2, "FramePolicy"

    const-string v3, "do not rescue beacause frameID=DEFAULT_FRAME_ID"

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 1131
    return-void

    .line 1133
    :cond_19
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    .line 1134
    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateStrength:Z

    if-eqz v2, :cond_3d

    .line 1135
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateStrength:Z

    .line 1136
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "change to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrength:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x3004300

    invoke-direct {p0, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->powerHintForRender(ILjava/lang/String;)V

    .line 1138
    :cond_3d
    const/4 v2, 0x1

    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    .line 1139
    const/4 v3, 0x2

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v4

    if-ge v3, v4, :cond_51

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    const-wide/16 v5, -0x1

    cmp-long v3, v3, v5

    if-nez v3, :cond_51

    .line 1141
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    .line 1143
    :cond_51
    const-string v3, ""

    .line 1144
    .local v3, "msg":Ljava/lang/String;
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_80

    .line 1145
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->generateRescueDebugStrFromType(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " curStep="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1148
    :cond_80
    iget v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    or-int/2addr v4, p1

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    .line 1150
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    if-eqz v4, :cond_9f

    .line 1151
    iget v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingRescueCount:I

    add-int/2addr v4, v2

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingRescueCount:I

    .line 1153
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v4

    iget-wide v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    invoke-virtual {v4, v5, v6}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->isObtianViewOrFlutter(J)Z

    move-result v4

    if-eqz v4, :cond_9f

    .line 1154
    iget v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIRescueCount:I

    add-int/2addr v4, v2

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIRescueCount:I

    .line 1158
    :cond_9f
    const v2, 0x203ca00

    invoke-direct {p0, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->powerHintForRender(ILjava/lang/String;)V

    .line 1159
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v4, 0x6

    invoke-virtual {v2, v4}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 1160
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-boolean v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-eqz v5, :cond_b4

    .line 1161
    const-wide/16 v5, 0x32

    goto :goto_b6

    :cond_b4
    const-wide/16 v5, 0x46

    .line 1160
    :goto_b6
    invoke-virtual {v2, v4, v5, v6}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 1162
    return-void
.end method

.method private blacklist drawFrameDelayTime()D
    .registers 8

    .line 1394
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_a

    .line 1395
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0

    .line 1397
    :cond_a
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->getRefreshRate()F

    move-result v0

    .line 1398
    .local v0, "refreshRate":F
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    float-to-double v1, v1

    float-to-double v3, v0

    const-wide v5, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v3, v5

    mul-double/2addr v1, v3

    .line 1399
    .local v1, "delayCheckTime":D
    return-wide v1
.end method

.method private blacklist generateRescueDebugStrFromType(I)Ljava/lang/String;
    .registers 5
    .param p1, "type"    # I

    .line 1193
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_108

    if-nez p1, :cond_8

    goto/16 :goto_108

    .line 1196
    :cond_8
    const-string v0, "Rescue for:"

    .line 1197
    .local v0, "result":Ljava/lang/String;
    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_21

    .line 1198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " waiting animation end |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1200
    :cond_21
    and-int/lit8 v1, p1, 0x8

    if-eqz v1, :cond_38

    .line 1201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " update frame id |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1203
    :cond_38
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_4f

    .line 1204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " running |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1206
    :cond_4f
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_66

    .line 1207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " traversal over vsync |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1209
    :cond_66
    and-int/lit8 v1, p1, 0x10

    if-eqz v1, :cond_7d

    .line 1210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " waiting vsync |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1212
    :cond_7d
    and-int/lit8 v1, p1, 0x20

    if-eqz v1, :cond_94

    .line 1213
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " traversal dynamic |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1215
    :cond_94
    and-int/lit8 v1, p1, 0x40

    if-eqz v1, :cond_ab

    .line 1216
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " obtainview |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1218
    :cond_ab
    and-int/lit16 v1, p1, 0x80

    if-eqz v1, :cond_c2

    .line 1219
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " max enhance |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1221
    :cond_c2
    and-int/lit16 v1, p1, 0x100

    if-eqz v1, :cond_d9

    .line 1222
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " second rescue |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1224
    :cond_d9
    and-int/lit16 v1, p1, 0x200

    if-eqz v1, :cond_f0

    .line 1225
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " buffer count filter |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1227
    :cond_f0
    and-int/lit16 v1, p1, 0x400

    if-eqz v1, :cond_107

    .line 1228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pre-animation |"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1230
    :cond_107
    return-object v0

    .line 1194
    .end local v0    # "result":Ljava/lang/String;
    :cond_108
    :goto_108
    const-string v0, ""

    return-object v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
    .registers 2

    .line 319
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    if-nez v0, :cond_17

    .line 320
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 321
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    if-nez v1, :cond_12

    .line 322
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    .line 324
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 326
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    return-object v0
.end method

.method private blacklist getRenderThreadTid()I
    .registers 3

    .line 1403
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRenderThreadTid:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_f

    .line 1404
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRenderThreadTid()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRenderThreadTid:I

    .line 1406
    :cond_f
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRenderThreadTid:I

    return v0
.end method

.method private blacklist halfVsyncRescueCheck()V
    .registers 5

    .line 1009
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_36

    .line 1010
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "halfVsyncRescueCheck="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 1013
    :cond_36
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_96

    goto :goto_92

    .line 1046
    :pswitch_3d
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    if-eqz v0, :cond_92

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    if-nez v0, :cond_92

    .line 1047
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 1048
    const/16 v0, 0x20

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    goto :goto_92

    .line 1040
    :pswitch_4d
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsAnimationStepEnd:Z

    if-nez v0, :cond_92

    .line 1041
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 1042
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    goto :goto_92

    .line 1015
    :pswitch_57
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 1016
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_68

    .line 1017
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getLastFrameCapacity()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    .line 1019
    :cond_68
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    if-eqz v0, :cond_89

    .line 1021
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    const-wide/32 v2, -0x80000000

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_81

    .line 1022
    const/4 v0, 0x4

    .line 1023
    .local v0, "rescueType":I
    sget-boolean v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsPreAnimation:Z

    if-eqz v2, :cond_7d

    .line 1024
    or-int/lit16 v0, v0, 0x400

    .line 1026
    :cond_7d
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 1027
    .end local v0    # "rescueType":I
    goto :goto_86

    .line 1028
    :cond_81
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->rescueCheckAgain()V

    .line 1029
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 1031
    :goto_86
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    goto :goto_8e

    .line 1033
    :cond_89
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 1035
    :goto_8e
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    .line 1036
    nop

    .line 1054
    :cond_92
    :goto_92
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1055
    return-void

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_57
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_3d
    .end packed-switch
.end method

.method private blacklist initialRescueStrengthOnce(F)V
    .registers 5
    .param p1, "refreshRate"    # F

    .line 1234
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrength:I

    .line 1235
    .local v0, "old":I
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrength:I

    .line 1237
    .local v1, "result":I
    const/high16 v2, 0x42820000    # 65.0f

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_d

    .line 1238
    const/16 v1, 0x32

    goto :goto_15

    .line 1239
    :cond_d
    const/high16 v2, 0x42be0000    # 95.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_15

    .line 1240
    const/16 v1, 0x32

    .line 1242
    :cond_15
    :goto_15
    if-eq v1, v0, :cond_1c

    .line 1243
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrength:I

    .line 1244
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateStrength:Z

    .line 1246
    :cond_1c
    return-void
.end method

.method private blacklist invalidVsync(J)Z
    .registers 5
    .param p1, "vsyncDeadlineNanos"    # J

    .line 901
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_f

    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndVsyncDeadLineNanos:J

    cmp-long v0, p1, v0

    if-gtz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private blacklist mappingStepForDoFrame(I)I
    .registers 3
    .param p1, "step"    # I

    .line 664
    packed-switch p1, :pswitch_data_c

    .line 672
    :pswitch_3
    const/4 v0, -0x1

    return v0

    .line 670
    :pswitch_5
    const/4 v0, 0x4

    return v0

    .line 668
    :pswitch_7
    const/4 v0, 0x3

    return v0

    .line 666
    :pswitch_9
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_9
        :pswitch_7
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist onDoFrameBegin(J)V
    .registers 7
    .param p1, "frameId"    # J

    .line 427
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 428
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDoFrameBegin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 431
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateBasicFrameInfo(JJ)V

    .line 432
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->setFrameStep(I)V

    .line 433
    const-wide/32 v1, -0x80000000

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    .line 434
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    const/4 v2, 0x2

    if-eqz v1, :cond_4c

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMainHandler:Landroid/os/Handler;

    if-eqz v1, :cond_4c

    .line 436
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    if-ne v1, v2, :cond_43

    .line 437
    const-string v1, "remove check "

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 438
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMainHandler:Landroid/os/Handler;

    sget-object v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheck:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 440
    :cond_43
    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    .line 441
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMsgCheckTime:J

    .line 443
    :cond_4c
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    if-lt v2, v0, :cond_55

    .line 444
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 446
    :cond_55
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-nez v0, :cond_61

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    if-eqz v0, :cond_77

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableFrameRescue:Z

    if-nez v0, :cond_77

    .line 447
    :cond_61
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    if-ge v2, v0, :cond_6b

    .line 449
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateRescueFrameId()V

    goto :goto_77

    .line 451
    :cond_6b
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 455
    :cond_77
    :goto_77
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 456
    return-void
.end method

.method private blacklist onDoFrameEnd(JJ)V
    .registers 24
    .param p1, "vsyncWakeUpTime"    # J
    .param p3, "vsyncDeadlineNanos"    # J

    .line 459
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_20

    .line 460
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onDoFrameEnd="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 462
    :cond_20
    const/4 v3, -0x1

    sput v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    .line 463
    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    iput-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    .line 464
    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_33

    .line 465
    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    iput-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastValidFrameId:J

    .line 467
    :cond_33
    cmp-long v3, v1, v5

    if-lez v3, :cond_3e

    .line 469
    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndVsyncWakeupTimeNanos:J

    .line 470
    move-wide/from16 v3, p3

    iput-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndVsyncDeadLineNanos:J

    goto :goto_40

    .line 467
    :cond_3e
    move-wide/from16 v3, p3

    .line 472
    :goto_40
    iget-wide v7, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameStartTimeNanos:J

    .line 473
    .local v7, "curFrameStartTimeNanos":J
    const-wide/32 v9, -0x80000000

    const-wide/16 v11, -0x1

    invoke-direct {v0, v9, v10, v11, v12}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateBasicFrameInfo(JJ)V

    .line 475
    const/4 v9, 0x0

    iput-boolean v9, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckByBufferCount:Z

    .line 477
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v13

    .line 478
    .local v13, "curTimeNanos":J
    sub-long v11, v13, v7

    .line 479
    .local v11, "frameTimeNS":J
    cmp-long v10, v11, v5

    if-lez v10, :cond_5f

    const-wide/32 v17, 0xf4240

    div-long v17, v11, v17

    move-wide/from16 v9, v17

    goto :goto_60

    :cond_5f
    move-wide v9, v5

    :goto_60
    iput-wide v9, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameDurMS:J

    .line 482
    iget v9, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    const-string v10, " "

    const/16 v16, 0x1

    if-eqz v9, :cond_e2

    .line 483
    iget v9, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    invoke-direct {v0, v9}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->generateRescueDebugStrFromType(I)Ljava/lang/String;

    move-result-object v9

    const-string v15, "FramePolicy"

    invoke-static {v15, v9}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    sget-boolean v9, Lcom/mediatek/boostfwk/utils/Config;->isBufferCountFilterSBE:Z

    if-eqz v9, :cond_b5

    iget-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mBufferCountFilterBufferTimeNS:J

    cmp-long v1, v1, v5

    if-lez v1, :cond_b5

    iget-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mBufferCountFilterBufferTimeNS:J

    cmp-long v1, v11, v1

    if-ltz v1, :cond_b5

    iget v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    const/4 v2, 0x2

    and-int/2addr v1, v2

    if-nez v1, :cond_b5

    .line 487
    iget v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingBufferFilterDropCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingBufferFilterDropCount:I

    .line 488
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_b5

    .line 489
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buffer count lead to drop "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mBufferCountFilterBufferTimeNS:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    :cond_b5
    iget v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    const/4 v2, 0x2

    and-int/2addr v1, v2

    if-eqz v1, :cond_cb

    .line 496
    iget-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameTraversalStartTimeNanos:J

    sub-long v1, v13, v1

    .line 499
    .local v1, "traversal2FrameEndTime":J
    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOvertimeNS:J

    cmp-long v5, v1, v5

    if-lez v5, :cond_cb

    .line 500
    iget v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalDropCount:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalDropCount:I

    .line 503
    .end local v1    # "traversal2FrameEndTime":J
    :cond_cb
    iget-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    if-eqz v1, :cond_e2

    iget v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_e2

    .line 506
    iget-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameTraversalStartTimeNanos:J

    sub-long v1, v13, v1

    .line 507
    .restart local v1    # "traversal2FrameEndTime":J
    sget-wide v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTimeNS:J

    cmp-long v5, v1, v5

    if-gez v5, :cond_e2

    .line 508
    const/4 v5, 0x0

    iput-boolean v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    .line 513
    .end local v1    # "traversal2FrameEndTime":J
    :cond_e2
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameTraversalStartTimeNanos:J

    .line 514
    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mBufferCountFilterBufferTimeNS:J

    .line 516
    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    cmp-long v5, v5, v1

    if-lez v5, :cond_100

    .line 517
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v1

    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    invoke-virtual {v1, v5, v6}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->isObtianViewOrFlutter(J)Z

    move-result v1

    if-eqz v1, :cond_100

    .line 518
    iget v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIHintCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIHintCount:I

    .line 520
    :cond_100
    const/4 v1, 0x0

    iput v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    .line 522
    iget-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    const-wide/16 v5, -0x1

    cmp-long v1, v1, v5

    if-eqz v1, :cond_10e

    .line 523
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearAllCheckMsg()V

    .line 526
    :cond_10e
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/Config;->isSecondRescue:Z

    if-eqz v1, :cond_119

    .line 527
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 530
    :cond_119
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    if-eqz v1, :cond_183

    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMainHandler:Landroid/os/Handler;

    if-eqz v1, :cond_183

    .line 531
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_145

    .line 532
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Check should post check "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 535
    :cond_145
    const-wide/16 v1, 0x0

    cmp-long v1, v11, v1

    if-lez v1, :cond_17a

    long-to-float v1, v11

    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    const v5, 0x49742400    # 1000000.0f

    mul-float/2addr v2, v5

    cmpg-float v1, v1, v2

    if-gez v1, :cond_17a

    .line 536
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMainHandler:Landroid/os/Handler;

    sget-object v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheck:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 537
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMainHandler:Landroid/os/Handler;

    sget-object v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheck:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v1

    .line 538
    .local v1, "added":Z
    const/4 v2, 0x2

    sput v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    .line 539
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMsgCheckTime:J

    .line 540
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_179

    if-eqz v1, :cond_179

    .line 541
    const-string v2, "post check "

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 543
    .end local v1    # "added":Z
    :cond_179
    goto :goto_183

    .line 544
    :cond_17a
    sput v16, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    .line 545
    const-wide v1, 0x7fffffffffffffffL

    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMsgCheckTime:J

    .line 549
    :cond_183
    :goto_183
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    const/4 v2, 0x2

    if-ge v2, v1, :cond_1b9

    .line 550
    const/4 v1, 0x0

    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsAnimationStepEnd:Z

    .line 552
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    if-nez v1, :cond_19f

    iget-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    if-nez v1, :cond_199

    iget-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-eqz v1, :cond_19f

    .line 555
    :cond_199
    const-string v1, "frame end-no draw"

    invoke-direct {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->shutdownSBERescue(Ljava/lang/String;)V

    goto :goto_1a8

    .line 556
    :cond_19f
    iget-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-eqz v1, :cond_1a8

    .line 561
    const-string v1, "do not update frame id"

    invoke-direct {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->shutdownSBERescue(Ljava/lang/String;)V

    .line 564
    :cond_1a8
    :goto_1a8
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 565
    iput-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 566
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    .line 568
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableFrameRescue:Z

    if-nez v1, :cond_1b7

    .line 569
    sput-boolean v16, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    const/4 v1, 0x0

    goto :goto_1d8

    .line 568
    :cond_1b7
    const/4 v1, 0x0

    goto :goto_1d8

    .line 572
    :cond_1b9
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 573
    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 572
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 575
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWaitNextVsync:Z

    .line 576
    iget-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHasNextFrame:Z

    if-eqz v1, :cond_1d5

    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableFrameRescue:Z

    if-nez v1, :cond_1d5

    .line 577
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->requestVsync()V

    .line 578
    sput-boolean v16, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    .line 580
    :cond_1d5
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHasNextFrame:Z

    .line 582
    :goto_1d8
    sget-boolean v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableFrameRescue:Z

    if-eqz v2, :cond_1e7

    .line 583
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    .line 584
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v2, 0x9

    sget-wide v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDelayStopHWUIHintTime:J

    invoke-virtual {v1, v2, v5, v6}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 587
    :cond_1e7
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 588
    return-void
.end method

.method private blacklist onDoFrameEndInternal(J)V
    .registers 5
    .param p1, "frameId"    # J

    .line 834
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 835
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDoFrameEndInternal frameId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 837
    :cond_1a
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsAnimationStepEnd:Z

    .line 839
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    if-nez v1, :cond_2e

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    if-nez v1, :cond_29

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-eqz v1, :cond_2e

    .line 842
    :cond_29
    const-string v1, "frame end-no draw"

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->shutdownSBERescue(Ljava/lang/String;)V

    .line 845
    :cond_2e
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 846
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    .line 848
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 849
    return-void
.end method

.method private blacklist onObtainViewOrInflate()V
    .registers 2

    .line 785
    const-string v0, "onObtainViewOrInflate"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 787
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearAllCheckMsg()V

    .line 788
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 789
    const/16 v0, 0xc0

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 790
    return-void
.end method

.method private blacklist onScrollStateChangeInternal(Z)V
    .registers 6
    .param p1, "scrolling"    # Z

    .line 733
    const/4 v0, 0x0

    if-eqz p1, :cond_14

    .line 734
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mNewPageStarted:Z

    if-eqz v1, :cond_c

    .line 735
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 737
    :cond_c
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    invoke-direct {v1, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;-><init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll-IA;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    goto :goto_7f

    .line 739
    :cond_14
    const/4 v1, 0x0

    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mNewPageStarted:Z

    .line 741
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    if-eqz v2, :cond_7d

    .line 742
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    const/4 v3, 0x6

    if-lt v2, v3, :cond_29

    .line 743
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 746
    :cond_29
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingRescueCount:I

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fputmRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V

    .line 747
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIRescueCount:I

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fputmOIRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V

    .line 748
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIHintCount:I

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fputmOIHintCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V

    .line 749
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingBufferFilterDropCount:I

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fputmBufferFilterFrameDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V

    .line 751
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalDropCount:I

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fputmTraversalDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V

    .line 753
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalOverCount:I

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fputmTraversalOverCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V

    .line 755
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingRescueCount:I

    .line 756
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIRescueCount:I

    .line 757
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingOIHintCount:I

    .line 758
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingBufferFilterDropCount:I

    .line 759
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalDropCount:I

    .line 760
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalOverCount:I

    .line 762
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 763
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_7d

    .line 764
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->tryUpdateDyRescue()V

    .line 767
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/Config;->isBufferCountFilterSBE:Z

    if-eqz v1, :cond_7d

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableBufferCountFilterDy:Z

    if-nez v1, :cond_7d

    .line 768
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateBufferCountFilter()V

    .line 772
    :cond_7d
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurRescueInfoOfScrolling:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    .line 774
    :goto_7f
    return-void
.end method

.method private blacklist onTouchEventInternal(Landroid/view/MotionEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 357
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCoreServiceReady:Z

    if-eqz v0, :cond_3d

    if-eqz p1, :cond_3d

    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckPoint:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3d

    .line 361
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v0

    const/high16 v1, 0x42b40000    # 90.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_19

    goto :goto_3d

    .line 369
    :cond_19
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_3e

    :pswitch_21
    goto :goto_3c

    .line 377
    :pswitch_22
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3c

    .line 378
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckPoint:F

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateLimitVsyncTime(F)V

    goto :goto_3c

    .line 371
    :pswitch_2e
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3c

    .line 372
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckPoint:F

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTouchRescueCheckPointOffset:F

    sub-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateLimitVsyncTime(F)V

    .line 384
    :cond_3c
    :goto_3c
    return-void

    .line 362
    :cond_3d
    :goto_3d
    return-void

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_2e
        :pswitch_22
        :pswitch_21
        :pswitch_22
    .end packed-switch
.end method

.method private blacklist onVsyncInternal(JJ)V
    .registers 7
    .param p1, "frameId"    # J
    .param p3, "vsyncDeadlineNanos"    # J

    .line 863
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWaitNextVsync:Z

    if-nez v0, :cond_e

    .line 864
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_d

    .line 865
    const-string v0, "this vsync is later than doframe, the doframe is end"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 867
    :cond_d
    return-void

    .line 869
    :cond_e
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_40

    .line 870
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onVsyncInternal frameId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mRescueCheckByBufferCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckByBufferCount:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 873
    :cond_40
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mVsyncFrameId:J

    .line 874
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mVsyncTimeNanos:J

    .line 876
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    const/4 v1, 0x0

    if-eqz v0, :cond_57

    .line 877
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->setFrameStep(I)V

    .line 878
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckByBufferCount:Z

    if-nez v0, :cond_57

    .line 879
    invoke-direct {p0, p3, p4}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->rescueCheck(J)V

    .line 882
    :cond_57
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWaitNextVsync:Z

    .line 883
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 884
    return-void
.end method

.method private blacklist oneVsyncRescueCheck()V
    .registers 4

    .line 1058
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-nez v0, :cond_17

    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    if-ne v0, v1, :cond_17

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    if-nez v0, :cond_17

    .line 1060
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 1061
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 1062
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    goto :goto_26

    .line 1063
    :cond_17
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    if-eqz v0, :cond_26

    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    if-gt v0, v1, :cond_26

    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_26

    .line 1067
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    .line 1070
    :cond_26
    :goto_26
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_68

    .line 1071
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "oneVsyncRescueCheck mFrameStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mRescueNextFrame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mRescueDoFrame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frameId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1075
    :cond_68
    return-void
.end method

.method private blacklist perfLockAcquire([I)V
    .registers 5
    .param p1, "resList"    # [I

    .line 1410
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_16

    .line 1411
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHandle:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHandle:I

    .line 1412
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 1414
    :cond_16
    return-void
.end method

.method private blacklist perfLockAcquireUnlock([I)V
    .registers 5
    .param p1, "resList"    # [I

    .line 1417
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_f

    .line 1418
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUnlockPowerHandle:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUnlockPowerHandle:I

    .line 1420
    :cond_f
    return-void
.end method

.method private blacklist powerHintForRender(ILjava/lang/String;)V
    .registers 24
    .param p1, "cmd"    # I
    .param p2, "tagMsg"    # Ljava/lang/String;

    .line 1255
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->getRenderThreadTid()I

    move-result v11

    .line 1256
    .local v11, "renderThreadTid":I
    const/high16 v2, -0x80000000

    const-string v3, "FramePolicy"

    if-ne v11, v2, :cond_32

    .line 1257
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearRescueInfo()V

    .line 1258
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_31

    .line 1259
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "cancel rescue: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1261
    :cond_31
    return-void

    .line 1263
    :cond_32
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_7d

    .line 1264
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hint for ["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v12, p2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "] renderId="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " cur_frameId="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " re_frameId="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " strength="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7f

    .line 1263
    :cond_7d
    move-object/from16 v12, p2

    .line 1268
    :goto_7f
    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_1ea

    .line 1354
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_1e5

    .line 1355
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "not surpport for cmd = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1e5

    .line 1345
    :sswitch_9f
    const v2, 0x3004300

    iget v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrength:I

    filled-new-array {v2, v3}, [I

    move-result-object v2

    .line 1346
    .local v2, "enhance":[I
    invoke-direct {v0, v2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->perfLockAcquireUnlock([I)V

    .line 1347
    goto/16 :goto_1e5

    .line 1270
    .end local v2    # "enhance":[I
    :sswitch_ad
    iget-wide v13, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuingFrameId:J

    .line 1271
    .local v13, "rescueFrameId":J
    const-wide/32 v15, -0x80000000

    cmp-long v3, v13, v15

    if-eqz v3, :cond_ed

    const-wide/16 v3, -0x1

    cmp-long v5, v13, v3

    if-nez v5, :cond_ed

    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    cmp-long v3, v5, v3

    if-eqz v3, :cond_ed

    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    cmp-long v3, v13, v3

    if-gtz v3, :cond_ed

    iget v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    if-ne v3, v2, :cond_ed

    .line 1279
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearRescueInfo()V

    .line 1280
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_1e5

    .line 1281
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "do not rescue frameEndFrameId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    goto/16 :goto_1e5

    .line 1285
    :cond_ed
    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    cmp-long v3, v3, v15

    if-eqz v3, :cond_122

    iget-boolean v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    if-eqz v3, :cond_122

    iget-boolean v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateFrameId:Z

    if-nez v3, :cond_122

    .line 1288
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearRescueInfo()V

    .line 1289
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_11a

    .line 1290
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "do not rescue running mCurFrameId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 1292
    :cond_11a
    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    .line 1293
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->rescueCheckAgain()V

    .line 1294
    goto/16 :goto_1e5

    .line 1297
    :cond_122
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/Config;->isBufferCountFilterSBE:Z

    const/4 v4, 0x2

    if-eqz v3, :cond_14e

    iget-boolean v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableBufferCountFilterDy:Z

    if-nez v3, :cond_14e

    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    cmp-long v3, v5, v15

    if-eqz v3, :cond_14e

    iget v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    if-eqz v3, :cond_14e

    iget v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    and-int/lit8 v3, v3, 0x40

    if-nez v3, :cond_14e

    iget v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    and-int/lit8 v3, v3, 0x4

    if-nez v3, :cond_14e

    .line 1302
    iget-object v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getBufferCountFromProducer()I

    move-result v3

    .line 1303
    .local v3, "bufferCount":I
    if-le v3, v4, :cond_14e

    .line 1304
    invoke-direct {v0, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->rescueCheckAgainForBufferCountFilter(I)Z

    .line 1305
    goto/16 :goto_1e5

    .line 1308
    .end local v3    # "bufferCount":I
    :cond_14e
    iget v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    invoke-direct {v0, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateRescueTypeWithPageType(I)I

    move-result v3

    iput v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    .line 1310
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v3

    if-le v3, v4, :cond_15f

    .line 1311
    iget v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    goto :goto_161

    :cond_15f
    const/16 v3, 0x32

    :goto_161
    move v5, v3

    .line 1313
    .local v5, "strength":I
    const-wide/16 v17, 0x0

    cmp-long v3, v13, v17

    if-gtz v3, :cond_16b

    const-wide/16 v3, 0x1

    goto :goto_16c

    :cond_16b
    move-wide v3, v13

    .line 1314
    .local v3, "frameId":J
    :goto_16c
    iget v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    if-nez v6, :cond_178

    .line 1316
    const-wide v3, 0x7fffffffffffffffL

    move-wide/from16 v19, v3

    goto :goto_193

    .line 1317
    :cond_178
    iget v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    if-ne v6, v2, :cond_191

    iget v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_191

    iget-wide v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastValidFrameId:J

    cmp-long v2, v6, v17

    if-lez v2, :cond_191

    .line 1323
    iget-wide v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastValidFrameId:J

    const-wide/16 v8, 0x2

    add-long v3, v6, v8

    move-wide/from16 v19, v3

    goto :goto_193

    .line 1327
    :cond_191
    move-wide/from16 v19, v3

    .end local v3    # "frameId":J
    .local v19, "frameId":J
    :goto_193
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    iget v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    iget-wide v7, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueTargetTimeNS:J

    move v3, v11

    move-wide/from16 v9, v19

    invoke-virtual/range {v2 .. v10}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkNotifySbeRescue(IIIIJJ)V

    .line 1333
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/Config;->isSecondRescue:Z

    if-eqz v2, :cond_1e5

    iget-wide v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mSecondRescueTimeMS:J

    cmp-long v2, v2, v17

    if-lez v2, :cond_1e5

    iget-wide v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    cmp-long v2, v2, v15

    if-eqz v2, :cond_1e5

    iget v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    if-eqz v2, :cond_1e5

    iget v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_1e5

    iget v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    and-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_1e5

    iget v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    and-int/lit16 v2, v2, 0x100

    if-nez v2, :cond_1e5

    .line 1339
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v3, 0xd

    invoke-virtual {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 1340
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-wide v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mSecondRescueTimeMS:J

    invoke-virtual {v2, v3, v6, v7}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_1e5

    .line 1349
    .end local v5    # "strength":I
    .end local v13    # "rescueFrameId":J
    .end local v19    # "frameId":J
    :sswitch_1d6
    filled-new-array {v1, v11}, [I

    move-result-object v3

    .line 1350
    .local v3, "perf_lock_rsc":[I
    invoke-direct {v0, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->perfLockAcquire([I)V

    .line 1351
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableMTKScrollingPolicy(Z)V

    .line 1352
    nop

    .line 1359
    .end local v3    # "perf_lock_rsc":[I
    :cond_1e5
    :goto_1e5
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1360
    return-void

    nop

    :sswitch_data_1ea
    .sparse-switch
        0x2004200 -> :sswitch_1d6
        0x203ca00 -> :sswitch_ad
        0x3004300 -> :sswitch_9f
    .end sparse-switch
.end method

.method private blacklist preAnimationCheck()V
    .registers 5

    .line 1080
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsPreAnimation:Z

    if-eqz v0, :cond_3a

    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    const-wide/32 v2, -0x80000000

    cmp-long v0, v0, v2

    if-nez v0, :cond_3a

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 1082
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 1083
    const-string v0, "preAnimationCheck"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 1084
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuePreAnimation:Z

    .line 1085
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 1086
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getLastFrameCapacity()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    .line 1087
    const/16 v0, 0x404

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 1088
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    .line 1089
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescuePreAnimation:Z

    .line 1090
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1092
    :cond_3a
    return-void
.end method

.method private blacklist requestVsyncInternal()V
    .registers 4

    .line 852
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1c

    .line 853
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestVsyncInternal frameId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 855
    :cond_1c
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    if-eqz v0, :cond_28

    .line 856
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    invoke-virtual {v0}, Landroid/view/DisplayEventReceiver;->scheduleVsync()V

    .line 857
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWaitNextVsync:Z

    .line 859
    :cond_28
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 860
    return-void
.end method

.method private declared-synchronized blacklist rescueCheck(J)V
    .registers 21
    .param p1, "vsyncDeadlineNanos"    # J

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    monitor-enter p0

    .line 910
    :try_start_5
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableFrameRescue:Z

    if-nez v0, :cond_15f

    .line 911
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v4, 0x2

    if-le v0, v4, :cond_20

    .line 912
    invoke-direct/range {p0 .. p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->invalidVsync(J)Z

    move-result v0

    if-nez v0, :cond_15f

    iget-boolean v0, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    if-nez v0, :cond_15f

    iget-boolean v0, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-eqz v0, :cond_20

    goto/16 :goto_15f

    .line 930
    .end local p0    # "this":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
    :cond_20
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_78

    .line 931
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "rescueCheck frameId= "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " vsyncTime="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mVsyncTimeNanos:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " frameStartTime="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameStartTimeNanos:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " runningCheck="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckTimeOffset:F

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 936
    :cond_78
    iput-wide v2, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastVsyncDeadLineTimeNanos:J

    .line 938
    iget-wide v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mVsyncTimeNanos:J

    .line 939
    .local v5, "vsyncTimeNanos":J
    iget-wide v7, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameStartTimeNanos:J

    .line 940
    .local v7, "curFrameStartTimeNanos":J
    const-wide/16 v9, 0x0

    .line 941
    .local v9, "frameOffset":J
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    iget v11, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckTimeOffset:F

    add-float/2addr v0, v11

    .line 942
    .local v0, "halfCheckTime":F
    sget v11, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mOneVsyncCheckTime:F

    iget v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckTimeOffset:F

    add-float/2addr v11, v12

    .line 944
    .local v11, "oneVsyncCheckTime":F
    const-wide/16 v12, 0x0

    cmp-long v14, v7, v12

    if-lez v14, :cond_a6

    sub-long v14, v5, v7

    move-wide v9, v14

    const-wide/32 v16, 0x7a120

    cmp-long v14, v14, v16

    if-lez v14, :cond_a6

    .line 948
    long-to-float v14, v9

    invoke-direct {v1, v0, v14}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->adjustCheckTime(FF)F

    move-result v14

    move v0, v14

    .line 949
    long-to-float v14, v9

    invoke-direct {v1, v11, v14}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->adjustCheckTime(FF)F

    move-result v14

    move v11, v14

    .line 952
    :cond_a6
    const/4 v14, 0x0

    iput-boolean v14, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    .line 953
    sget-boolean v14, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    if-eqz v14, :cond_dd

    iget-wide v14, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    const-wide/32 v16, -0x80000000

    cmp-long v14, v14, v16

    if-eqz v14, :cond_c2

    iget-wide v14, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    cmp-long v12, v14, v12

    if-gez v12, :cond_dd

    iget-wide v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    cmp-long v12, v12, v16

    if-eqz v12, :cond_dd

    :cond_c2
    sget v12, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRunningCheckMsgStatus:I

    if-ne v12, v4, :cond_dd

    .line 958
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-wide v14, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMsgCheckTime:J

    sub-long/2addr v12, v14

    const-wide/16 v14, 0x1

    cmp-long v12, v12, v14

    if-ltz v12, :cond_dd

    .line 959
    const/4 v12, 0x1

    iput-boolean v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    .line 960
    const-wide v12, 0x7fffffffffffffffL

    iput-wide v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mMsgCheckTime:J

    .line 964
    :cond_dd
    iget-object v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v13, 0x6

    invoke-virtual {v12, v13}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 966
    sget-boolean v12, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v12, :cond_107

    .line 967
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "send msg with half:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " one:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 971
    :cond_107
    iget-boolean v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWaitNextVsync:Z

    if-nez v12, :cond_12f

    iget-boolean v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckAgain:Z

    if-eqz v12, :cond_110

    goto :goto_12f

    .line 987
    :cond_110
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_15a

    .line 988
    const-string v4, "FramePolicy"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "rescue check when mWaitNextVsync="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-boolean v13, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWaitNextVsync:Z

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4, v12}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15a

    .line 972
    :cond_12f
    :goto_12f
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v12

    if-le v12, v4, :cond_138

    .line 973
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearAllCheckMsg()V

    .line 975
    :cond_138
    iget-boolean v4, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueRunning:Z

    if-eqz v4, :cond_140

    .line 976
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->halfVsyncRescueCheck()V

    goto :goto_14d

    .line 979
    :cond_140
    iget-object v4, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 980
    const/4 v13, 0x3

    invoke-virtual {v12, v13}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v12

    float-to-long v13, v0

    .line 979
    invoke-virtual {v4, v12, v13, v14}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 984
    :goto_14d
    iget-object v4, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v12, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 985
    const/4 v13, 0x5

    invoke-virtual {v12, v13}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v12

    float-to-long v13, v11

    .line 984
    invoke-virtual {v4, v12, v13, v14}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 991
    :cond_15a
    :goto_15a
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V
    :try_end_15d
    .catchall {:try_start_5 .. :try_end_15d} :catchall_1b6

    .line 992
    monitor-exit p0

    return-void

    .line 914
    .end local v0    # "halfCheckTime":F
    .end local v5    # "vsyncTimeNanos":J
    .end local v7    # "curFrameStartTimeNanos":J
    .end local v9    # "frameOffset":J
    .end local v11    # "oneVsyncCheckTime":F
    :cond_15f
    :goto_15f
    :try_start_15f
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1ab

    .line 915
    const-string v0, "FramePolicy"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "rescue check when mDisableFrameRescue="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-boolean v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableFrameRescue:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mRescueDoFrame="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mRescueWhenWaitNextVsync="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mLastVsyncWakeupTimeNanos="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndVsyncDeadLineNanos:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " vsyncWakeupTimeNanos="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 921
    :cond_1ab
    invoke-direct/range {p0 .. p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->invalidVsync(J)Z

    move-result v0

    if-eqz v0, :cond_1b4

    .line 926
    const/4 v0, -0x1

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I
    :try_end_1b4
    .catchall {:try_start_15f .. :try_end_1b4} :catchall_1b6

    .line 928
    :cond_1b4
    monitor-exit p0

    return-void

    .line 909
    .end local p1    # "vsyncDeadlineNanos":J
    :catchall_1b6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private blacklist rescueCheckAgain()V
    .registers 5

    .line 1000
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckAgain:Z

    .line 1003
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastVsyncDeadLineTimeNanos:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_10

    .line 1004
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    goto :goto_12

    :cond_10
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastVsyncDeadLineTimeNanos:J

    .line 1003
    :goto_12
    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->rescueCheck(J)V

    .line 1005
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckAgain:Z

    .line 1006
    return-void
.end method

.method private blacklist rescueCheckAgainForBufferCountFilter(I)Z
    .registers 5
    .param p1, "bufferCount"    # I

    .line 1363
    add-int/lit8 v0, p1, -0x2

    int-to-float v0, v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    mul-float/2addr v0, v1

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckTimeOffset:F

    .line 1365
    add-int/lit8 v0, p1, -0x1

    int-to-float v0, v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    mul-float/2addr v0, v1

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    sub-float/2addr v0, v1

    const v1, 0x49742400    # 1000000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mBufferCountFilterBufferTimeNS:J

    .line 1367
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_4d

    .line 1368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "do not rescue buffer count->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mCurFrameId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckTimeOffset:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 1371
    :cond_4d
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearRescueInfo()V

    .line 1372
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->rescueCheckAgain()V

    .line 1373
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueCheckByBufferCount:Z

    .line 1374
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckTimeOffset:F

    .line 1375
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist resetDynamicRescue()V
    .registers 2

    .line 1475
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    .line 1476
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableOIDynamicRescue:Z

    .line 1477
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableBufferCountFilterDy:Z

    .line 1478
    return-void
.end method

.method private blacklist secondRescueCheck()V
    .registers 5

    .line 1100
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    const-wide/32 v2, -0x80000000

    cmp-long v0, v0, v2

    if-eqz v0, :cond_16

    .line 1101
    const-string v0, "secondRescueCheck"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 1102
    const/16 v0, 0x100

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 1103
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1105
    :cond_16
    return-void
.end method

.method private blacklist setFrameStep(I)V
    .registers 5
    .param p1, "step"    # I

    .line 678
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    if-le p1, v0, :cond_2c

    .line 679
    sput p1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    .line 680
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2c

    .line 681
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "new step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frameId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 684
    :cond_2c
    return-void
.end method

.method private blacklist shutdownSBERescue(Ljava/lang/String;)V
    .registers 4
    .param p1, "tagMsg"    # Ljava/lang/String;

    .line 1177
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    .line 1178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shutdown "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " curStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x203ca00

    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->powerHintForRender(ILjava/lang/String;)V

    .line 1180
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearRescueInfo()V

    .line 1181
    return-void
.end method

.method private blacklist tryUpdateDyRescue()V
    .registers 9

    .line 793
    const/4 v0, 0x0

    .line 794
    .local v0, "rescueCount":I
    const/4 v1, 0x0

    .line 795
    .local v1, "oiRescueCount":I
    const/4 v2, 0x0

    .line 796
    .local v2, "oiHintCount":I
    const/4 v3, 0x0

    .line 797
    .local v3, "tDropCount":I
    const/4 v4, 0x0

    .line 798
    .local v4, "tOverCount":I
    iget-object v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    invoke-virtual {v5}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_31

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    .line 799
    .local v6, "scrolling":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;
    invoke-static {v6}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fgetmRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I

    move-result v7

    add-int/2addr v0, v7

    .line 800
    invoke-static {v6}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fgetmOIRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I

    move-result v7

    add-int/2addr v1, v7

    .line 801
    invoke-static {v6}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fgetmOIHintCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I

    move-result v7

    add-int/2addr v2, v7

    .line 802
    invoke-static {v6}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fgetmTraversalDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I

    move-result v7

    add-int/2addr v3, v7

    .line 803
    invoke-static {v6}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fgetmTraversalOverCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I

    move-result v7

    add-int/2addr v4, v7

    .line 804
    .end local v6    # "scrolling":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;
    goto :goto_b

    .line 805
    :cond_31
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableOIDynamicRescue:Z

    .line 806
    sget-boolean v5, Lcom/mediatek/boostfwk/utils/Config;->isOICheckpoint:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_40

    sub-int v5, v2, v1

    const/4 v7, 0x5

    if-gt v5, v7, :cond_40

    .line 808
    iput-boolean v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableOIDynamicRescue:Z

    .line 810
    :cond_40
    sget-boolean v5, Lcom/mediatek/boostfwk/utils/Config;->isTraversalDynamicCheckpoint:Z

    const/4 v7, 0x3

    if-eqz v5, :cond_4d

    iget-boolean v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    if-nez v5, :cond_4d

    if-le v3, v7, :cond_4d

    .line 813
    iput-boolean v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    .line 815
    :cond_4d
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getTraversalRescueCheckPoint()F

    move-result v5

    .line 816
    .local v5, "tCheck":F
    if-lt v4, v7, :cond_60

    .line 817
    const v6, 0x3f333333    # 0.7f

    cmpl-float v7, v5, v6

    if-lez v7, :cond_5b

    goto :goto_5c

    :cond_5b
    move v6, v5

    :goto_5c
    invoke-direct {p0, v6}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateOneVsyncCheckTime(F)V

    goto :goto_63

    .line 819
    :cond_60
    invoke-direct {p0, v5}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateOneVsyncCheckTime(F)V

    .line 822
    :goto_63
    sget-boolean v6, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v6, :cond_b5

    .line 823
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "tryUpdateRescueCheckPoint rescueCount:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " oiRescueCount:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " tRescueCount:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " oiHintCount:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " OIDy:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableOIDynamicRescue:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " trversalDy:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableTraversalDynamicRescue:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "FramePolicy"

    invoke-static {v7, v6}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 828
    :cond_b5
    return-void
.end method

.method private blacklist updateBasicFrameInfo(JJ)V
    .registers 5
    .param p1, "curFrameId"    # J
    .param p3, "frameTimeNanos"    # J

    .line 605
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    .line 606
    iput-wide p3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameStartTimeNanos:J

    .line 607
    return-void
.end method

.method private blacklist updateBufferCountFilter()V
    .registers 5

    .line 777
    const/4 v0, 0x0

    .line 778
    .local v0, "bufferCountDrop":I
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueInfoOfScrollList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;

    .line 779
    .local v2, "scroll":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;
    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->-$$Nest$fgetmBufferFilterFrameDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I

    move-result v3

    add-int/2addr v0, v3

    .line 780
    .end local v2    # "scroll":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;
    goto :goto_7

    .line 781
    :cond_19
    if-lez v0, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableBufferCountFilterDy:Z

    .line 782
    return-void
.end method

.method private blacklist updateFrameTask(IZ)V
    .registers 5
    .param p1, "mask"    # I
    .param p2, "add"    # Z

    .line 598
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1c

    .line 599
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateFrameTask mask="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    :cond_1c
    invoke-static {p1, p2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateSBEMask(IZ)I

    move-result v0

    invoke-static {v0}, Landroid/view/ThreadedRenderer;->needFrameCompleteHint(I)V

    .line 602
    return-void
.end method

.method private blacklist updateLimitVsyncTime(F)V
    .registers 7
    .param p1, "checkPoint"    # F

    .line 1501
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    mul-float/2addr v0, p1

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    double-to-float v0, v0

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    .line 1503
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getTraversalRescueCheckPoint()F

    move-result v0

    .line 1504
    .local v0, "traversalCheckPoint":F
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateOneVsyncCheckTime(F)V

    .line 1505
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    sub-float/2addr v1, v2

    const v2, 0x49742400    # 1000000.0f

    mul-float/2addr v1, v2

    float-to-long v3, v1

    iput-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueTargetTimeNS:J

    .line 1507
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getTraversalThreshold()F

    move-result v1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOverTimeThreshold:F

    .line 1508
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOverTimeThreshold:F

    cmpg-float v1, v1, v0

    if-gez v1, :cond_2b

    .line 1509
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOverTimeThreshold:F

    .line 1511
    :cond_2b
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOverTimeThreshold:F

    mul-float/2addr v1, v3

    mul-float/2addr v1, v2

    float-to-long v3, v1

    iput-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOvertimeNS:J

    .line 1513
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    mul-float/2addr v1, v2

    float-to-long v1, v1

    sput-wide v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTimeNS:J

    .line 1514
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    float-to-long v1, v1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mSecondRescueTimeMS:J

    .line 1515
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_8a

    .line 1516
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update 1/2 checkpoint:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " limit vsync time:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueTargetTimeNS:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mOneVsyncCheckTime:F

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mTraversalOvertimeNS:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FramePolicy"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1520
    :cond_8a
    return-void
.end method

.method private blacklist updateOneVsyncCheckTime(F)V
    .registers 4
    .param p1, "traversalCheckPoint"    # F

    .line 1523
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    mul-float/2addr v0, p1

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mOneVsyncCheckTime:F

    .line 1525
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mOneVsyncCheckTime:F

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHalfVsyncCheckTime:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_11

    .line 1526
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mOneVsyncCheckTime:F

    .line 1528
    :cond_11
    return-void
.end method

.method private blacklist updateRescueFrameId()V
    .registers 6

    .line 1108
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_20

    .line 1109
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    .line 1110
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v4, 0x2

    if-le v0, v4, :cond_13

    .line 1111
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    .line 1113
    :cond_13
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateFrameId:Z

    .line 1114
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 1115
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUpdateFrameId:Z

    .line 1116
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 1117
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueStrengthWhenHint:I

    goto :goto_2b

    .line 1118
    :cond_20
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    if-eqz v0, :cond_2b

    .line 1119
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueNextFrame:Z

    .line 1120
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->doSBERescue(I)V

    .line 1121
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    .line 1123
    :cond_2b
    :goto_2b
    return-void
.end method

.method private blacklist updateRescueTypeWithPageType(I)I
    .registers 6
    .param p1, "rescueType"    # I

    .line 1379
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isAOSPPageDesign()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_38

    .line 1382
    :cond_d
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getScrollCommonHwuiMode()I

    move-result v0

    .line 1383
    .local v0, "mode":I
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v1

    .line 1384
    .local v1, "refreshRate":F
    const/high16 v2, 0x42740000    # 61.0f

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_1f

    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_35

    :cond_1f
    cmpl-float v2, v1, v2

    const/high16 v3, 0x42b60000    # 91.0f

    if-lez v2, :cond_2d

    cmpg-float v2, v1, v3

    if-gtz v2, :cond_2d

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_35

    :cond_2d
    cmpl-float v2, v1, v3

    if-lez v2, :cond_37

    and-int/lit8 v2, v0, 0x4

    if-nez v2, :cond_37

    .line 1388
    :cond_35
    or-int/lit16 p1, p1, 0x800

    .line 1390
    :cond_37
    return p1

    .line 1380
    .end local v0    # "mode":I
    .end local v1    # "refreshRate":F
    :cond_38
    :goto_38
    return p1
.end method


# virtual methods
.method public blacklist doFrameHint(ZJJJ)V
    .registers 10
    .param p1, "isBegin"    # Z
    .param p2, "frameId"    # J
    .param p4, "vsyncWakeUpTime"    # J
    .param p6, "vsyncDeadlineNanos"    # J

    .line 413
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 414
    return-void

    .line 416
    :cond_5
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vsync is begin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    :cond_2b
    if-eqz p1, :cond_31

    .line 420
    invoke-direct {p0, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onDoFrameBegin(J)V

    goto :goto_34

    .line 422
    :cond_31
    invoke-direct {p0, p4, p5, p6, p7}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onDoFrameEnd(JJ)V

    .line 424
    :goto_34
    return-void
.end method

.method public blacklist doFrameStepHint(ZI)V
    .registers 12
    .param p1, "isBegin"    # Z
    .param p2, "step"    # I

    .line 615
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 616
    return-void

    .line 618
    :cond_5
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mEnableOIDynamicRescue:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1c

    const/4 v0, 0x7

    if-ne p2, v0, :cond_1c

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_1c

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    if-nez v0, :cond_1c

    .line 622
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onObtainViewOrInflate()V

    .line 623
    return-void

    .line 626
    :cond_1c
    const/4 v0, 0x3

    const/16 v3, 0xc

    const/4 v4, 0x1

    if-eqz p1, :cond_70

    .line 627
    if-ne p2, v4, :cond_60

    iget-wide v5, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameId:J

    const-wide/32 v7, -0x80000000

    cmp-long v5, v5, v7

    if-nez v5, :cond_60

    .line 630
    sput-boolean v4, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsPreAnimation:Z

    .line 631
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    float-to-long v4, v0

    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameDurMS:J

    sub-long/2addr v4, v6

    .line 632
    .local v4, "delay":J
    cmp-long v0, v4, v1

    if-lez v0, :cond_5f

    .line 633
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 634
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v0, v3, v4, v5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 635
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_5f

    .line 636
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "send msg to check pre-animation "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    .end local v4    # "delay":J
    :cond_5f
    goto :goto_a6

    .line 640
    :cond_60
    invoke-direct {p0, p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mappingStepForDoFrame(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->setFrameStep(I)V

    .line 641
    if-ne p2, v0, :cond_a6

    .line 642
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameTraversalStartTimeNanos:J

    goto :goto_a6

    .line 646
    :cond_70
    if-ne p2, v4, :cond_7d

    .line 647
    sput-boolean v4, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsAnimationStepEnd:Z

    .line 648
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsPreAnimation:Z

    .line 649
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    goto :goto_a6

    .line 650
    :cond_7d
    if-ne p2, v0, :cond_a6

    .line 651
    sput-boolean v4, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mIsTraversalStepEnd:Z

    .line 653
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v0

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameRescueType:I

    invoke-virtual {v0, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateFrameStatus(IZ)I

    .line 654
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameTraversalStartTimeNanos:J

    sub-long/2addr v5, v7

    .line 655
    .local v5, "tDur":J
    iget-wide v7, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurFrameTraversalStartTimeNanos:J

    cmp-long v0, v7, v1

    if-lez v0, :cond_a6

    sget-wide v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTimeNS:J

    const-wide/32 v2, 0xf4240

    add-long/2addr v0, v2

    cmp-long v0, v5, v0

    if-lez v0, :cond_a6

    .line 657
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalOverCount:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCurScrollingTraversalOverCount:I

    .line 661
    .end local v5    # "tDur":J
    :cond_a6
    :goto_a6
    return-void
.end method

.method protected blacklist handleMessageInternal(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 271
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_48

    goto :goto_47

    .line 311
    :pswitch_6
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->secondRescueCheck()V

    .line 312
    goto :goto_47

    .line 308
    :pswitch_a
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->preAnimationCheck()V

    .line 309
    goto :goto_47

    .line 305
    :pswitch_e
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onScrollStateChangeInternal(Z)V

    .line 306
    goto :goto_47

    .line 302
    :pswitch_13
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onScrollStateChangeInternal(Z)V

    .line 303
    goto :goto_47

    .line 299
    :pswitch_18
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->dleayStopHwuiHint()V

    .line 300
    goto :goto_47

    .line 293
    :pswitch_1c
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->requestVsyncInternal()V

    .line 294
    goto :goto_47

    .line 290
    :pswitch_20
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateRescueFrameId()V

    .line 291
    goto :goto_47

    .line 296
    :pswitch_24
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->checkWhenRescueTimeOut()V

    .line 297
    goto :goto_47

    .line 287
    :pswitch_28
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->oneVsyncRescueCheck()V

    .line 288
    goto :goto_47

    .line 281
    :pswitch_2c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_47

    .line 282
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;

    .line 283
    .local v0, "info":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;
    iget-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;->frameId:J

    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;->vsyncDeadlineTime:J

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onVsyncInternal(JJ)V

    .line 284
    .end local v0    # "info":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;
    goto :goto_47

    .line 278
    :pswitch_3c
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->halfVsyncRescueCheck()V

    .line 279
    goto :goto_47

    .line 275
    :pswitch_40
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mLastFrameEndFrameId:J

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->onDoFrameEndInternal(J)V

    .line 276
    goto :goto_47

    .line 273
    :pswitch_46
    nop

    .line 316
    :cond_47
    :goto_47
    return-void

    :pswitch_data_48
    .packed-switch 0x1
        :pswitch_46
        :pswitch_40
        :pswitch_3c
        :pswitch_2c
        :pswitch_28
        :pswitch_24
        :pswitch_20
        :pswitch_1c
        :pswitch_18
        :pswitch_13
        :pswitch_e
        :pswitch_a
        :pswitch_6
    .end packed-switch
.end method

.method protected blacklist initCoreServiceInternal()V
    .registers 5

    .line 388
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 389
    .local v0, "pkgName":Ljava/lang/String;
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 390
    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;-><init>(Landroid/os/Looper;I)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    .line 391
    invoke-super {p0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->initCoreServiceInternal()V

    .line 392
    return-void
.end method

.method public blacklist initLimitTime(F)Z
    .registers 5
    .param p1, "frameIntervalTime"    # F

    .line 399
    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1f

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    cmpl-float v1, p1, v1

    if-eqz v1, :cond_1f

    .line 400
    sput p1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    .line 401
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckPoint:F

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateLimitVsyncTime(F)V

    .line 402
    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, p1

    float-to-long v1, v1

    sput-wide v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDelayStopHWUIHintTime:J

    .line 403
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v1

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->initialRescueStrengthOnce(F)V

    .line 407
    :cond_1f
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->ENBALE_FRAME_RESCUE:Z

    if-eqz v1, :cond_2f

    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    if-eqz v1, :cond_2f

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameIntervalTime:F

    cmpl-float v0, v1, v0

    if-eqz v0, :cond_2f

    const/4 v0, 0x1

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    return v0
.end method

.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 1482
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_b

    .line 1483
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mUnlockPowerHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 1485
    :cond_b
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    if-eqz v0, :cond_17

    .line 1486
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameHintMask:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateFrameTask(IZ)V

    .line 1487
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    .line 1490
    :cond_17
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->clearAllCheckMsg()V

    .line 1491
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mDisableFrameRescue:Z

    .line 1492
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 1457
    invoke-super {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->onChange(Landroid/content/Context;)V

    .line 1458
    const/4 v0, 0x2

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    if-ge v0, v1, :cond_f

    .line 1459
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCheckPoint:F

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateLimitVsyncTime(F)V

    .line 1462
    :cond_f
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mNewPageStarted:Z

    .line 1463
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->resetDynamicRescue()V

    .line 1465
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueDoFrame:Z

    if-nez v0, :cond_1d

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mRescueWhenWaitNextVsync:Z

    if-eqz v0, :cond_22

    .line 1466
    :cond_1d
    const-string v0, "page change"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->shutdownSBERescue(Ljava/lang/String;)V

    .line 1470
    :cond_22
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 1471
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 1472
    return-void
.end method

.method public blacklist onDisplayRefreshRateChanged(IFF)V
    .registers 4
    .param p1, "displayId"    # I
    .param p2, "refreshRate"    # F
    .param p3, "frameIntervalNanos"    # F

    .line 1251
    invoke-direct {p0, p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->initialRescueStrengthOnce(F)V

    .line 1252
    return-void
.end method

.method public blacklist onRequestNextVsync()V
    .registers 3

    .line 688
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    if-eqz v0, :cond_32

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCoreServiceReady:Z

    if-nez v0, :cond_9

    goto :goto_32

    .line 691
    :cond_9
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    if-nez v0, :cond_13

    .line 692
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 694
    :cond_13
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_1e

    .line 695
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->requestVsync()V

    goto :goto_31

    .line 698
    :cond_1e
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameStep:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_2f

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 699
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->isPreAnimationRunning()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 700
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->requestVsync()V

    goto :goto_31

    .line 702
    :cond_2f
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mHasNextFrame:Z

    .line 705
    :goto_31
    return-void

    .line 689
    :cond_32
    :goto_32
    return-void
.end method

.method public blacklist onScrollStateChange(Z)V
    .registers 4
    .param p1, "scrolling"    # Z

    .line 720
    invoke-super {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->onScrollStateChange(Z)V

    .line 721
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1f

    .line 722
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onScrollStateChange scroll="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 724
    :cond_1f
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mListenFrameHint:Z

    if-eqz v0, :cond_30

    .line 725
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 726
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mFrameHintMask:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->updateFrameTask(IZ)V

    .line 729
    :cond_30
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    if-eqz p1, :cond_37

    const/16 v1, 0xa

    goto :goto_39

    :cond_37
    const/16 v1, 0xb

    :goto_39
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessage(I)Z

    .line 730
    return-void
.end method

.method public blacklist requestVsync()V
    .registers 3

    .line 708
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 709
    return-void

    .line 711
    :cond_5
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 712
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 714
    :cond_14
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 715
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessage(I)Z

    .line 716
    return-void
.end method
