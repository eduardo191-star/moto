.class Ljava/util/stream/Gatherers$1FixedWindow;
.super Ljava/lang/Object;
.source "Gatherers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/Gatherers;->windowFixed(I)Ljava/util/stream/Gatherer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "FixedWindow"
.end annotation


# instance fields
.field blacklist at:I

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

    .line 95
    iput p1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->val$windowSize:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    const/4 p1, 0x0

    iput p1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    .line 97
    iget p1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->val$windowSize:I

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->window:[Ljava/lang/Object;

    .line 98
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

    .line 116
    .local p1, "downstream":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-Ljava/util/List<TTR;>;>;"
    iget v0, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    if-lez v0, :cond_27

    invoke-interface {p1}, Ljava/util/stream/Gatherer$Downstream;->isRejecting()Z

    move-result v0

    if-nez v0, :cond_27

    .line 117
    iget v0, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 118
    .local v0, "lastWindow":[Ljava/lang/Object;
    iget-object v1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->window:[Ljava/lang/Object;

    iget v2, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->window:[Ljava/lang/Object;

    .line 120
    iput v3, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    .line 121
    nop

    .line 122
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaUtilCollectionAccess()Ljdk/internal/access/JavaUtilCollectionAccess;

    move-result-object v1

    .line 123
    invoke-interface {v1, v0}, Ljdk/internal/access/JavaUtilCollectionAccess;->listFromTrustedArrayNullsAllowed([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 121
    invoke-interface {p1, v1}, Ljava/util/stream/Gatherer$Downstream;->push(Ljava/lang/Object;)Z

    .line 126
    .end local v0    # "lastWindow":[Ljava/lang/Object;
    :cond_27
    return-void
.end method

.method blacklist integrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTR;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-",
            "Ljava/util/List<",
            "TTR;>;>;)Z"
        }
    .end annotation

    .line 101
    .local p1, "element":Ljava/lang/Object;, "TTR;"
    .local p2, "downstream":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-Ljava/util/List<TTR;>;>;"
    iget-object v0, p0, Ljava/util/stream/Gatherers$1FixedWindow;->window:[Ljava/lang/Object;

    iget v1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    aput-object p1, v0, v1

    .line 102
    iget v0, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    iget v1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->val$windowSize:I

    if-ge v0, v1, :cond_12

    .line 103
    const/4 v0, 0x1

    return v0

    .line 105
    :cond_12
    iget-object v0, p0, Ljava/util/stream/Gatherers$1FixedWindow;->window:[Ljava/lang/Object;

    .line 106
    .local v0, "oldWindow":[Ljava/lang/Object;
    iget v1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->val$windowSize:I

    new-array v1, v1, [Ljava/lang/Object;

    iput-object v1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->window:[Ljava/lang/Object;

    .line 107
    const/4 v1, 0x0

    iput v1, p0, Ljava/util/stream/Gatherers$1FixedWindow;->at:I

    .line 108
    nop

    .line 109
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaUtilCollectionAccess()Ljdk/internal/access/JavaUtilCollectionAccess;

    move-result-object v1

    .line 110
    invoke-interface {v1, v0}, Ljdk/internal/access/JavaUtilCollectionAccess;->listFromTrustedArrayNullsAllowed([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 108
    invoke-interface {p2, v1}, Ljava/util/stream/Gatherer$Downstream;->push(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method
