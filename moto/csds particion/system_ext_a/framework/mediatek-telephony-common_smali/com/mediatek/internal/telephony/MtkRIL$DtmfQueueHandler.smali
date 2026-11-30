.class Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;
.super Ljava/lang/Object;
.source "MtkRIL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkRIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DtmfQueueHandler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;
    }
.end annotation


# instance fields
.field private final blacklist DTMF_STATUS_START:Z

.field private final blacklist DTMF_STATUS_STOP:Z

.field public final blacklist MAXIMUM_DTMF_REQUEST:I

.field private blacklist mDtmfQueue:Ljava/util/Vector;

.field private blacklist mDtmfStatus:Z

.field private blacklist mIsSendChldRequest:Z

.field private blacklist mPendingCHLDRequest:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDtmfQueue(Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;)Ljava/util/Vector;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfQueue:Ljava/util/Vector;

    return-object p0
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 5
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkRIL;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 520
    const/16 v0, 0x20

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->MAXIMUM_DTMF_REQUEST:I

    .line 521
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->DTMF_STATUS_START:Z

    .line 522
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->DTMF_STATUS_STOP:Z

    .line 524
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfStatus:Z

    .line 525
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2, v0}, Ljava/util/Vector;-><init>(I)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfQueue:Ljava/util/Vector;

    .line 527
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mPendingCHLDRequest:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    .line 528
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mIsSendChldRequest:Z

    .line 464
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfStatus:Z

    .line 465
    return-void
.end method


# virtual methods
.method public blacklist add(Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;)V
    .registers 3
    .param p1, "o"    # Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    .line 480
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfQueue:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 481
    return-void
.end method

.method public blacklist buildDtmfQueueRR(Lcom/android/internal/telephony/RILRequest;[Ljava/lang/Object;)Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;
    .registers 6
    .param p1, "rr"    # Lcom/android/internal/telephony/RILRequest;
    .param p2, "param"    # [Ljava/lang/Object;

    .line 531
    if-nez p1, :cond_4

    .line 532
    const/4 v0, 0x0

    return-object v0

    .line 535
    :cond_4
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DtmfQueueHandler.buildDtmfQueueRR build (["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/android/internal/telephony/RILRequest;->mSerial:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] reqId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/android/internal/telephony/RILRequest;->mRequest:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLog(Ljava/lang/String;)V

    .line 538
    new-instance v0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    invoke-direct {v0, p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;-><init>(Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;Lcom/android/internal/telephony/RILRequest;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public blacklist get()Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;
    .registers 3

    .line 492
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfQueue:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    return-object v0
.end method

.method public blacklist getPendingRequest()Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;
    .registers 2

    .line 504
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mPendingCHLDRequest:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    return-object v0
.end method

.method public blacklist hasSendChldRequest()Z
    .registers 4

    .line 516
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mIsSendChldRequest = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mIsSendChldRequest:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLog(Ljava/lang/String;)V

    .line 517
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mIsSendChldRequest:Z

    return v0
.end method

.method public blacklist isStart()Z
    .registers 3

    .line 476
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfStatus:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    return v1
.end method

.method public blacklist remove(I)V
    .registers 3
    .param p1, "idx"    # I

    .line 488
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfQueue:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElementAt(I)V

    .line 489
    return-void
.end method

.method public blacklist remove(Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;)V
    .registers 3
    .param p1, "o"    # Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    .line 484
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfQueue:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    .line 485
    return-void
.end method

.method public blacklist resetSendChldRequest()V
    .registers 2

    .line 512
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mIsSendChldRequest:Z

    .line 513
    return-void
.end method

.method public blacklist setPendingRequest(Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;)V
    .registers 2
    .param p1, "r"    # Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    .line 500
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mPendingCHLDRequest:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler$DtmfQueueRR;

    .line 501
    return-void
.end method

.method public blacklist setSendChldRequest()V
    .registers 2

    .line 508
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mIsSendChldRequest:Z

    .line 509
    return-void
.end method

.method public blacklist size()I
    .registers 2

    .line 496
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfQueue:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public blacklist start()V
    .registers 2

    .line 468
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfStatus:Z

    .line 469
    return-void
.end method

.method public blacklist stop()V
    .registers 2

    .line 472
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->mDtmfStatus:Z

    .line 473
    return-void
.end method
