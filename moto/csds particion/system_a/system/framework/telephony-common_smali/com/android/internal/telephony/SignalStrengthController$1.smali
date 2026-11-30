.class Lcom/android/internal/telephony/SignalStrengthController$1;
.super Landroid/os/Handler;
.source "SignalStrengthController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/SignalStrengthController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/SignalStrengthController;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/SignalStrengthController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 356
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_439

    .line 359
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_439

    .line 361
    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    check-cast v1, Landroid/telephony/SignalStrength;

    invoke-static {v2, v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/SignalStrength;)V

    .line 362
    invoke-static {}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$sfgetDBG_SIGNAL_SMOOTHING()Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 363
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "signalsmoth mHandler_SignalStrengthCustom.mCustomSignalStrength : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 364
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "signalsmoth mHandler_SignalStrengthCustom.oldSignalStrengthDbm:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetoldSignalStrengthDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". mCustomSignalStrength.getDbm():"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    .line 365
    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getDbm()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 364
    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 367
    :cond_5d
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetoldSignalStrengthDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v1

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getDbm()I

    move-result v2

    if-ne v1, v2, :cond_75

    .line 368
    const-string v0, "mHandler_SignalStrengthCustom oldSignalStrengthDbm == mCustomSignalStrength.getDbm() return."

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    return-void

    .line 372
    :cond_75
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetoldSignalStrengthDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/SignalStrength;->getDbm()I

    move-result v3

    sub-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x4

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 373
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "signalsmoth mHandler_SignalStrengthCustom.mDifferDbm :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 374
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_cb

    .line 376
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mHandler_SignalStrengthCustom mDifferDbm <=1 return! mDifferDbm = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    return-void

    .line 381
    :cond_cb
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getGsmDbm()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmGsmDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 382
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getWcdmaDbm()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmWcdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 383
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getCdmaDbm()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmCdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 384
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getEvdoDbm()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmEvdoDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 385
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getLteRsrp()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmLteRsrp(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 386
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getTdScdmaDbm()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmTdScdmaRscp(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 387
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "signalsmoth mHandler_SignalStrengthCustom.mGsmDbm : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmGsmDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". mWcdmaDbm : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". mCdmaDbm : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". mEvdoDbm :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmEvdoDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". mLteRsrp : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLteRsrp(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". mTdScdmaRscp : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmTdScdmaRscp(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 391
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v1

    if-eqz v1, :cond_1ff

    .line 392
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;

    move-result-object v1

    const-class v2, Landroid/telephony/CellSignalStrength;

    invoke-virtual {v1, v2}, Landroid/telephony/SignalStrength;->getCellSignalStrengths(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_191
    :goto_191
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1ff

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/CellSignalStrength;

    .line 393
    invoke-static {}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$sfgetDBG_SIGNAL_SMOOTHING()Z

    move-result v3

    if-eqz v3, :cond_1b7

    .line 394
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "signalsmoth mCSs :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 396
    :cond_1b7
    instance-of v3, v2, Landroid/telephony/CellSignalStrengthCdma;

    if-eqz v3, :cond_1c3

    .line 397
    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    check-cast v2, Landroid/telephony/CellSignalStrengthCdma;

    invoke-static {v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmCdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthCdma;)V

    goto :goto_191

    .line 398
    :cond_1c3
    instance-of v3, v2, Landroid/telephony/CellSignalStrengthGsm;

    if-eqz v3, :cond_1cf

    .line 399
    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    check-cast v2, Landroid/telephony/CellSignalStrengthGsm;

    invoke-static {v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmGsm(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthGsm;)V

    goto :goto_191

    .line 400
    :cond_1cf
    instance-of v3, v2, Landroid/telephony/CellSignalStrengthWcdma;

    if-eqz v3, :cond_1db

    .line 401
    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    check-cast v2, Landroid/telephony/CellSignalStrengthWcdma;

    invoke-static {v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmWcdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthWcdma;)V

    goto :goto_191

    .line 402
    :cond_1db
    instance-of v3, v2, Landroid/telephony/CellSignalStrengthTdscdma;

    if-eqz v3, :cond_1e7

    .line 403
    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    check-cast v2, Landroid/telephony/CellSignalStrengthTdscdma;

    invoke-static {v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthTdscdma;)V

    goto :goto_191

    .line 404
    :cond_1e7
    instance-of v3, v2, Landroid/telephony/CellSignalStrengthLte;

    if-eqz v3, :cond_1f3

    .line 405
    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    check-cast v2, Landroid/telephony/CellSignalStrengthLte;

    invoke-static {v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmLte(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthLte;)V

    goto :goto_191

    .line 406
    :cond_1f3
    instance-of v3, v2, Landroid/telephony/CellSignalStrengthNr;

    if-eqz v3, :cond_191

    .line 407
    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    check-cast v2, Landroid/telephony/CellSignalStrengthNr;

    invoke-static {v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmNr(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthNr;)V

    goto :goto_191

    .line 413
    :cond_1ff
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmGsm(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v1

    const v2, 0x7fffffff

    if-eq v1, v2, :cond_246

    .line 414
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmGsm(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v3

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmGsmDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 415
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    new-instance v3, Landroid/telephony/CellSignalStrengthGsm;

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmGsmDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    iget-object v5, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v5}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmGsm(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/CellSignalStrengthGsm;->getBitErrorRate()I

    move-result v5

    iget-object v6, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v6}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmGsm(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v6

    .line 416
    invoke-virtual {v6}, Landroid/telephony/CellSignalStrengthGsm;->getTimingAdvance()I

    move-result v6

    invoke-direct {v3, v4, v5, v6}, Landroid/telephony/CellSignalStrengthGsm;-><init>(III)V

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmGsm(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthGsm;)V

    .line 419
    :cond_246
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result v3

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmWcdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 420
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthWcdma;->getRscp()I

    move-result v1

    if-eq v1, v2, :cond_295

    .line 421
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    new-instance v3, Landroid/telephony/CellSignalStrengthWcdma;

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/CellSignalStrengthWcdma;->getRssi()I

    move-result v4

    iget-object v5, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v5}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/CellSignalStrengthWcdma;->getBitErrorRate()I

    move-result v5

    iget-object v6, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v6}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v6

    iget-object v7, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v7}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v7

    .line 422
    invoke-virtual {v7}, Landroid/telephony/CellSignalStrengthWcdma;->getEcNo()I

    move-result v7

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/telephony/CellSignalStrengthWcdma;-><init>(IIII)V

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmWcdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthWcdma;)V

    goto :goto_2c3

    .line 424
    :cond_295
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    new-instance v3, Landroid/telephony/CellSignalStrengthWcdma;

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    iget-object v5, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v5}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/CellSignalStrengthWcdma;->getBitErrorRate()I

    move-result v5

    iget-object v6, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v6}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v6

    .line 425
    invoke-virtual {v6}, Landroid/telephony/CellSignalStrengthWcdma;->getRscp()I

    move-result v6

    iget-object v7, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v7}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v7

    invoke-virtual {v7}, Landroid/telephony/CellSignalStrengthWcdma;->getEcNo()I

    move-result v7

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/telephony/CellSignalStrengthWcdma;-><init>(IIII)V

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmWcdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthWcdma;)V

    .line 427
    :goto_2c3
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthCdma;->getDbm()I

    move-result v1

    if-eq v1, v2, :cond_31c

    .line 428
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthCdma;->getDbm()I

    move-result v3

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmCdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 429
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    new-instance v9, Landroid/telephony/CellSignalStrengthCdma;

    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthCdma;->getCdmaEcio()I

    move-result v5

    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthCdma;->getEvdoDbm()I

    move-result v6

    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v3

    .line 430
    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthCdma;->getEvdoEcio()I

    move-result v7

    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthCdma;->getEvdoSnr()I

    move-result v8

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Landroid/telephony/CellSignalStrengthCdma;-><init>(IIIII)V

    invoke-static {v1, v9}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmCdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthCdma;)V

    .line 432
    :cond_31c
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthTdscdma;->getDbm()I

    move-result v1

    if-eq v1, v2, :cond_360

    .line 433
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellSignalStrengthTdscdma;->getDbm()I

    move-result v3

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmTdScdmaRscp(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 434
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    new-instance v3, Landroid/telephony/CellSignalStrengthTdscdma;

    iget-object v4, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v4}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/CellSignalStrengthTdscdma;->getRssi()I

    move-result v4

    iget-object v5, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v5}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v5

    .line 435
    invoke-virtual {v5}, Landroid/telephony/CellSignalStrengthTdscdma;->getBitErrorRate()I

    move-result v5

    iget-object v6, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v6}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmTdScdmaRscp(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v6

    invoke-direct {v3, v4, v5, v6}, Landroid/telephony/CellSignalStrengthTdscdma;-><init>(III)V

    invoke-static {v1, v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthTdscdma;)V

    .line 437
    :cond_360
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v1

    if-eq v1, v2, :cond_3c3

    .line 438
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v2

    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmLteRsrp(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 439
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    new-instance v9, Landroid/telephony/CellSignalStrengthLte;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getRssi()I

    move-result v3

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLteRsrp(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v4

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    .line 440
    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getRsrq()I

    move-result v5

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getRssnr()I

    move-result v6

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    .line 441
    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getCqi()I

    move-result v7

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getTimingAdvance()I

    move-result v8

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Landroid/telephony/CellSignalStrengthLte;-><init>(IIIIII)V

    invoke-static {v1, v9}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputmLte(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthLte;)V

    .line 444
    :cond_3c3
    new-instance v1, Landroid/telephony/SignalStrength;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v11

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmGsm(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v12

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v13

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v14

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v15

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetmNr(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v16

    move-object v10, v1

    invoke-direct/range {v10 .. v16}, Landroid/telephony/SignalStrength;-><init>(Landroid/telephony/CellSignalStrengthCdma;Landroid/telephony/CellSignalStrengthGsm;Landroid/telephony/CellSignalStrengthWcdma;Landroid/telephony/CellSignalStrengthTdscdma;Landroid/telephony/CellSignalStrengthLte;Landroid/telephony/CellSignalStrengthNr;)V

    .line 446
    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    iput-object v1, v2, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    .line 447
    invoke-static {}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$sfgetDBG_SIGNAL_SMOOTHING()Z

    move-result v1

    if-eqz v1, :cond_40f

    .line 448
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "signalsmoth mSignalStrength : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    iget-object v2, v2, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 450
    :cond_40f
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-virtual {v1}, Lcom/android/internal/telephony/SignalStrengthController;->notifySignalStrength()V

    .line 452
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    iget-object v2, v1, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getDbm()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fputoldSignalStrengthDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V

    .line 453
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mHandler_SignalStrengthCustom.handleMessage notifySignalStrength()...oldSignalStrengthDbm = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/internal/telephony/SignalStrengthController$1;->this$0:Lcom/android/internal/telephony/SignalStrengthController;

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$fgetoldSignalStrengthDbm(Lcom/android/internal/telephony/SignalStrengthController;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->-$$Nest$smlog(Ljava/lang/String;)V

    :cond_439
    return-void
.end method
