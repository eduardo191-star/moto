.class Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;
.super Ljava/lang/Object;
.source "OomAdjusterModernImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/OomAdjusterModernImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProcessRecordNodes"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;
    }
.end annotation


# instance fields
.field private mFirstPopulatedSlot:I

.field private final mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

.field private final mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

.field private final mSlotFunction:Ljava/util/function/ToIntFunction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/ToIntFunction<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mType:I

.field final synthetic this$0:Lcom/android/server/am/OomAdjusterModernImpl;


# direct methods
.method public static synthetic $r8$lambda$1fW7yf2z7Pgv749DQUgfBRaf7aQ(Lcom/android/server/am/ProcessRecord;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->lambda$new$3(Lcom/android/server/am/ProcessRecord;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$TZt9shA5uGR6y6KMomqwUImYth0(Lcom/android/server/am/ProcessRecord;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->lambda$new$5(Lcom/android/server/am/ProcessRecord;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$bQ88-2swpGH2IsZbscjy6IA3z44(Lcom/android/server/am/ProcessRecord;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->lambda$new$4(Lcom/android/server/am/ProcessRecord;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$dVky852B00emlsqiXMSJCZhOi8g(Lcom/android/server/am/ProcessRecord;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->lambda$new$1(Lcom/android/server/am/ProcessRecord;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$f3jBBX76pazR-KkVwKD4h19bcRw(Lcom/android/server/am/ProcessRecord;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->lambda$new$0(Lcom/android/server/am/ProcessRecord;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$xRsLLgodHEUbn_iuIPZpAnHO0RE(Lcom/android/server/am/ProcessRecord;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->lambda$new$2(Lcom/android/server/am/ProcessRecord;)I

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/am/OomAdjusterModernImpl;II)V
    .registers 7
    .param p2, "type"    # I
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 278
    iput-object p1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->this$0:Lcom/android/server/am/OomAdjusterModernImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    const/4 p1, 0x0

    iput p1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mFirstPopulatedSlot:I

    .line 279
    iput p2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    .line 281
    iget p1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    packed-switch p1, :pswitch_data_52

    .line 291
    new-instance p1, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda4;

    invoke-direct {p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda4;-><init>()V

    .line 292
    .local p1, "valueFunction":Ljava/util/function/ToIntFunction;, "Ljava/util/function/ToIntFunction<Lcom/android/server/am/ProcessRecord;>;"
    new-instance v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda5;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mSlotFunction:Ljava/util/function/ToIntFunction;

    goto :goto_36

    .line 287
    .end local p1    # "valueFunction":Ljava/util/function/ToIntFunction;, "Ljava/util/function/ToIntFunction<Lcom/android/server/am/ProcessRecord;>;"
    :pswitch_1c
    new-instance p1, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda2;-><init>()V

    .line 288
    .restart local p1    # "valueFunction":Ljava/util/function/ToIntFunction;, "Ljava/util/function/ToIntFunction<Lcom/android/server/am/ProcessRecord;>;"
    new-instance v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda3;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mSlotFunction:Ljava/util/function/ToIntFunction;

    .line 289
    goto :goto_36

    .line 283
    .end local p1    # "valueFunction":Ljava/util/function/ToIntFunction;, "Ljava/util/function/ToIntFunction<Lcom/android/server/am/ProcessRecord;>;"
    :pswitch_29
    new-instance p1, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda0;-><init>()V

    .line 284
    .restart local p1    # "valueFunction":Ljava/util/function/ToIntFunction;, "Ljava/util/function/ToIntFunction<Lcom/android/server/am/ProcessRecord;>;"
    new-instance v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$$ExternalSyntheticLambda1;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mSlotFunction:Ljava/util/function/ToIntFunction;

    .line 285
    nop

    .line 296
    :goto_36
    new-array v0, p3, [Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    iput-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    .line 297
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3b
    if-ge v0, p3, :cond_49

    .line 298
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    new-instance v2, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    invoke-direct {v2, p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;-><init>(Ljava/util/function/ToIntFunction;)V

    aput-object v2, v1, v0

    .line 297
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    :cond_49
    nop

    .line 300
    .end local v0    # "i":I
    new-array v0, p3, [Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iput-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    .line 301
    invoke-virtual {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->resetLastNodes()V

    .line 302
    return-void

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_29
        :pswitch_1c
    .end packed-switch
.end method

.method private getCurrentSlot(Lcom/android/server/am/ProcessRecord;)I
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 487
    iget v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    packed-switch v0, :pswitch_data_1e

    .line 493
    const/4 v0, -0x1

    return v0

    .line 491
    :pswitch_7
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/am/OomAdjusterModernImpl;->adjToSlot(I)I

    move-result v0

    return v0

    .line 489
    :pswitch_12
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/am/OomAdjusterModernImpl;->processStateToSlot(I)I

    move-result v0

    return v0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_12
        :pswitch_7
    .end packed-switch
.end method

.method private static synthetic lambda$new$0(Lcom/android/server/am/ProcessRecord;)I
    .registers 2
    .param p0, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 283
    iget-object v0, p0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    return v0
.end method

.method private static synthetic lambda$new$1(Lcom/android/server/am/ProcessRecord;)I
    .registers 2
    .param p0, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 284
    iget-object v0, p0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/am/OomAdjusterModernImpl;->processStateToSlot(I)I

    move-result v0

    return v0
.end method

.method private static synthetic lambda$new$2(Lcom/android/server/am/ProcessRecord;)I
    .registers 2
    .param p0, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 287
    iget-object v0, p0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    return v0
.end method

.method private static synthetic lambda$new$3(Lcom/android/server/am/ProcessRecord;)I
    .registers 2
    .param p0, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 288
    iget-object v0, p0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/am/OomAdjusterModernImpl;->adjToSlot(I)I

    move-result v0

    return v0
.end method

.method private static synthetic lambda$new$4(Lcom/android/server/am/ProcessRecord;)I
    .registers 2
    .param p0, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 291
    const/4 v0, 0x0

    return v0
.end method

.method private static synthetic lambda$new$5(Lcom/android/server/am/ProcessRecord;)I
    .registers 2
    .param p0, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 292
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method append(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;I)V
    .registers 4
    .param p1, "node"    # Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "targetSlot"    # I

    .line 482
    invoke-virtual {p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->unlink()V

    .line 483
    iget-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v0, v0, p2

    invoke-virtual {v0, p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->append(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;)V

    .line 484
    return-void
.end method

.method append(Lcom/android/server/am/ProcessRecord;)V
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 474
    invoke-direct {p0, p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->getCurrentSlot(Lcom/android/server/am/ProcessRecord;)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->append(Lcom/android/server/am/ProcessRecord;I)V

    .line 475
    return-void
.end method

.method append(Lcom/android/server/am/ProcessRecord;I)V
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "targetSlot"    # I

    .line 478
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mLinkedNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0, p2}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->append(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;I)V

    .line 479
    return-void
.end method

.method forEachNewNode(ILjava/util/function/Consumer;)V
    .registers 9
    .param p1, "slot"    # I
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/am/OomAdjusterModernImpl$OomAdjusterArgs;",
            ">;)V"
        }
    .end annotation

    .line 332
    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/am/OomAdjusterModernImpl$OomAdjusterArgs;>;"
    iget-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aget-object v0, v0, p1

    iget-object v0, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mNext:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    .line 333
    .local v0, "node":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v1, v1, p1

    iget-object v1, v1, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->TAIL:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    .line 334
    .local v1, "tail":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    :goto_c
    if-eq v0, v1, :cond_c3

    .line 335
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->this$0:Lcom/android/server/am/OomAdjusterModernImpl;

    invoke-static {v2}, Lcom/android/server/am/OomAdjusterModernImpl;->-$$Nest$fgetmTmpOomAdjusterArgs(Lcom/android/server/am/OomAdjusterModernImpl;)Lcom/android/server/am/OomAdjusterModernImpl$OomAdjusterArgs;

    move-result-object v2

    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    iput-object v3, v2, Lcom/android/server/am/OomAdjusterModernImpl$OomAdjusterArgs;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 336
    iget-object v2, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    if-nez v2, :cond_a5

    .line 338
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 339
    .local v2, "sb":Ljava/lang/StringBuilder;
    const-string v3, "Iterating null process during OomAdjuster traversal!!!\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    const-string v3, "Type:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    iget v3, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    packed-switch v3, :pswitch_data_c4

    .line 345
    const-string v3, "UNKNOWN"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_41

    .line 344
    :pswitch_36
    const-string v3, "NODE_TYPE_ADJ"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_41

    .line 342
    :pswitch_3c
    const-string v3, "NODE_TYPE_PROC_STATE"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    :goto_41
    const-string v3, ", Slot:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 349
    const-string v3, "\nLAST:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    iget-object v3, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aget-object v3, v3, p1

    .line 351
    .local v3, "last":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    iget-object v4, v3, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    if-nez v4, :cond_5d

    .line 352
    const-string/jumbo v4, "null"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9c

    .line 354
    :cond_5d
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 355
    const-string v4, "\nSetProcState:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    iget-object v4, v3, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v4}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 357
    const-string v4, ", CurProcState:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    iget-object v4, v3, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v4, v4, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 359
    const-string v4, ", SetAdj:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    iget-object v4, v3, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v4}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 361
    const-string v4, ", CurRawAdj:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    iget-object v4, v3, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v4, v4, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 364
    :goto_9c
    const-string v4, "OomAdjusterModernImpl"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->wtfStack(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    .end local v2    # "sb":Ljava/lang/StringBuilder;
    .end local v3    # "last":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    :cond_a5
    iget-object v2, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mNext:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    .line 368
    .local v2, "next":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    iget-object v3, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->this$0:Lcom/android/server/am/OomAdjusterModernImpl;

    invoke-static {v3}, Lcom/android/server/am/OomAdjusterModernImpl;->-$$Nest$fgetmTmpOomAdjusterArgs(Lcom/android/server/am/OomAdjusterModernImpl;)Lcom/android/server/am/OomAdjusterModernImpl$OomAdjusterArgs;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 378
    if-ne v2, v1, :cond_bf

    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mNext:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    if-eqz v3, :cond_bf

    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mNext:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v3, v3, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mNext:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    if-eqz v3, :cond_bf

    .line 379
    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mNext:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    goto :goto_c0

    :cond_bf
    move-object v3, v2

    :goto_c0
    move-object v0, v3

    .line 380
    .end local v2    # "next":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    goto/16 :goto_c

    .line 381
    :cond_c3
    return-void

    :pswitch_data_c4
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_36
    .end packed-switch
.end method

.method getNumberOfSlots()I
    .registers 2

    .line 411
    iget-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    array-length v0, v0

    return v0
.end method

.method moveAllNodesTo(II)V
    .registers 7
    .param p1, "fromSlot"    # I
    .param p2, "toSlot"    # I

    .line 426
    iget-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v0, v0, p1

    .line 427
    .local v0, "fromList":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v1, v1, p2

    .line 428
    .local v1, "toList":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;
    if-eq p1, p2, :cond_1d

    iget-object v2, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->HEAD:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v2, v2, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mNext:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->TAIL:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    if-eq v2, v3, :cond_1d

    .line 429
    invoke-virtual {v0, v1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->moveTo(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;)V

    .line 430
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->getLastNodeBeforeTail()Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    move-result-object v3

    aput-object v3, v2, p1

    .line 432
    :cond_1d
    return-void
.end method

.method moveAppTo(Lcom/android/server/am/ProcessRecord;II)V
    .registers 7
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "prevSlot"    # I
    .param p3, "newSlot"    # I

    .line 415
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mLinkedNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    aget-object v0, v0, v1

    .line 416
    .local v0, "node":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    const/4 v1, -0x1

    if-eq p2, v1, :cond_15

    .line 417
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aget-object v1, v1, p2

    if-ne v1, v0, :cond_15

    .line 418
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v2, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mPrev:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aput-object v2, v1, p2

    .line 422
    :cond_15
    invoke-virtual {p0, v0, p3}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->append(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;I)V

    .line 423
    return-void
.end method

.method moveAppToTail(Lcom/android/server/am/ProcessRecord;)V
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 435
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mLinkedNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    aget-object v0, v0, v1

    .line 437
    .local v0, "node":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    iget v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    packed-switch v1, :pswitch_data_4a

    .line 453
    return-void

    .line 446
    :pswitch_c
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/am/OomAdjusterModernImpl;->adjToSlot(I)I

    move-result v1

    .line 447
    .local v1, "slot":I
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aget-object v2, v2, v1

    if-ne v2, v0, :cond_22

    .line 448
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mPrev:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aput-object v3, v2, v1

    .line 450
    :cond_22
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->moveNodeToTail(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;)V

    .line 451
    goto :goto_48

    .line 439
    .end local v1    # "slot":I
    :pswitch_2a
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/am/OomAdjusterModernImpl;->processStateToSlot(I)I

    move-result v1

    .line 440
    .restart local v1    # "slot":I
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aget-object v2, v2, v1

    if-ne v2, v0, :cond_40

    .line 441
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mPrev:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aput-object v3, v2, v1

    .line 443
    :cond_40
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->moveNodeToTail(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;)V

    .line 444
    nop

    .line 456
    :goto_48
    return-void

    nop

    :pswitch_data_4a
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_c
    .end packed-switch
.end method

.method offer(Lcom/android/server/am/ProcessRecord;)V
    .registers 5
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 399
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mLinkedNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    aget-object v0, v0, v1

    .line 401
    .local v0, "node":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mSlotFunction:Ljava/util/function/ToIntFunction;

    invoke-interface {v1, p1}, Ljava/util/function/ToIntFunction;->applyAsInt(Ljava/lang/Object;)I

    move-result v1

    .line 402
    .local v1, "newSlot":I
    iget v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mFirstPopulatedSlot:I

    if-ge v1, v2, :cond_12

    .line 404
    iput v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mFirstPopulatedSlot:I

    .line 406
    :cond_12
    invoke-virtual {v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->unlink()V

    .line 407
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->offer(Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;)V

    .line 408
    return-void
.end method

.method poll()Lcom/android/server/am/ProcessRecord;
    .registers 5

    .line 384
    const/4 v0, 0x0

    .line 385
    .local v0, "node":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    array-length v1, v1

    .line 387
    .local v1, "size":I
    :cond_4
    :goto_4
    if-nez v0, :cond_1d

    iget v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mFirstPopulatedSlot:I

    if-ge v2, v1, :cond_1d

    .line 388
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    iget v3, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mFirstPopulatedSlot:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->poll()Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    move-result-object v0

    .line 389
    if-nez v0, :cond_4

    .line 391
    iget v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mFirstPopulatedSlot:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mFirstPopulatedSlot:I

    goto :goto_4

    .line 394
    :cond_1d
    if-nez v0, :cond_21

    const/4 v2, 0x0

    return-object v2

    .line 395
    :cond_21
    iget-object v2, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mApp:Lcom/android/server/am/ProcessRecord;

    return-object v2
.end method

.method reset()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 310
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    array-length v1, v1

    if-ge v0, v1, :cond_13

    .line 311
    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->reset()V

    .line 312
    invoke-virtual {p0, v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->setLastNodeToHead(I)V

    .line 310
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    nop

    .line 314
    .end local v0    # "i":I
    return-void
.end method

.method reset(I)V
    .registers 3
    .param p1, "slot"    # I

    .line 459
    iget-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->reset()V

    .line 460
    return-void
.end method

.method resetLastNodes()V
    .registers 1

    .line 317
    invoke-static {}, Lcom/android/server/am/Flags;->simplifyProcessTraversal()Z

    .line 319
    invoke-virtual {p0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->reset()V

    .line 320
    return-void
.end method

.method setLastNodeToHead(I)V
    .registers 4
    .param p1, "slot"    # I

    .line 328
    iget-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v1, v1, p1

    iget-object v1, v1, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->HEAD:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aput-object v1, v0, p1

    .line 329
    return-void
.end method

.method size()I
    .registers 2

    .line 305
    iget-object v0, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    array-length v0, v0

    return v0
.end method

.method toString(II)Ljava/lang/String;
    .registers 5
    .param p1, "slot"    # I
    .param p2, "logUid"    # I

    .line 497
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "lastNode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mProcessRecordNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;

    aget-object v1, v1, p1

    invoke-virtual {v1, p2}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes$LinkedProcessRecordList;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method unlink(Lcom/android/server/am/ProcessRecord;)V
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 463
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mLinkedNodes:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget v1, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mType:I

    aget-object v0, v0, v1

    .line 464
    .local v0, "node":Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;
    invoke-direct {p0, p1}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->getCurrentSlot(Lcom/android/server/am/ProcessRecord;)I

    move-result v1

    .line 465
    .local v1, "slot":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_19

    .line 466
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aget-object v2, v2, v1

    if-ne v2, v0, :cond_19

    .line 467
    iget-object v2, p0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNodes;->mLastNode:[Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    iget-object v3, v0, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->mPrev:Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;

    aput-object v3, v2, v1

    .line 470
    :cond_19
    invoke-virtual {v0}, Lcom/android/server/am/OomAdjusterModernImpl$ProcessRecordNode;->unlink()V

    .line 471
    return-void
.end method
