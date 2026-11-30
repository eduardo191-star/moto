.class final Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;
.super Ljava/lang/StackStreamFactory$FrameBuffer;
.source "StackStreamFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/StackStreamFactory$CallerClassFinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ClassBuffer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/StackStreamFactory$FrameBuffer<",
        "Ljava/lang/Class<",
        "*>;>;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field blacklist classes:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 747
    return-void
.end method

.method constructor blacklist <init>(I)V
    .registers 3
    .param p1, "batchSize"    # I

    .line 750
    invoke-direct {p0, p1}, Ljava/lang/StackStreamFactory$FrameBuffer;-><init>(I)V

    .line 751
    new-array v0, p1, [Ljava/lang/Class;

    iput-object v0, p0, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->classes:[Ljava/lang/Class;

    .line 752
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

    .line 758
    iget-object v0, p0, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->classes:[Ljava/lang/Class;

    aget-object v0, v0, p1

    return-object v0
.end method

.method final blacklist filter(I)Z
    .registers 3
    .param p1, "index"    # I

    .line 761
    const/4 v0, 0x0

    return v0
.end method

.method blacklist frames()[Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 755
    iget-object v0, p0, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->classes:[Ljava/lang/Class;

    return-object v0
.end method

.method bridge synthetic blacklist frames()[Ljava/lang/Object;
    .registers 2

    .line 747
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->frames()[Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method blacklist resize(II)V
    .registers 7
    .param p1, "startIndex"    # I
    .param p2, "elements"    # I

    .line 778
    invoke-virtual {p0}, Ljava/lang/StackStreamFactory$FrameBuffer;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 781
    nop

    .line 784
    add-int v0, p1, p2

    .line 785
    .local v0, "size":I
    iget-object v1, p0, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->classes:[Ljava/lang/Class;

    array-length v1, v1

    if-ge v1, v0, :cond_1a

    .line 788
    iget-object v1, p0, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->classes:[Ljava/lang/Class;

    .line 789
    .local v1, "prev":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    new-array v2, v0, [Ljava/lang/Class;

    iput-object v2, p0, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->classes:[Ljava/lang/Class;

    .line 790
    iget-object v2, p0, Ljava/lang/StackStreamFactory$CallerClassFinder$ClassBuffer;->classes:[Ljava/lang/Class;

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 792
    .end local v1    # "prev":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_1a
    iput v0, p0, Ljava/lang/StackStreamFactory$FrameBuffer;->currentBatchSize:I

    .line 793
    return-void

    .line 779
    .end local v0    # "size":I
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "inactive frame buffer can\'t be resized"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
