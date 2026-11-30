.class public Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;
.super Ljava/lang/Object;
.source "TransformedIterator.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/lang/Iterable;


# instance fields
.field final backingIterator:Ljava/util/Iterator;

.field final transformFunction:Ljava/util/function/Function;


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ljava/util/function/Function;)V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;->backingIterator:Ljava/util/Iterator;

    .line 56
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;->transformFunction:Ljava/util/function/Function;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;->backingIterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 1

    .line 0
    return-object p0
.end method

.method public final next()Ljava/lang/Object;
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;->transformFunction:Ljava/util/function/Function;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;->backingIterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final remove()V
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;->backingIterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
