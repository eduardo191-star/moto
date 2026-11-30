.class public Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
.super Ljava/lang/Object;
.source "ScrollMbrainSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/info/ScrollMbrainSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "T3Data"
.end annotation


# instance fields
.field public blacklist mRenderTid:J

.field public blacklist mScrollEndTime:J

.field public blacklist mScrollStartTime:J

.field public blacklist mScrollType:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollStartTime:J

    .line 227
    iput-wide v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollEndTime:J

    .line 228
    iput-wide v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mRenderTid:J

    .line 229
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollType:I

    return-void
.end method


# virtual methods
.method public blacklist clear()V
    .registers 3

    .line 255
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollStartTime:J

    .line 256
    iput-wide v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollEndTime:J

    .line 257
    iput-wide v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mRenderTid:J

    .line 258
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollType:I

    .line 259
    return-void
.end method

.method public blacklist getCopy()Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
    .registers 4

    .line 246
    new-instance v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;-><init>()V

    .line 247
    .local v0, "t":Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
    iget-wide v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollStartTime:J

    iput-wide v1, v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollStartTime:J

    .line 248
    iget-wide v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollEndTime:J

    iput-wide v1, v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollEndTime:J

    .line 249
    iget-wide v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mRenderTid:J

    iput-wide v1, v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mRenderTid:J

    .line 250
    iget v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollType:I

    iput v1, v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollType:I

    .line 251
    return-object v0
.end method

.method public blacklist getMBrainData()Ljava/lang/StringBuilder;
    .registers 5

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 234
    .local v0, "data":Ljava/lang/StringBuilder;
    iget-wide v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollStartTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 235
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    iget-wide v2, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollEndTime:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 237
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    iget-wide v2, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mRenderTid:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 239
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    iget v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 241
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    return-object v0
.end method
