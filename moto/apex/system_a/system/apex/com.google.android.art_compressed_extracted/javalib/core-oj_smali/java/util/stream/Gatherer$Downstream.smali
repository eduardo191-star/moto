.class public interface abstract Ljava/util/stream/Gatherer$Downstream;
.super Ljava/lang/Object;
.source "Gatherer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/Gatherer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Downstream"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# virtual methods
.method public whitelist test-api isRejecting()Z
    .registers 2

    .line 513
    .local p0, "this":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<TT;>;"
    const/4 v0, 0x0

    return v0
.end method

.method public abstract whitelist test-api push(Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation
.end method
