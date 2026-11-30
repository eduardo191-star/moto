.class public Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
.super Lcom/mediatek/boostfwk/scenario/BasicScenario;
.source "FrameScenario.java"


# instance fields
.field private blacklist mBoostStatus:I

.field private blacklist mChoreographer:Landroid/view/Choreographer;

.field private blacklist mFrameData:Landroid/view/Choreographer$FrameData;

.field private blacklist mFrameId:J

.field private blacklist mFrameStep:I

.field private blacklist mFrameTimeResult:J

.field private blacklist mIsDebug:Z

.field private blacklist mIsFling:Z

.field private blacklist mIsListenFrameHint:Z

.field private blacklist mIsPreAnim:Z

.field private blacklist mIsPreAnimEnable:Z

.field private blacklist mIsSFPEnable:Z

.field private blacklist mOrigFrameTimeNano:J

.field private blacklist mPacakgeName:Ljava/lang/String;

.field private blacklist mRenderThreadTid:I

.field protected blacklist mScenarioAction:I

.field private blacklist mThreadedRenderer:Landroid/view/ThreadedRenderer;

.field private blacklist mTraversalCallbackCount:I

.field private blacklist mViewBufferQueue:Landroid/graphics/BLASTBufferQueue;

.field private blacklist mVsyncDeadlineNanos:J

.field private blacklist mVsyncWakeupTimeNanos:J


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 76
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 53
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mRenderThreadTid:I

    .line 57
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsListenFrameHint:Z

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mThreadedRenderer:Landroid/view/ThreadedRenderer;

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsDebug:Z

    .line 68
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsFling:Z

    .line 69
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsPreAnim:Z

    .line 71
    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mTraversalCallbackCount:I

    .line 74
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mPacakgeName:Ljava/lang/String;

    .line 77
    const/4 v0, 0x2

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenario:I

    .line 78
    return-void
.end method

.method public constructor blacklist <init>(IIII)V
    .registers 6
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "boostStatus"    # I
    .param p4, "frameStep"    # I

    .line 88
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 53
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mRenderThreadTid:I

    .line 57
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsListenFrameHint:Z

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mThreadedRenderer:Landroid/view/ThreadedRenderer;

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsDebug:Z

    .line 68
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsFling:Z

    .line 69
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsPreAnim:Z

    .line 71
    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mTraversalCallbackCount:I

    .line 74
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mPacakgeName:Ljava/lang/String;

    .line 89
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenario:I

    .line 90
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenarioAction:I

    .line 91
    iput p3, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mBoostStatus:I

    .line 92
    iput p4, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameStep:I

    .line 93
    return-void
.end method

.method public constructor blacklist <init>(IIIJ)V
    .registers 7
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "boostStatus"    # I
    .param p4, "frameId"    # J

    .line 80
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 53
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mRenderThreadTid:I

    .line 57
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsListenFrameHint:Z

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mThreadedRenderer:Landroid/view/ThreadedRenderer;

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsDebug:Z

    .line 68
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsFling:Z

    .line 69
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsPreAnim:Z

    .line 71
    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mTraversalCallbackCount:I

    .line 74
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mPacakgeName:Ljava/lang/String;

    .line 81
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenario:I

    .line 82
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenarioAction:I

    .line 83
    iput p3, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mBoostStatus:I

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameStep:I

    .line 85
    iput-wide p4, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameId:J

    .line 86
    return-void
.end method


# virtual methods
.method public blacklist canInitRenderThreadId()Z
    .registers 3

    .line 155
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mRenderThreadTid:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist getBoostStatus()I
    .registers 2

    .line 233
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mBoostStatus:I

    return v0
.end method

.method public blacklist getChoreographer()Landroid/view/Choreographer;
    .registers 3

    .line 272
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mChoreographer:Landroid/view/Choreographer;

    .line 273
    .local v0, "tmpChoreographer":Landroid/view/Choreographer;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mChoreographer:Landroid/view/Choreographer;

    .line 274
    return-object v0
.end method

.method public blacklist getFrameData()Landroid/view/Choreographer$FrameData;
    .registers 2

    .line 278
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameData:Landroid/view/Choreographer$FrameData;

    return-object v0
.end method

.method public blacklist getFrameId()J
    .registers 3

    .line 241
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameId:J

    return-wide v0
.end method

.method public blacklist getFrameStep()I
    .registers 2

    .line 237
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameStep:I

    return v0
.end method

.method public blacklist getFrameTimeResult()J
    .registers 3

    .line 286
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameTimeResult:J

    return-wide v0
.end method

.method public blacklist getOrigFrameTime()J
    .registers 3

    .line 282
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mOrigFrameTimeNano:J

    return-wide v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 221
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mPacakgeName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRenderThreadTid()I
    .registers 2

    .line 245
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mRenderThreadTid:I

    return v0
.end method

.method public blacklist getScenarioAction()I
    .registers 2

    .line 229
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenarioAction:I

    return v0
.end method

.method public blacklist getThreadedRendererAndClear()Landroid/view/ThreadedRenderer;
    .registers 3

    .line 261
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mThreadedRenderer:Landroid/view/ThreadedRenderer;

    .line 262
    .local v0, "render":Landroid/view/ThreadedRenderer;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mThreadedRenderer:Landroid/view/ThreadedRenderer;

    .line 263
    return-object v0
.end method

.method public blacklist getTraversalCallbackCount()I
    .registers 2

    .line 249
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mTraversalCallbackCount:I

    return v0
.end method

.method public blacklist getViewBufferQueueAndClear()Landroid/graphics/BLASTBufferQueue;
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mViewBufferQueue:Landroid/graphics/BLASTBufferQueue;

    .line 150
    .local v0, "queue":Landroid/graphics/BLASTBufferQueue;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mViewBufferQueue:Landroid/graphics/BLASTBufferQueue;

    .line 151
    return-object v0
