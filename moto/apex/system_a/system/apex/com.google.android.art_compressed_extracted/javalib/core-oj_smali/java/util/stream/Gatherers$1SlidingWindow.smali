.class Ljava/util/stream/Gatherers$1SlidingWindow;
.super Ljava/lang/Object;
.source "Gatherers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/Gatherers;->windowSliding(I)Ljava/util/stream/Gatherer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SlidingWindow"
.end annotation


# instance fields
.field blacklist at:I

.field blacklist firstWindow:Z

.field final synthetic blacklist val$windowSize:I

.field blacklist window:[Ljava/lang/Object;


# direct methods
.method constructor blacklist <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 185
    iput p1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->val$windowSize:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    const/4 p1, 0x1

    iput-boolean p1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->firstWindow:Z

    .line 187
    const/4 p1, 0x0

    iput p1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    .line 188
    iget p1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->val$windowSize:I

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->window:[Ljava/lang/Object;

    .line 189
    return-void
.end method


# virtual methods
.method blacklist finish(Ljava/util/stream/Gatherer$Downstream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-",
            "Ljava/util/List<",
            "TTR;>;>;)V"
        }
    .end annotation

    .line 210
    .local p1, "downstream":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-Ljava/util/List<TTR;>;>;"
    iget-boolean v0, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->firstWindow:Z

    if-eqz v0, :cond_2b

    iget v0, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    if-lez v0, :cond_2b

    invoke-interface {p1}, Ljava/util/stream/Gatherer$Downstream;->isRejecting()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 211
    iget v0, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 212
    .local v0, "lastWindow":[Ljava/lang/Object;
    iget-object v1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->window:[Ljava/lang/Object;

    iget v2, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 213
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->window:[Ljava/lang/Object;

    .line 214
    iput v3, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    .line 215
    nop

    .line 216
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaUtilCollectionAccess()Ljdk/internal/access/JavaUtilCollectionAccess;

    move-result-object v1

    .line 217
    invoke-interface {v1, v0}, Ljdk/internal/access/JavaUtilCollectionAccess;->listFromTrustedArrayNullsAllowed([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 215
    invoke-interface {p1, v1}, Ljava/util/stream/Gatherer$Downstream;->push(Ljava/lang/Object;)Z

    .line 220
    .end local v0    # "lastWindow":[Ljava/lang/Object;
    :cond_2b
    return-void
.end method

.method blacklist integrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTR;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-",
            "Ljava/util/List<",
            "TTR;>;>;)Z"
        }
    .end annotation

    .line 192
    .local p1, "element":Ljava/lang/Object;, "TTR;"
    .local p2, "downstream":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-Ljava/util/List<TTR;>;>;"
    iget-object v0, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->window:[Ljava/lang/Object;

    iget v1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    aput-object p1, v0, v1

    .line 193
    iget v0, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    iget v1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->val$windowSize:I

    const/4 v2, 0x1

    if-ge v0, v1, :cond_12

    .line 194
    return v2

    .line 196
    :cond_12
    iget-object v0, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->window:[Ljava/lang/Object;

    .line 197
    .local v0, "oldWindow":[Ljava/lang/Object;
    iget v1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->val$windowSize:I

    new-array v1, v1, [Ljava/lang/Object;

    .line 198
    .local v1, "newWindow":[Ljava/lang/Object;
    iget v3, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->val$windowSize:I

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    invoke-static {v0, v2, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 199
    iput-object v1, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->window:[Ljava/lang/Object;

    .line 200
    iget v3, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    sub-int/2addr v3, v2

    iput v3, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->at:I

    .line 201
    iput-boolean v4, p0, Ljava/util/stream/Gatherers$1SlidingWindow;->firstWindow:Z

    .line 202
    nop

    .line 203
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaUtilCollectionAccess()Ljdk/internal/access/JavaUtilCollectionAccess;

    move-result-object v2

    .line 204
    invoke-interface {v2, v0}, Ljdk/internal/access/JavaUtilCollectionAccess;->listFromTrustedArrayNullsAllowed([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 202
    invoke-interface {p2, v2}, Ljava/util/stream/Gatherer$Downstream;->push(Ljava/lang/Object;)Z

    move-result v2

    return v2
.end method
