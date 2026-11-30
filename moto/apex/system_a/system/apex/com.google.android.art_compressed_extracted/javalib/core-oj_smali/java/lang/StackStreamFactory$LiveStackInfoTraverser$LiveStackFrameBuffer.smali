.class final Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;
.super Ljava/lang/StackStreamFactory$FrameBuffer;
.source "StackStreamFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/StackStreamFactory$LiveStackInfoTraverser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "LiveStackFrameBuffer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/StackStreamFactory$FrameBuffer<",
        "Ljava/lang/LiveStackFrameInfo;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist stackFrames:[Ljava/lang/LiveStackFrameInfo;

.field final synthetic blacklist this$0:Ljava/lang/StackStreamFactory$LiveStackInfoTraverser;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 842
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/StackStreamFactory$LiveStackInfoTraverser;I)V
    .registers 7
    .param p1, "this$0"    # Ljava/lang/StackStreamFactory$LiveStackInfoTraverser;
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

    .line 844
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    iput-object p1, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->this$0:Ljava/lang/StackStreamFactory$LiveStackInfoTraverser;

    .line 845
    invoke-direct {p0, p2}, Ljava/lang/StackStreamFactory$FrameBuffer;-><init>(I)V

    .line 846
    new-array v0, p2, [Ljava/lang/LiveStackFrameInfo;

    iput-object v0, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    .line 847
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_a
    if-ge v0, p2, :cond_1a

    .line 848
    iget-object v1, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    new-instance v2, Ljava/lang/LiveStackFrameInfo;

    iget-object v3, p1, Ljava/lang/StackStreamFactory$AbstractStackWalker;->walker:Ljava/lang/StackWalker;

    invoke-direct {v2, v3}, Ljava/lang/LiveStackFrameInfo;-><init>(Ljava/lang/StackWalker;)V

    aput-object v2, v1, v0

    .line 847
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1a
    nop

    .line 850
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

    .line 893
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    iget-object v0, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/lang/StackFrameInfo;->declaringClass()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method final blacklist filter(I)Z
    .registers 4
    .param p1, "index"    # I

    .line 898
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    iget-object v0, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/lang/StackFrameInfo;->declaringClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljdk/internal/vm/Continuation;

    nop

    if-ne v0, v1, :cond_1f

    iget-object v0, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    aget-object v0, v0, p1

    .line 899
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

    .line 898
    :goto_20
    return v0
.end method

.method blacklist frames()[Ljava/lang/LiveStackFrameInfo;
    .registers 2

    .line 854
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    iget-object v0, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    return-object v0
.end method

.method bridge synthetic blacklist frames()[Ljava/lang/Object;
    .registers 2

    .line 842
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->frames()[Ljava/lang/LiveStackFrameInfo;

    move-result-object v0

    return-object v0
.end method

.method blacklist nextStackFrame()Ljava/lang/LiveStackFrameInfo;
    .registers 4

    .line 882
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$FrameBuffer;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 886
    iget-object v0, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    iget v1, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->origin:I

    aget-object v0, v0, v1

    .line 887
    .local v0, "frame":Ljava/lang/LiveStackFrameInfo;
    iget v1, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->origin:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->origin:I

    .line 888
    return-object v0

    .line 883
    .end local v0    # "frame":Ljava/lang/LiveStackFrameInfo;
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

.method bridge synthetic blacklist nextStackFrame()Ljava/lang/Object;
    .registers 2

    .line 842
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->nextStackFrame()Ljava/lang/LiveStackFrameInfo;

    move-result-object v0

    return-object v0
.end method

.method blacklist resize(II)V
    .registers 8
    .param p1, "startIndex"    # I
    .param p2, "elements"    # I

    .line 859
    .local p0, "this":Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;, "Ljava/lang/StackStreamFactory$LiveStackInfoTraverser<TT;>.LiveStackFrameBuffer;"
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$FrameBuffer;->isActive()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 862
    nop

    .line 865
    add-int v0, p1, p2

    .line 866
    .local v0, "size":I
    iget-object v1, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    array-length v1, v1

    if-ge v1, v0, :cond_18

    .line 867
    new-array v1, v0, [Ljava/lang/LiveStackFrameInfo;

    .line 869
    .local v1, "newFrames":[Ljava/lang/LiveStackFrameInfo;
    iget-object v2, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 870
    iput-object v1, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    .line 873
    .end local v1    # "newFrames":[Ljava/lang/LiveStackFrameInfo;
    :cond_18
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$FrameBuffer;->startIndex()I

    move-result v1

    .local v1, "i":I
    :goto_1c
    if-ge v1, v0, :cond_2e

    .line 874
    iget-object v2, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->stackFrames:[Ljava/lang/LiveStackFrameInfo;

    new-instance v3, Ljava/lang/LiveStackFrameInfo;

    iget-object v4, p0, Ljava/lang/StackStreamFactory$LiveStackInfoTraverser$LiveStackFrameBuffer;->this$0:Ljava/lang/StackStreamFactory$LiveStackInfoTraverser;

    iget-object v4, v4, Ljava/lang/StackStreamFactory$AbstractStackWalker;->walker:Ljava/lang/StackWalker;

    invoke-direct {v3, v4}, Ljava/lang/LiveStackFrameInfo;-><init>(Ljava/lang/StackWalker;)V

    aput-object v3, v2, v1

    .line 873
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_2e
    nop

    .line 877
    .end local v1    # "i":I
    iput v0, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->currentBatchSize:I

    .line 878
    return-void

    .line 860
    .end local v0    # "size":I
    :cond_32
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "inactive frame buffer can\'t be resized"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
