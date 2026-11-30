.class Ljava/lang/Thread$WeakClassKey;
.super Ljava/lang/ref/WeakReference;
.source "Thread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "WeakClassKey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ref/WeakReference<",
        "Ljava/lang/Class<",
        "*>;>;"
    }
.end annotation


# instance fields
.field private final greylist-max-o hash:I


# direct methods
.method constructor greylist-max-o <init>(Ljava/lang/Class;Ljava/lang/ref/ReferenceQueue;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Class<",
            "*>;>;)V"
        }
    .end annotation

    .line 3447
    .local p1, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "refQueue":Ljava/lang/ref/ReferenceQueue;, "Ljava/lang/ref/ReferenceQueue<Ljava/lang/Class<*>;>;"
    invoke-direct {p0, p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 3448
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Ljava/lang/Thread$WeakClassKey;->hash:I

    .line 3449
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "obj"    # Ljava/lang/Object;

    .line 3467
    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    .line 3468
    return v0

    .line 3470
    :cond_4
    instance-of v1, p1, Ljava/lang/Thread$WeakClassKey;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    .line 3471
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 3472
    .local v1, "referent":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    nop

    if-eqz v1, :cond_1d

    move-object v3, p1

    check-cast v3, Ljava/lang/Thread$WeakClassKey;

    .line 3473
    invoke-virtual {v3, v1}, Ljava/lang/ref/Reference;->refersTo(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_1e

    :cond_1d
    move v0, v2

    .line 3472
    :goto_1e
    return v0

    .line 3475
    .end local v1    # "referent":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_1f
    return v2
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 3456
    iget v0, p0, Ljava/lang/Thread$WeakClassKey;->hash:I

    return v0
.end method
