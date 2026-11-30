.class Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
.super Ljava/lang/Object;
.source "MbrainDebugManagerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/view/impl/MbrainDebugManagerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "T2Data"
.end annotation


# instance fields
.field private blacklist mAbnormal:I

.field private blacklist mAction:I

.field private blacklist mCurrentTimeMillis:J

.field private blacklist mDeliverEnd:J

.field private blacklist mDeliverStart:J

.field private blacklist mDeviceId:I

.field private blacklist mDispatchTime:J

.field private blacklist mDoFrameEnd:J

.field private blacklist mDoFrameStart:J

.field private blacklist mEventId:I

.field private blacklist mEventTime:J

.field private blacklist mInputFrameTime:J

.field private blacklist mOnVsyncFrameTime:J

.field private blacklist mOnVsyncTime:J

.field private blacklist mPostInputCallTime:J

.field private blacklist mPreEventId:I

.field private blacklist mReadTime:J

.field private blacklist mRefreshRate:I

.field private blacklist mSendTime:J

.field private blacklist mTotal:J

.field private blacklist mVsyncId:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAbnormal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAbnormal:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAction:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDeliverStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J
    .registers 3

    iget-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverStart:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEventTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J
    .registers 3

    iget-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPostInputCallTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J
    .registers 3

    iget-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPostInputCallTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmReadTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J
    .registers 3

    iget-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mReadTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTotal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J
    .registers 3

    iget-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mTotal:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmAbnormal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAbnormal:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAction:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCurrentTimeMillis(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mCurrentTimeMillis:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDeliverEnd(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverEnd:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDeliverStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverStart:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDeviceId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeviceId:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDispatchTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDispatchTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDoFrameEnd(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameEnd:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDoFrameStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameStart:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventId:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmEventTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmInputFrameTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mInputFrameTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmOnVsyncFrameTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncFrameTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmOnVsyncTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPostInputCallTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPostInputCallTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPreEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPreEventId:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmReadTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mReadTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRefreshRate(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mRefreshRate:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSendTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mSendTime:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTotal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mTotal:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmVsyncId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mVsyncId:J

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 4

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mCurrentTimeMillis:J

    .line 273
    const/4 v2, -0x1

    iput v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventId:I

    .line 274
    iput v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPreEventId:I

    .line 275
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mVsyncId:J

    .line 276
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mTotal:J

    .line 277
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventTime:J

    .line 278
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mReadTime:J

    .line 279
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDispatchTime:J

    .line 280
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mSendTime:J

    .line 281
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncTime:J

    .line 282
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncFrameTime:J

    .line 283
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameStart:J

    .line 284
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameEnd:J

    .line 285
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPostInputCallTime:J

    .line 286
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mInputFrameTime:J

    .line 287
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverStart:J

    .line 288
    iput-wide v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverEnd:J

    .line 289
    const/4 v0, -0x2

    iput v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeviceId:I

    .line 290
    iput v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAction:I

    .line 291
    iput v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mRefreshRate:I

    .line 292
    iput v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAbnormal:I

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist getCopy()Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
    .registers 4

    .line 323
    new-instance v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-direct {v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;-><init>()V

    .line 324
    .local v0, "t":Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mCurrentTimeMillis:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mCurrentTimeMillis:J

    .line 325
    iget v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventId:I

    iput v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventId:I

    .line 326
    iget v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPreEventId:I

    iput v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPreEventId:I

    .line 327
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mVsyncId:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mVsyncId:J

    .line 328
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mTotal:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mTotal:J

    .line 329
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventTime:J

    .line 330
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mReadTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mReadTime:J

    .line 331
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDispatchTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDispatchTime:J

    .line 332
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mSendTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mSendTime:J

    .line 333
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncTime:J

    .line 334
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncFrameTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncFrameTime:J

    .line 335
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameStart:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameStart:J

    .line 336
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameEnd:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameEnd:J

    .line 337
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPostInputCallTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPostInputCallTime:J

    .line 338
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mInputFrameTime:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mInputFrameTime:J

    .line 339
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverStart:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverStart:J

    .line 340
    iget-wide v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverEnd:J

    iput-wide v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverEnd:J

    .line 341
    iget v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeviceId:I

    iput v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeviceId:I

    .line 342
    iget v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAction:I

    iput v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAction:I

    .line 343
    iget v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mRefreshRate:I

    iput v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mRefreshRate:I

    .line 344
    iget v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAbnormal:I

    iput v1, v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAbnormal:I

    .line 345
    return-object v0
.end method

.method public blacklist getMBrainData()Ljava/lang/StringBuilder;
    .registers 6

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 296
    .local v0, "data":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mCurrentTimeMillis:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPreEventId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mVsyncId:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mTotal:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mEventTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mReadTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDispatchTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mSendTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mPostInputCallTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mOnVsyncFrameTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameStart:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mInputFrameTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverStart:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeliverEnd:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDoFrameEnd:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mDeviceId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAction:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mRefreshRate:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->mAbnormal:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    return-object v0
.end method
