.class public Lcom/mediatek/anr/MessageLogger$MessageInfo;
.super Ljava/lang/Object;
.source "MessageLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/anr/MessageLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MessageInfo"
.end annotation


# instance fields
.field public blacklist durationElapsed:J

.field public blacklist durationUp:J

.field public blacklist finishDispatch:Ljava/lang/String;

.field public blacklist msgIdFinish:J

.field public blacklist msgIdStart:J

.field public blacklist startDispatch:Ljava/lang/String;

.field public blacklist startTimeElapsed:J

.field public blacklist startTimeUp:J

.field final synthetic blacklist this$0:Lcom/mediatek/anr/MessageLogger;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/anr/MessageLogger;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/anr/MessageLogger;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 354
    iput-object p1, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->this$0:Lcom/mediatek/anr/MessageLogger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 355
    invoke-virtual {p0}, Lcom/mediatek/anr/MessageLogger$MessageInfo;->init()V

    .line 356
    return-void
.end method


# virtual methods
.method public blacklist copy(Lcom/mediatek/anr/MessageLogger$MessageInfo;)V
    .registers 4
    .param p1, "info"    # Lcom/mediatek/anr/MessageLogger$MessageInfo;

    .line 370
    iget-object v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startDispatch:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startDispatch:Ljava/lang/String;

    .line 371
    iget-object v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->finishDispatch:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->finishDispatch:Ljava/lang/String;

    .line 372
    iget-wide v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdStart:J

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdStart:J

    .line 373
    iget-wide v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdFinish:J

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdFinish:J

    .line 374
    iget-wide v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeUp:J

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeUp:J

    .line 375
    iget-wide v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationUp:J

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationUp:J

    .line 376
    iget-wide v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeElapsed:J

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeElapsed:J

    .line 377
    iget-wide v0, p1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    .line 378
    return-void
.end method

.method public blacklist init()V
    .registers 5

    .line 359
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startDispatch:Ljava/lang/String;

    .line 360
    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->finishDispatch:Ljava/lang/String;

    .line 361
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdStart:J

    .line 362
    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdFinish:J

    .line 363
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeUp:J

    .line 364
    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationUp:J

    .line 365
    iput-wide v2, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeElapsed:J

    .line 366
    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    .line 367
    return-void
.end method
