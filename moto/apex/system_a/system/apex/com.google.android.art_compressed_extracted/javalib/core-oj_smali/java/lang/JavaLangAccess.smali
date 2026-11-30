.class public final Ljava/lang/JavaLangAccess;
.super Ljava/lang/Object;
.source "JavaLangAccess.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist currentCarrierThread()Ljava/lang/Thread;
    .registers 2

    .line 502
    invoke-static {}, Ljava/lang/Thread;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getAllThreads()[Ljava/lang/Thread;
    .registers 2

    .line 466
    invoke-static {}, Ljava/lang/Thread;->getAllThreads()[Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getBytesNoRepl(Ljava/lang/String;Ljava/nio/charset/Charset;)[B
    .registers 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 328
    invoke-static {p1, p2}, Ljava/lang/String;->getBytesNoRepl(Ljava/lang/String;Ljava/nio/charset/Charset;)[B

    move-result-object v0

    return-object v0
.end method

.method public blacklist getCarrierThreadLocal(Ljdk/internal/misc/CarrierThreadLocal;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljdk/internal/misc/CarrierThreadLocal<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 516
    .local p1, "local":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<TT;>;"
    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->getCarrierThreadLocal()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getContinuation(Ljava/lang/Thread;)Ljdk/internal/vm/Continuation;
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 561
    invoke-virtual {p1}, Ljava/lang/Thread;->getContinuation()Ljdk/internal/vm/Continuation;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getEnumConstantsShared(Ljava/lang/Class;)[Ljava/lang/Enum;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;)[TE;"
        }
    .end annotation

    .line 99
    .local p1, "klass":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    invoke-virtual {p1}, Ljava/lang/Class;->getEnumConstantsShared()[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Enum;

    return-object v0
.end method

.method public blacklist headStackableScope(Ljava/lang/Thread;)Ljdk/internal/vm/StackableScope;
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 487
    invoke-virtual {p1}, Ljava/lang/Thread;->headStackableScopes()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    return-object v0
.end method

.method public blacklist isCarrierThreadLocalPresent(Ljdk/internal/misc/CarrierThreadLocal;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljdk/internal/misc/CarrierThreadLocal<",
            "*>;)Z"
        }
    .end annotation

    .line 538
    .local p1, "local":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<*>;"
    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->isCarrierThreadLocalPresent()Z

    move-result v0

    return v0
.end method

.method public blacklist newStringNoRepl([BLjava/nio/charset/Charset;)Ljava/lang/String;
    .registers 4
    .param p1, "bytes"    # [B
    .param p2, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 311
    invoke-static {p1, p2}, Ljava/lang/String;->newStringNoRepl([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parkVirtualThread()V
    .registers 3

    .line 583
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 584
    .local v0, "thread":Ljava/lang/Thread;
    instance-of v1, v0, Ljava/lang/BaseVirtualThread;

    if-eqz v1, :cond_f

    move-object v1, v0

    check-cast v1, Ljava/lang/BaseVirtualThread;

    .line 585
    .local v1, "vthread":Ljava/lang/BaseVirtualThread;
    invoke-virtual {v1}, Ljava/lang/BaseVirtualThread;->park()V

    .line 589
    return-void

    .line 587
    .end local v1    # "vthread":Ljava/lang/BaseVirtualThread;
    :cond_f
    new-instance v1, Ljava/lang/WrongThreadException;

    invoke-direct {v1}, Ljava/lang/WrongThreadException;-><init>()V

    throw v1
.end method

.method public blacklist parkVirtualThread(J)V
    .registers 5
    .param p1, "nanos"    # J

    .line 597
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 598
    .local v0, "thread":Ljava/lang/Thread;
    instance-of v1, v0, Ljava/lang/BaseVirtualThread;

    if-eqz v1, :cond_f

    move-object v1, v0

    check-cast v1, Ljava/lang/BaseVirtualThread;

    .line 599
    .local v1, "vthread":Ljava/lang/BaseVirtualThread;
    invoke-virtual {v1, p1, p2}, Ljava/lang/BaseVirtualThread;->parkNanos(J)V

    .line 603
    return-void

    .line 601
    .end local v1    # "vthread":Ljava/lang/BaseVirtualThread;
    :cond_f
    new-instance v1, Ljava/lang/WrongThreadException;

    invoke-direct {v1}, Ljava/lang/WrongThreadException;-><init>()V

    throw v1
.end method

.method public blacklist removeCarrierThreadLocal(Ljdk/internal/misc/CarrierThreadLocal;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljdk/internal/misc/CarrierThreadLocal<",
            "*>;)V"
        }
    .end annotation

    .line 530
    .local p1, "local":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<*>;"
    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->removeCarrierThreadLocal()V

    .line 531
    return-void
.end method

.method public blacklist setCarrierThreadLocal(Ljdk/internal/misc/CarrierThreadLocal;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljdk/internal/misc/CarrierThreadLocal<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 523
    .local p1, "local":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<TT;>;"
    .local p2, "value":Ljava/lang/Object;, "TT;"
    invoke-virtual {p1, p2}, Ljava/lang/ThreadLocal;->setCarrierThreadLocal(Ljava/lang/Object;)V

    .line 524
    return-void
.end method

.method public blacklist setContinuation(Ljava/lang/Thread;Ljdk/internal/vm/Continuation;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;
    .param p2, "continuation"    # Ljdk/internal/vm/Continuation;

    .line 568
    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setContinuation(Ljdk/internal/vm/Continuation;)V

    .line 569
    return-void
.end method

.method public blacklist setHeadStackableScope(Ljdk/internal/vm/StackableScope;)V
    .registers 2
    .param p1, "scope"    # Ljdk/internal/vm/StackableScope;

    .line 494
    invoke-static {p1}, Ljava/lang/Thread;->setHeadStackableScope(Ljdk/internal/vm/StackableScope;)V

    .line 495
    return-void
.end method

.method public blacklist start(Ljava/lang/Thread;Ljdk/internal/vm/ThreadContainer;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;
    .param p2, "container"    # Ljdk/internal/vm/ThreadContainer;

    .line 480
    invoke-virtual {p1, p2}, Ljava/lang/Thread;->start(Ljdk/internal/vm/ThreadContainer;)V

    .line 481
    return-void
.end method

.method public blacklist threadContainer(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 473
    invoke-virtual {p1}, Ljava/lang/Thread;->threadContainer()Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    return-object v0
.end method

.method public blacklist unparkVirtualThread(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 613
    instance-of v0, p1, Ljava/lang/BaseVirtualThread;

    if-eqz v0, :cond_b

    move-object v0, p1

    check-cast v0, Ljava/lang/BaseVirtualThread;

    .line 614
    .local v0, "vthread":Ljava/lang/BaseVirtualThread;
    invoke-virtual {v0}, Ljava/lang/BaseVirtualThread;->unpark()V

    .line 618
    return-void

    .line 616
    .end local v0    # "vthread":Ljava/lang/BaseVirtualThread;
    :cond_b
    new-instance v0, Ljava/lang/WrongThreadException;

    invoke-direct {v0}, Ljava/lang/WrongThreadException;-><init>()V

    throw v0
.end method

.method public blacklist virtualThreadContinuationScope()Ljdk/internal/vm/ContinuationScope;
    .registers 2

    .line 575
    invoke-static {}, Ljava/lang/VirtualThread;->continuationScope()Ljdk/internal/vm/ContinuationScope;

    move-result-object v0

    return-object v0
.end method
