.class final Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;
.super Ljava/lang/StackStreamFactory$FrameBuffer;
.source "StackStreamFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/StackStreamFactory$StackFrameTraverser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "StackFrameBuffer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/StackStreamFactory$FrameBuffer<",
        "Ljava/lang/StackFrameInfo;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist stackFrames:[Ljava/lang/StackFrameInfo;

.field final synthetic blacklist this$0:Ljava/lang/StackStreamFactory$StackFrameTraverser;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 566
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/StackStreamFactory$StackFrameTraverser;I)V
    .registers 7
    .param p1, "this$0"    # Ljava/lang/StackStreamFactory$StackFrameTraverser;
    .param p2, "initialBatchSize"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 568
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    iput-object p1, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->this$0:Ljava/lang/StackStreamFactory$StackFrameTraverser;

    .line 569
    invoke-direct {p0, p2}, Ljava/lang/StackStreamFactory$FrameBuffer;-><init>(I)V

    .line 571
    new-array v0, p2, [Ljava/lang/StackFrameInfo;

    iput-object v0, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    .line 572
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_a
    if-ge v0, p2, :cond_1a

    .line 573
    iget-object v1, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    new-instance v2, Ljava/lang/StackFrameInfo;

    iget-object v3, p1, Ljava/lang/StackStreamFactory$AbstractStackWalker;->walker:Ljava/lang/StackWalker;

    invoke-direct {v2, v3}, Ljava/lang/StackFrameInfo;-><init>(Ljava/lang/StackWalker;)V

    aput-object v2, v1, v0

    .line 572
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1a
    nop

    .line 575
    .end local v0    # "i":I
    return-void
.end method


# virtual methods
.method final blacklist at(I)Ljava/lang/Class;
    .registers 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 616
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    iget-object v0, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/lang/StackFrameInfo;->declaringClass()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method final blacklist filter(I)Z
    .registers 4
    .param p1, "index"    # I

    .line 621
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    iget-object v0, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/lang/StackFrameInfo;->declaringClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljdk/internal/vm/Continuation;

    nop

    if-ne v0, v1, :cond_1f

    iget-object v0, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    aget-object v0, v0, p1

    .line 622
    invoke-virtual {v0}, Ljava/lang/StackFrameInfo;->getMethodName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "yield0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v0, 0x1

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    .line 621
    :goto_20
    return v0
.end method

.method bridge synthetic blacklist frames()[Ljava/lang/Object;
    .registers 2

    .line 566
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->frames()[Ljava/lang/StackFrameInfo;

    move-result-object v0

    return-object v0
.end method

.method blacklist frames()[Ljava/lang/StackFrameInfo;
    .registers 2

    .line 579
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    iget-object v0, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    return-object v0
.end method

.method bridge synthetic blacklist nextStackFrame()Ljava/lang/Object;
    .registers 2

    .line 566
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->nextStackFrame()Ljava/lang/StackFrameInfo;

    move-result-object v0

    return-object v0
.end method

.method blacklist nextStackFrame()Ljava/lang/StackFrameInfo;
    .registers 4

    .line 605
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$FrameBuffer;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 609
    iget-object v0, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    iget v1, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->origin:I

    aget-object v0, v0, v1

    .line 610
    .local v0, "frame":Ljava/lang/StackFrameInfo;
    iget v1, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->origin:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->origin:I

    .line 611
    return-object v0

    .line 606
    .end local v0    # "frame":Ljava/lang/StackFrameInfo;
    :cond_13
    new-instance v0, Ljava/util/NoSuchElementException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "origin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->origin:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " fence="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->fence:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist resize(II)V
    .registers 8
    .param p1, "startIndex"    # I
    .param p2, "elements"    # I

    .line 584
    .local p0, "this":Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;, "Ljava/lang/StackStreamFactory$StackFrameTraverser<TT;>.StackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$FrameBuffer;->isActive()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 587
    nop

    .line 590
    add-int v0, p1, p2

    .line 591
    .local v0, "size":I
    iget-object v1, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    array-length v1, v1

    if-ge v1, v0, :cond_18

    .line 592
    new-array v1, v0, [Ljava/lang/StackFrameInfo;

    .line 594
    .local v1, "newFrames":[Ljava/lang/StackFrameInfo;
    iget-object v2, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 595
    iput-object v1, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    .line 597
    .end local v1    # "newFrames":[Ljava/lang/StackFrameInfo;
    :cond_18
    move v1, p1

    .local v1, "i":I
    :goto_19
    if-ge v1, v0, :cond_2b

    .line 598
    iget-object v2, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->stackFrames:[Ljava/lang/StackFrameInfo;

    new-instance v3, Ljava/lang/StackFrameInfo;

    iget-object v4, p0, Ljava/lang/StackStreamFactory$StackFrameTraverser$StackFrameBuffer;->this$0:Ljava/lang/StackStreamFactory$StackFrameTraverser;

    iget-object v4, v4, Ljava/lang/StackStreamFactory$AbstractStackWalker;->walker:Ljava/lang/StackWalker;

    invoke-direct {v3, v4}, Ljava/lang/StackFrameInfo;-><init>(Ljava/lang/StackWalker;)V

    aput-object v3, v2, v1

    .line 597
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_2b
    nop

    .line 600
    .end local v1    # "i":I
    iput v0, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->currentBatchSize:I

    .line 601
    return-void

    .line 585
    .end local v0    # "size":I
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "inactive frame buffer can\'t be resized"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