.end method

.method public blacklist getVsyncDeadlineNanos()J
    .registers 3

    .line 257
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mVsyncDeadlineNanos:J

    return-wide v0
.end method

.method public blacklist getVsyncWakeupTimeNanos()J
    .registers 3

    .line 253
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mVsyncWakeupTimeNanos:J

    return-wide v0
.end method

.method public blacklist isDebug()Z
    .registers 2

    .line 302
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsDebug:Z

    return v0
.end method

.method public blacklist isFling()Z
    .registers 2

    .line 268
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsFling:Z

    return v0
.end method

.method public blacklist isListenFrameHint()Z
    .registers 2

    .line 225
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsListenFrameHint:Z

    return v0
.end method

.method public blacklist isPreAnim()Z
    .registers 2

    .line 290
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsPreAnim:Z

    return v0
.end method

.method public blacklist isPreAnimEnable()Z
    .registers 2

    .line 298
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsPreAnimEnable:Z

    return v0
.end method

.method public blacklist isSFPEnable()Z
    .registers 2

    .line 294
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsSFPEnable:Z

    return v0
.end method

.method public blacklist resetTraversalCallbackCount()V
    .registers 2

    .line 165
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mTraversalCallbackCount:I

    .line 166
    return-void
.end method

.method public blacklist setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "action"    # I

    .line 96
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenarioAction:I

    .line 97
    return-object p0
.end method

.method public blacklist setBLASTBufferQueue(Landroid/graphics/BLASTBufferQueue;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "blastBufferQueue"    # Landroid/graphics/BLASTBufferQueue;

    .line 144
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mViewBufferQueue:Landroid/graphics/BLASTBufferQueue;

    .line 145
    return-object p0
.end method

.method public blacklist setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "boostStatus"    # I

    .line 101
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mBoostStatus:I

    .line 102
    return-object p0
.end method

.method public blacklist setChoreographer(Landroid/view/Choreographer;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "choreographer"    # Landroid/view/Choreographer;

    .line 175
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mChoreographer:Landroid/view/Choreographer;

    .line 176
    return-object p0
.end method

.method public blacklist setFling(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "isFling"    # Z

    .line 170
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsFling:Z

    .line 171
    return-object p0
.end method

.method public blacklist setFrameData(Landroid/view/Choreographer$FrameData;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "frameData"    # Landroid/view/Choreographer$FrameData;

    .line 180
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameData:Landroid/view/Choreographer$FrameData;

    .line 181
    return-object p0
.end method

.method public blacklist setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 3
    .param p1, "frameId"    # J

    .line 111
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameId:J

    .line 112
    return-object p0
.end method

.method public blacklist setFrameStep(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "frameStep"    # I

    .line 106
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameStep:I

    .line 107
    return-object p0
.end method

.method public blacklist setFrameTimeResult(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 3
    .param p1, "frameTimeResult"    # J

    .line 190
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mFrameTimeResult:J

    .line 191
    return-object p0
.end method

.method public blacklist setIsDebug(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "debug"    # Z

    .line 210
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsDebug:Z

    .line 211
    return-object p0
.end method

.method public blacklist setIsListenFrameHint(Z)V
    .registers 3
    .param p1, "listen"    # Z

    .line 159
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsListenFrameHint:Z

    if-eq p1, v0, :cond_6

    .line 160
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsListenFrameHint:Z

    .line 162
    :cond_6
    return-void
.end method

.method public blacklist setOrigFrameTimeNano(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 3
    .param p1, "origFrameTimeNano"    # J

    .line 185
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mOrigFrameTimeNano:J

    .line 186
    return-object p0
.end method

.method public blacklist setPackageName(Ljava/lang/String;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "pacakgeName"    # Ljava/lang/String;

    .line 216
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mPacakgeName:Ljava/lang/String;

    .line 217
    return-object p0
.end method

.method public blacklist setPreAnim(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "isPreAnim"    # Z

    .line 195
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsPreAnim:Z

    .line 196
    return-object p0
.end method

.method public blacklist setPreAnimEnable(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "enabled"    # Z

    .line 205
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsPreAnimEnable:Z

    .line 206
    return-object p0
.end method

.method public blacklist setRenderThreadId()Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2

    .line 126
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->canInitRenderThreadId()Z

    move-result v0

    if-nez v0, :cond_f

    .line 127
    const/4 v0, 0x3

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mScenarioAction:I

    .line 128
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mRenderThreadTid:I

    .line 130
    :cond_f
    return-object p0
.end method

.method public blacklist setSFPEnable(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "enabled"    # Z

    .line 200
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mIsSFPEnable:Z

    .line 201
    return-object p0
.end method

.method public blacklist setThreadedRenderer(Landroid/view/ThreadedRenderer;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "render"    # Landroid/view/ThreadedRenderer;

    .line 134
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mThreadedRenderer:Landroid/view/ThreadedRenderer;

    .line 135
    return-object p0
.end method

.method public blacklist setTraversalCallbackCount(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 2
    .param p1, "count"    # I

    .line 139
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mTraversalCallbackCount:I

    .line 140
    return-object p0
.end method

.method public blacklist setVsyncDeadline(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 3
    .param p1, "vsyncDeadlineNanos"    # J

    .line 121
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mVsyncDeadlineNanos:J

    .line 122
    return-object p0
.end method

.method public blacklist setVsyncWakeupTime(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 3
    .param p1, "vsyncWakeupTimeNanos"    # J

    .line 116
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->mVsyncWakeupTimeNanos:J

    .line 117
    return-object p0
.end method
