.class Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;
.super Landroid/hardware/camera2/extension/IRequestCallback$Stub;
.source "RequestProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/camera2/extension/RequestProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RequestCallbackImpl"
.end annotation


# instance fields
.field private final blacklist mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mRequests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/hardware/camera2/extension/RequestProcessor$Request;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$D6CUWulxuJuwufM1h9E-TSpjDtQ(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;ILandroid/hardware/camera2/TotalCaptureResult;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->lambda$onCaptureCompleted$2(ILandroid/hardware/camera2/TotalCaptureResult;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$V8DXZ_sDSRZw5Awg3xDu2E-zGi0(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;IJJ)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->lambda$onCaptureStarted$0(IJJ)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ezGATn_0lweB2BFu0DRZBG7mAjE(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->lambda$onCaptureSequenceAborted$6(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$k_f6CireYU2Rtfmy5lIDubG5DEE(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;ILandroid/hardware/camera2/CaptureResult;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->lambda$onCaptureProgressed$1(ILandroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$mbahspFMcisar8_I5Ve3I9avIbk(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;IJ)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->lambda$onCaptureSequenceCompleted$5(IJ)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ve6Sbm4B-Z8IeVXKj3y3OPTxCwg(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;ILandroid/hardware/camera2/CaptureFailure;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->lambda$onCaptureFailed$3(ILandroid/hardware/camera2/CaptureFailure;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zr4P29ui7n7QVACbMNkS-w_xGBw(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;IJI)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->lambda$onCaptureBufferLost$4(IJI)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/List;Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;Ljava/util/concurrent/Executor;)V
    .registers 4
    .param p2, "callback"    # Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/extension/RequestProcessor$Request;",
            ">;",
            "Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;",
            "Ljava/util/concurrent/Executor;",
            ")V"
        }
    .end annotation

    .line 443
    .local p1, "requests":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/camera2/extension/RequestProcessor$Request;>;"
    invoke-direct {p0}, Landroid/hardware/camera2/extension/IRequestCallback$Stub;-><init>()V

    .line 444
    iput-object p2, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    .line 445
    iput-object p1, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    .line 446
    iput-object p3, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    .line 447
    return-void
.end method

.method private synthetic blacklist lambda$onCaptureBufferLost$4(IJI)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "frameNumber"    # J
    .param p4, "outputStreamId"    # I

    .line 546
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    iget-object v1, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/extension/RequestProcessor$Request;

    invoke-interface {v0, v1, p2, p3, p4}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;->onCaptureBufferLost(Landroid/hardware/camera2/extension/RequestProcessor$Request;JI)V

    return-void
.end method

.method private synthetic blacklist lambda$onCaptureCompleted$2(ILandroid/hardware/camera2/TotalCaptureResult;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "result"    # Landroid/hardware/camera2/TotalCaptureResult;

    .line 509
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    iget-object v1, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/extension/RequestProcessor$Request;

    invoke-interface {v0, v1, p2}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;->onCaptureCompleted(Landroid/hardware/camera2/extension/RequestProcessor$Request;Landroid/hardware/camera2/TotalCaptureResult;)V

    return-void
.end method

.method private synthetic blacklist lambda$onCaptureFailed$3(ILandroid/hardware/camera2/CaptureFailure;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "failure"    # Landroid/hardware/camera2/CaptureFailure;

    .line 530
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    iget-object v1, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/extension/RequestProcessor$Request;

    invoke-interface {v0, v1, p2}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;->onCaptureFailed(Landroid/hardware/camera2/extension/RequestProcessor$Request;Landroid/hardware/camera2/CaptureFailure;)V

    return-void
.end method

.method private synthetic blacklist lambda$onCaptureProgressed$1(ILandroid/hardware/camera2/CaptureResult;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "result"    # Landroid/hardware/camera2/CaptureResult;

    .line 473
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    iget-object v1, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/extension/RequestProcessor$Request;

    invoke-interface {v0, v1, p2}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;->onCaptureProgressed(Landroid/hardware/camera2/extension/RequestProcessor$Request;Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method private synthetic blacklist lambda$onCaptureSequenceAborted$6(I)V
    .registers 3
    .param p1, "sequenceId"    # I

    .line 571
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    invoke-interface {v0, p1}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;->onCaptureSequenceAborted(I)V

    return-void
.end method

.method private synthetic blacklist lambda$onCaptureSequenceCompleted$5(IJ)V
    .registers 5
    .param p1, "sequenceId"    # I
    .param p2, "frameNumber"    # J

    .line 560
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    invoke-interface {v0, p1, p2, p3}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;->onCaptureSequenceCompleted(IJ)V

    return-void
.end method

.method private synthetic blacklist lambda$onCaptureStarted$0(IJJ)V
    .registers 12
    .param p1, "requestId"    # I
    .param p2, "frameNumber"    # J
    .param p4, "timestamp"    # J

    .line 454
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mCallback:Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;

    iget-object v1, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    .line 455
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/extension/RequestProcessor$Request;

    .line 454
    move-wide v2, p2

    move-wide v4, p4

    invoke-interface/range {v0 .. v5}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallback;->onCaptureStarted(Landroid/hardware/camera2/extension/RequestProcessor$Request;JJ)V

    return-void
.end method


# virtual methods
.method public blacklist onCaptureBufferLost(IJI)V
    .registers 15
    .param p1, "requestId"    # I
    .param p2, "frameNumber"    # J
    .param p4, "outputStreamId"    # I

    .line 542
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 543
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 545
    .local v0, "ident":J
    :try_start_c
    iget-object v2, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v9, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda4;

    move-object v3, v9

    move-object v4, p0

    move v5, p1

    move-wide v6, p2

    move v8, p4

    invoke-direct/range {v3 .. v8}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda4;-><init>(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;IJI)V

    invoke-interface {v2, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_1b
    .catchall {:try_start_c .. :try_end_1b} :catchall_20

    .line 549
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 550
    nop

    .line 551
    .end local v0    # "ident":J
    goto :goto_43

    .line 549
    .restart local v0    # "ident":J
    :catchall_20
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 550
    throw v2

    .line 552
    .end local v0    # "ident":J
    :cond_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Request id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not found!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RequestProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    :goto_43
    return-void
.end method

.method public blacklist onCaptureCompleted(ILandroid/hardware/camera2/extension/ParcelTotalCaptureResult;)V
    .registers 16
    .param p1, "requestId"    # I
    .param p2, "totalCaptureResult"    # Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;

    .line 485
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_85

    .line 486
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;

    .line 487
    .local v0, "physicalResults":[Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;
    iget-object v1, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->physicalResult:Ljava/util/List;

    if-eqz v1, :cond_28

    iget-object v1, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->physicalResult:Ljava/util/List;

    .line 488
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_28

    .line 489
    iget-object v1, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->physicalResult:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 490
    .local v1, "count":I
    new-array v0, v1, [Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;

    .line 491
    iget-object v2, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->physicalResult:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, [Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;

    .line 494
    .end local v1    # "count":I
    :cond_28
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->partials:Ljava/util/List;

    .line 495
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 496
    .local v1, "partials":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hardware/camera2/CaptureResult;>;"
    iget-object v2, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->partials:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_39
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_59

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/extension/ParcelCaptureResult;

    .line 497
    .local v3, "parcelResult":Landroid/hardware/camera2/extension/ParcelCaptureResult;
    new-instance v11, Landroid/hardware/camera2/CaptureResult;

    iget-object v5, v3, Landroid/hardware/camera2/extension/ParcelCaptureResult;->cameraId:Ljava/lang/String;

    iget-object v6, v3, Landroid/hardware/camera2/extension/ParcelCaptureResult;->results:Landroid/hardware/camera2/impl/CameraMetadataNative;

    iget-object v7, v3, Landroid/hardware/camera2/extension/ParcelCaptureResult;->parent:Landroid/hardware/camera2/CaptureRequest;

    iget v8, v3, Landroid/hardware/camera2/extension/ParcelCaptureResult;->sequenceId:I

    iget-wide v9, v3, Landroid/hardware/camera2/extension/ParcelCaptureResult;->frameNumber:J

    move-object v4, v11

    invoke-direct/range {v4 .. v10}, Landroid/hardware/camera2/CaptureResult;-><init>(Ljava/lang/String;Landroid/hardware/camera2/impl/CameraMetadataNative;Landroid/hardware/camera2/CaptureRequest;IJ)V

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 500
    .end local v3    # "parcelResult":Landroid/hardware/camera2/extension/ParcelCaptureResult;
    goto :goto_39

    .line 501
    :cond_59
    new-instance v12, Landroid/hardware/camera2/TotalCaptureResult;

    iget-object v3, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->logicalCameraId:Ljava/lang/String;

    iget-object v4, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->results:Landroid/hardware/camera2/impl/CameraMetadataNative;

    iget-object v5, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->parent:Landroid/hardware/camera2/CaptureRequest;

    iget v6, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->sequenceId:I

    iget-wide v7, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->frameNumber:J

    iget v10, p2, Landroid/hardware/camera2/extension/ParcelTotalCaptureResult;->sessionId:I

    move-object v2, v12

    move-object v9, v1

    move-object v11, v0

    invoke-direct/range {v2 .. v11}, Landroid/hardware/camera2/TotalCaptureResult;-><init>(Ljava/lang/String;Landroid/hardware/camera2/impl/CameraMetadataNative;Landroid/hardware/camera2/CaptureRequest;IJLjava/util/List;I[Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;)V

    .line 506
    .local v2, "result":Landroid/hardware/camera2/TotalCaptureResult;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 508
    .local v3, "ident":J
    :try_start_71
    iget-object v5, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v6, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0, p1, v2}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda5;-><init>(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;ILandroid/hardware/camera2/TotalCaptureResult;)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_7b
    .catchall {:try_start_71 .. :try_end_7b} :catchall_80

    .line 512
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 513
    nop

    .line 514
    .end local v0    # "physicalResults":[Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;
    .end local v1    # "partials":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hardware/camera2/CaptureResult;>;"
    .end local v2    # "result":Landroid/hardware/camera2/TotalCaptureResult;
    .end local v3    # "ident":J
    goto :goto_a3

    .line 512
    .restart local v0    # "physicalResults":[Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;
    .restart local v1    # "partials":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hardware/camera2/CaptureResult;>;"
    .restart local v2    # "result":Landroid/hardware/camera2/TotalCaptureResult;
    .restart local v3    # "ident":J
    :catchall_80
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 513
    throw v5

    .line 515
    .end local v0    # "physicalResults":[Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;
    .end local v1    # "partials":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hardware/camera2/CaptureResult;>;"
    .end local v2    # "result":Landroid/hardware/camera2/TotalCaptureResult;
    .end local v3    # "ident":J
    :cond_85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Request id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not found!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RequestProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    :goto_a3
    return-void
.end method

.method public blacklist onCaptureFailed(ILandroid/hardware/camera2/extension/CaptureFailure;)V
    .registers 12
    .param p1, "requestId"    # I
    .param p2, "captureFailure"    # Landroid/hardware/camera2/extension/CaptureFailure;

    .line 522
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 523
    new-instance v0, Landroid/hardware/camera2/CaptureFailure;

    iget-object v2, p2, Landroid/hardware/camera2/extension/CaptureFailure;->request:Landroid/hardware/camera2/CaptureRequest;

    iget v3, p2, Landroid/hardware/camera2/extension/CaptureFailure;->reason:I

    iget-boolean v4, p2, Landroid/hardware/camera2/extension/CaptureFailure;->dropped:Z

    iget v5, p2, Landroid/hardware/camera2/extension/CaptureFailure;->sequenceId:I

    iget-wide v6, p2, Landroid/hardware/camera2/extension/CaptureFailure;->frameNumber:J

    iget-object v8, p2, Landroid/hardware/camera2/extension/CaptureFailure;->errorPhysicalCameraId:Ljava/lang/String;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Landroid/hardware/camera2/CaptureFailure;-><init>(Landroid/hardware/camera2/CaptureRequest;IZIJLjava/lang/String;)V

    .line 528
    .local v0, "failure":Landroid/hardware/camera2/CaptureFailure;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 530
    .local v1, "ident":J
    :try_start_1e
    iget-object v3, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v4, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1, v0}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda0;-><init>(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;ILandroid/hardware/camera2/CaptureFailure;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_2d

    .line 533
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 534
    nop

    .line 535
    .end local v0    # "failure":Landroid/hardware/camera2/CaptureFailure;
    .end local v1    # "ident":J
    goto :goto_50

    .line 533
    .restart local v0    # "failure":Landroid/hardware/camera2/CaptureFailure;
    .restart local v1    # "ident":J
    :catchall_2d
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 534
    throw v3

    .line 536
    .end local v0    # "failure":Landroid/hardware/camera2/CaptureFailure;
    .end local v1    # "ident":J
    :cond_32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Request id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not found!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RequestProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    :goto_50
    return-void
.end method

.method public blacklist onCaptureProgressed(ILandroid/hardware/camera2/extension/ParcelCaptureResult;)V
    .registers 11
    .param p1, "requestId"    # I
    .param p2, "partialResult"    # Landroid/hardware/camera2/extension/ParcelCaptureResult;

    .line 466
    iget-object v0, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 467
    new-instance v0, Landroid/hardware/camera2/CaptureResult;

    iget-object v2, p2, Landroid/hardware/camera2/extension/ParcelCaptureResult;->cameraId:Ljava/lang/String;

    iget-object v3, p2, Landroid/hardware/camera2/extension/ParcelCaptureResult;->results:Landroid/hardware/camera2/impl/CameraMetadataNative;

    iget-object v4, p2, Landroid/hardware/camera2/extension/ParcelCaptureResult;->parent:Landroid/hardware/camera2/CaptureRequest;

    iget v5, p2, Landroid/hardware/camera2/extension/ParcelCaptureResult;->sequenceId:I

    iget-wide v6, p2, Landroid/hardware/camera2/extension/ParcelCaptureResult;->frameNumber:J

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/hardware/camera2/CaptureResult;-><init>(Ljava/lang/String;Landroid/hardware/camera2/impl/CameraMetadataNative;Landroid/hardware/camera2/CaptureRequest;IJ)V

    .line 470
    .local v0, "result":Landroid/hardware/camera2/CaptureResult;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 472
    .local v1, "ident":J
    :try_start_1c
    iget-object v3, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v4, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, p1, v0}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda3;-><init>(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;ILandroid/hardware/camera2/CaptureResult;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_2b

    .line 476
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 477
    nop

    .line 478
    .end local v0    # "result":Landroid/hardware/camera2/CaptureResult;
    .end local v1    # "ident":J
    goto :goto_4e

    .line 476
    .restart local v0    # "result":Landroid/hardware/camera2/CaptureResult;
    .restart local v1    # "ident":J
    :catchall_2b
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 477
    throw v3

    .line 479
    .end local v0    # "result":Landroid/hardware/camera2/CaptureResult;
    .end local v1    # "ident":J
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Request id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not found!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RequestProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    :goto_4e
    return-void
.end method

.method public blacklist onCaptureSequenceAborted(I)V
    .registers 6
    .param p1, "sequenceId"    # I

    .line 569
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 571
    .local v0, "ident":J
    :try_start_4
    iget-object v2, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, p1}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda6;-><init>(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    .line 573
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 574
    nop

    .line 575
    return-void

    .line 573
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 574
    throw v2
.end method

.method public blacklist onCaptureSequenceCompleted(IJ)V
    .registers 8
    .param p1, "sequenceId"    # I
    .param p2, "frameNumber"    # J

    .line 558
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 560
    .local v0, "ident":J
    :try_start_4
    iget-object v2, p0, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1, p2, p3}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda1;-><init>(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;IJ)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    .line 563
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 564
    nop

    .line 565
    return-void

    .line 563
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 564
    throw v2
.end method

.method public blacklist onCaptureStarted(IJJ)V
    .registers 19
    .param p1, "requestId"    # I
    .param p2, "frameNumber"    # J
    .param p4, "timestamp"    # J

    .line 451
    move-object v8, p0

    move v9, p1

    iget-object v0, v8, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mRequests:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 452
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v10

    .line 454
    .local v10, "ident":J
    :try_start_e
    iget-object v0, v8, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v12, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda2;

    move-object v1, v12

    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    move-wide/from16 v6, p4

    invoke-direct/range {v1 .. v7}, Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl$$ExternalSyntheticLambda2;-><init>(Landroid/hardware/camera2/extension/RequestProcessor$RequestCallbackImpl;IJJ)V

    invoke-interface {v0, v12}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_1e
    .catchall {:try_start_e .. :try_end_1e} :catchall_23

    .line 457
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 458
    nop

    .line 459
    .end local v10    # "ident":J
    goto :goto_46

    .line 457
    .restart local v10    # "ident":J
    :catchall_23
    move-exception v0

    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 458
    throw v0

    .line 460
    .end local v10    # "ident":J
    :cond_28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Request id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " not found!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RequestProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    :goto_46
    return-void
.end method
