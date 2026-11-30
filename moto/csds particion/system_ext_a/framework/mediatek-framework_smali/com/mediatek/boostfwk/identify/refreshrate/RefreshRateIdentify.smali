.class public Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;
.super Lcom/mediatek/boostfwk/identify/BaseIdentify;
.source "RefreshRateIdentify.java"

# interfaces
.implements Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;
.implements Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;
.implements Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;
.implements Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;
.implements Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "M-ProMotion"

.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;


# instance fields
.field private blacklist activityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field private blacklist mIsConfigInited:Z

.field private blacklist mIsSmoothFlingEnabled:Z

.field private blacklist mIsTouchScrollEnabled:Z

.field private blacklist mIsVeriableRefreshRateSupported:Z

.field private blacklist mPackageName:Ljava/lang/String;

.field private blacklist mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 70
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    .line 71
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->lock:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 3

    .line 92
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/BaseIdentify;-><init>()V

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->activityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 75
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    .line 76
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsConfigInited:Z

    .line 77
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsSmoothFlingEnabled:Z

    .line 78
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsTouchScrollEnabled:Z

    .line 79
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mPackageName:Ljava/lang/String;

    .line 93
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isVariableRefreshRateSupported()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    .line 94
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3SmoothFlingEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsSmoothFlingEnabled:Z

    .line 95
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3TouchScrollEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsTouchScrollEnabled:Z

    .line 97
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    const-string v1, "M-ProMotion"

    if-eqz v0, :cond_59

    .line 98
    const-string v0, "M-ProMotion is enabled"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    new-instance v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    .line 100
    invoke-static {}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->registerIMEStateListener(Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;)V

    .line 101
    invoke-static {}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->registerAudioStateListener(Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;)V

    .line 102
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->registerTouchEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;)V

    .line 103
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->registerScrollEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;)V

    .line 104
    invoke-static {}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->registerFrameStateListener(Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;)V

    goto :goto_5e

    .line 106
    :cond_59
    const-string v0, "M-ProMotion is disabled"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    :goto_5e
    return-void
.end method

.method private blacklist configInit(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 7
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 111
    if-eqz p1, :cond_5f

    .line 112
    const/4 v0, 0x0

    .line 113
    .local v0, "viewContext":Landroid/content/Context;
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getScenarioContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5c

    .line 114
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getScenarioContext()Landroid/content/Context;

    move-result-object v0

    .line 121
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mPackageName:Ljava/lang/String;

    .line 122
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mPackageName:Ljava/lang/String;

    if-nez v1, :cond_24

    if-eqz v0, :cond_24

    .line 123
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mPackageName:Ljava/lang/String;

    .line 127
    :cond_24
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mPackageName:Ljava/lang/String;

    const-string v3, "M-ProMotion"

    if-eqz v1, :cond_34

    sget-object v1, Lcom/mediatek/boostfwk/utils/Config;->SYSTEM_PACKAGE_ARRAY:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mPackageName:Ljava/lang/String;

    .line 128
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 129
    :cond_34
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    .line 130
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->setVeriableRefreshRateSupported(Z)V

    .line 131
    const-string v1, "App is not support"

    invoke-static {v3, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    :cond_40
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mPackageName:Ljava/lang/String;

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->isGameAPP(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 136
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    .line 137
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->setVeriableRefreshRateSupported(Z)V

    .line 138
    const-string v1, "Game is not support"

    invoke-static {v3, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    :cond_58
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsConfigInited:Z

    goto :goto_5f

    .line 116
    :cond_5c
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsConfigInited:Z

    .line 117
    return-void

    .line 143
    .end local v0    # "viewContext":Landroid/content/Context;
    :cond_5f
    :goto_5f
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;
    .registers 2

    .line 82
    sget-object v0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    if-nez v0, :cond_17

    .line 83
    sget-object v0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 84
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    if-nez v1, :cond_12

    .line 85
    new-instance v1, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    .line 87
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 89
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;

    return-object v0
.end method


# virtual methods
.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z
    .registers 6
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 147
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v0, :cond_47

    .line 148
    const-string v0, "Dispatch refresh rate scenario"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 150
    if-eqz p1, :cond_44

    .line 151
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/BasicScenario;->getScenario()I

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x1

    if-ne v0, v1, :cond_30

    .line 152
    move-object v0, p1

    check-cast v0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 154
    .local v0, "refreshRateScenario":Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsConfigInited:Z

    if-nez v1, :cond_1d

    .line 155
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->configInit(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    .line 158
    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getScenarioContext()Landroid/content/Context;

    move-result-object v1

    .line 159
    .local v1, "activityContext":Landroid/content/Context;
    if-eqz v1, :cond_43

    instance-of v3, v1, Landroid/app/Activity;

    if-eqz v3, :cond_43

    .line 160
    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v3, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->dispatchScenario(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    .line 161
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 162
    return v2

    .line 164
    .end local v0    # "refreshRateScenario":Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .end local v1    # "activityContext":Landroid/content/Context;
    :cond_30
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/BasicScenario;->getScenario()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_43

    .line 165
    move-object v0, p1

    check-cast v0, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 166
    .local v0, "eventScenario":Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->dispatchEvent(Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;)V

    .line 167
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 168
    return v2

    .line 164
    .end local v0    # "eventScenario":Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;
    :cond_43
    nop

    .line 172
    :cond_44
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 174
    :cond_47
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist onAudioMsgStatusUpdate(Z)V
    .registers 3
    .param p1, "isAudioMsgBegin"    # Z

    .line 200
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v0, :cond_9

    .line 201
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onVoiceDialogEvent(Z)V

    .line 203
    :cond_9
    return-void
.end method

.method public blacklist onFrameStateChange(JZ)V
    .registers 5
    .param p1, "frameId"    # J
    .param p3, "isOnVsyncCheck"    # Z

    .line 207
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v0, :cond_b

    if-eqz p3, :cond_b

    .line 208
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onFrameStateChange(J)V

    .line 210
    :cond_b
    return-void
.end method

.method public blacklist onInit(Landroid/view/Window;)V
    .registers 3
    .param p1, "window"    # Landroid/view/Window;

    .line 186
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v0, :cond_9

    .line 187
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onIMEInit(Landroid/view/Window;)V

    .line 189
    :cond_9
    return-void
.end method

.method public blacklist onScrollEvent()V
    .registers 2

    .line 214
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsTouchScrollEnabled:Z

    if-eqz v0, :cond_d

    .line 215
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onScrollEvent()V

    .line 217
    :cond_d
    return-void
.end method

.method public blacklist onTouchEvent(Landroid/view/MotionEvent;)V
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 179
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v0, :cond_9

    .line 180
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 182
    :cond_9
    return-void
.end method

.method public blacklist onVisibilityChange(Z)V
    .registers 3
    .param p1, "show"    # Z

    .line 193
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mIsVeriableRefreshRateSupported:Z

    if-eqz v0, :cond_9

    .line 194
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/refreshrate/RefreshRateIdentify;->mRefreshRatePolicy:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onIMEVisibilityChange(Z)V

    .line 196
    :cond_9
    return-void
.end method
