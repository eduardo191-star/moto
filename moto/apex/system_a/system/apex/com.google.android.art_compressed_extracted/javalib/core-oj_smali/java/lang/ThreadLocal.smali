.class public Ljava/lang/ThreadLocal;
.super Ljava/lang/Object;
.source "ThreadLocal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/ThreadLocal$SuppliedThreadLocal;,
        Ljava/lang/ThreadLocal$ThreadLocalMap;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o HASH_INCREMENT:I = 0x61c88647

.field private static final blacklist TRACE_VTHREAD_LOCALS:Z

.field private static final greylist-max-o nextHashCode:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final greylist-max-o threadLocalHashCode:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetthreadLocalHashCode(Ljava/lang/ThreadLocal;)I
    .registers 1

    .line 0
    iget p0, p0, Ljava/lang/ThreadLocal;->threadLocalHashCode:I

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 81
    nop

    .line 82
    invoke-static {}, Ljava/lang/ThreadLocal;->traceVirtualThreadLocals()Z

    move-result v0

    sput-boolean v0, Ljava/lang/ThreadLocal;->TRACE_VTHREAD_LOCALS:Z

    .line 100
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Ljava/lang/ThreadLocal;->nextHashCode:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor whitelist test-api <init>()V
    .registers 2

    .line 160
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    invoke-static {}, Ljava/lang/ThreadLocal;->nextHashCode()I

    move-result v0

    iput v0, p0, Ljava/lang/ThreadLocal;->threadLocalHashCode:I

    .line 161
    return-void
.end method

.method static greylist-max-o createInheritedMap(Ljava/lang/ThreadLocal$ThreadLocalMap;)Ljava/lang/ThreadLocal$ThreadLocalMap;
    .registers 3
    .param p0, "parentMap"    # Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 328
    new-instance v0, Ljava/lang/ThreadLocal$ThreadLocalMap;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/lang/ThreadLocal$ThreadLocalMap;-><init>(Ljava/lang/ThreadLocal$ThreadLocalMap;Ljava/lang/ThreadLocal-IA;)V

    return-object v0
.end method

.method static blacklist dumpStackIfVirtualThread()V
    .registers 0

    .line 842
    return-void
.end method

.method private blacklist get(Ljava/lang/Thread;)Ljava/lang/Object;
    .registers 5
    .param p1, "t"    # Ljava/lang/Thread;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            ")TT;"
        }
    .end annotation

    .line 185
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->getMap(Ljava/lang/Thread;)Ljava/lang/ThreadLocal$ThreadLocalMap;

    move-result-object v0

    .line 186
    .local v0, "map":Ljava/lang/ThreadLocal$ThreadLocalMap;
    if-eqz v0, :cond_f

    .line 187
    invoke-static {v0, p0}, Ljava/lang/ThreadLocal$ThreadLocalMap;->-$$Nest$mgetEntry(Ljava/lang/ThreadLocal$ThreadLocalMap;Ljava/lang/ThreadLocal;)Ljava/lang/ThreadLocal$ThreadLocalMap$Entry;

    move-result-object v1

    .line 188
    .local v1, "e":Ljava/lang/ThreadLocal$ThreadLocalMap$Entry;
    if-eqz v1, :cond_f

    .line 190
    iget-object v2, v1, Ljava/lang/ThreadLocal$ThreadLocalMap$Entry;->value:Ljava/lang/Object;

    .line 191
    .local v2, "result":Ljava/lang/Object;, "TT;"
    return-object v2

    .line 194
    .end local v1    # "e":Ljava/lang/ThreadLocal$ThreadLocalMap$Entry;
    .end local v2    # "result":Ljava/lang/Object;, "TT;"
    :cond_f
    invoke-direct {p0, p1}, Ljava/lang/ThreadLocal;->setInitialValue(Ljava/lang/Thread;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method private blacklist isPresent(Ljava/lang/Thread;)Z
    .registers 5
    .param p1, "t"    # Ljava/lang/Thread;

    .line 210
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->getMap(Ljava/lang/Thread;)Ljava/lang/ThreadLocal$ThreadLocalMap;

    move-result-object v0

    .line 211
    .local v0, "map":Ljava/lang/ThreadLocal$ThreadLocalMap;
    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 212
    invoke-static {v0, p0}, Ljava/lang/ThreadLocal$ThreadLocalMap;->-$$Nest$mgetEntry(Ljava/lang/ThreadLocal$ThreadLocalMap;Ljava/lang/ThreadLocal;)Ljava/lang/ThreadLocal$ThreadLocalMap$Entry;

    move-result-object v2

    if-eqz v2, :cond_e

    const/4 v1, 0x1

    :cond_e
    return v1

    .line 214
    :cond_f
    return v1
.end method

.method private static greylist-max-o nextHashCode()I
    .registers 2

    .line 114
    sget-object v0, Ljava/lang/ThreadLocal;->nextHashCode:Ljava/util/concurrent/atomic/AtomicInteger;

    const v1, 0x61c88647

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndAdd(I)I

    move-result v0

    return v0
.end method

.method private blacklist remove(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "t"    # Ljava/lang/Thread;

    .line 292
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->getMap(Ljava/lang/Thread;)Ljava/lang/ThreadLocal$ThreadLocalMap;

    move-result-object v0

    .line 293
    .local v0, "m":Ljava/lang/ThreadLocal$ThreadLocalMap;
    if-eqz v0, :cond_9

    .line 294
    invoke-static {v0, p0}, Ljava/lang/ThreadLocal$ThreadLocalMap;->-$$Nest$mremove(Ljava/lang/ThreadLocal$ThreadLocalMap;Ljava/lang/ThreadLocal;)V

    .line 296
    :cond_9
    return-void
.end method

.method private blacklist set(Ljava/lang/Thread;Ljava/lang/Object;)V
    .registers 4
    .param p1, "t"    # Ljava/lang/Thread;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "TT;)V"
        }
    .end annotation

    .line 263
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    .local p2, "value":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->getMap(Ljava/lang/Thread;)Ljava/lang/ThreadLocal$ThreadLocalMap;

    move-result-object v0

    .line 264
    .local v0, "map":Ljava/lang/ThreadLocal$ThreadLocalMap;
    if-eqz v0, :cond_a

    .line 265
    invoke-static {v0, p0, p2}, Ljava/lang/ThreadLocal$ThreadLocalMap;->-$$Nest$mset(Ljava/lang/ThreadLocal$ThreadLocalMap;Ljava/lang/ThreadLocal;Ljava/lang/Object;)V

    goto :goto_d

    .line 267
    :cond_a
    invoke-virtual {p0, p1, p2}, Ljava/lang/ThreadLocal;->createMap(Ljava/lang/Thread;Ljava/lang/Object;)V

    .line 269
    :goto_d
    return-void
.end method

.method private blacklist setInitialValue(Ljava/lang/Thread;)Ljava/lang/Object;
    .registers 5
    .param p1, "t"    # Ljava/lang/Thread;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            ")TT;"
        }
    .end annotation

    .line 225
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->initialValue()Ljava/lang/Object;

    move-result-object v0

    .line 226
    .local v0, "value":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->getMap(Ljava/lang/Thread;)Ljava/lang/ThreadLocal$ThreadLocalMap;

    move-result-object v1

    .line 227
    .local v1, "map":Ljava/lang/ThreadLocal$ThreadLocalMap;
    if-eqz v1, :cond_e

    .line 228
    invoke-static {v1, p0, v0}, Ljava/lang/ThreadLocal$ThreadLocalMap;->-$$Nest$mset(Ljava/lang/ThreadLocal$ThreadLocalMap;Ljava/lang/ThreadLocal;Ljava/lang/Object;)V

    goto :goto_11

    .line 230
    :cond_e
    invoke-virtual {p0, p1, v0}, Ljava/lang/ThreadLocal;->createMap(Ljava/lang/Thread;Ljava/lang/Object;)V

    .line 232
    :goto_11
    instance-of v2, p0, Ljdk/internal/misc/TerminatingThreadLocal;

    nop

    if-eqz v2, :cond_1c

    move-object v2, p0

    check-cast v2, Ljdk/internal/misc/TerminatingThreadLocal;

    .line 233
    .local v2, "ttl":Ljdk/internal/misc/TerminatingThreadLocal;, "Ljdk/internal/misc/TerminatingThreadLocal<*>;"
    invoke-static {v2}, Ljdk/internal/misc/TerminatingThreadLocal;->register(Ljdk/internal/misc/TerminatingThreadLocal;)V

    .line 235
    .end local v2    # "ttl":Ljdk/internal/misc/TerminatingThreadLocal;, "Ljdk/internal/misc/TerminatingThreadLocal<*>;"
    :cond_1c
    sget-boolean v2, Ljava/lang/ThreadLocal;->TRACE_VTHREAD_LOCALS:Z

    if-eqz v2, :cond_23

    .line 236
    invoke-static {}, Ljava/lang/ThreadLocal;->dumpStackIfVirtualThread()V

    .line 238
    :cond_23
    return-object v0
.end method

.method private static blacklist traceVirtualThreadLocals()Z
    .registers 1

    .line 814
    const/4 v0, 0x0

    return v0
.end method

.method public static whitelist test-api withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "+TS;>;)",
            "Ljava/lang/ThreadLocal<",
            "TS;>;"
        }
    .end annotation

    .line 153
    .local p0, "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<+TS;>;"
    new-instance v0, Ljava/lang/ThreadLocal$SuppliedThreadLocal;

    invoke-direct {v0, p0}, Ljava/lang/ThreadLocal$SuppliedThreadLocal;-><init>(Ljava/util/function/Supplier;)V

    return-object v0
.end method


# virtual methods
.method greylist-max-o childValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    .line 340
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    .local p1, "parentValue":Ljava/lang/Object;, "TT;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method greylist-max-o createMap(Ljava/lang/Thread;Ljava/lang/Object;)V
    .registers 4
    .param p1, "t"    # Ljava/lang/Thread;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "TT;)V"
        }
    .end annotation

    .line 317
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    .local p2, "firstValue":Ljava/lang/Object;, "TT;"
    new-instance v0, Ljava/lang/ThreadLocal$ThreadLocalMap;

    invoke-direct {v0, p0, p2}, Ljava/lang/ThreadLocal$ThreadLocalMap;-><init>(Ljava/lang/ThreadLocal;Ljava/lang/Object;)V

    iput-object v0, p1, Ljava/lang/Thread;->threadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 318
    return-void
.end method

.method public whitelist test-api get()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 172
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/ThreadLocal;->get(Ljava/lang/Thread;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method blacklist getCarrierThreadLocal()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 180
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    nop

    .line 181
    invoke-static {}, Ljava/lang/Thread;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/ThreadLocal;->get(Ljava/lang/Thread;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method greylist-max-r getMap(Ljava/lang/Thread;)Ljava/lang/ThreadLocal$ThreadLocalMap;
    .registers 3
    .param p1, "t"    # Ljava/lang/Thread;

    .line 306
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    iget-object v0, p1, Ljava/lang/Thread;->threadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    return-object v0
.end method

.method protected whitelist test-api initialValue()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 139
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    const/4 v0, 0x0

    return-object v0
.end method

.method blacklist isCarrierThreadLocalPresent()Z
    .registers 2

    .line 205
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    nop

    .line 206
    invoke-static {}, Ljava/lang/Thread;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/ThreadLocal;->isPresent(Ljava/lang/Thread;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api remove()V
    .registers 2

    .line 283
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/ThreadLocal;->remove(Ljava/lang/Thread;)V

    .line 284
    return-void
.end method

.method blacklist removeCarrierThreadLocal()V
    .registers 2

    .line 287
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    nop

    .line 288
    invoke-static {}, Ljava/lang/Thread;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/ThreadLocal;->remove(Ljava/lang/Thread;)V

    .line 289
    return-void
.end method

.method public whitelist test-api set(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 251
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    .local p1, "value":Ljava/lang/Object;, "TT;"
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Thread;Ljava/lang/Object;)V

    .line 252
    sget-boolean v0, Ljava/lang/ThreadLocal;->TRACE_VTHREAD_LOCALS:Z

    if-eqz v0, :cond_e

    .line 253
    invoke-static {}, Ljava/lang/ThreadLocal;->dumpStackIfVirtualThread()V

    .line 255
    :cond_e
    return-void
.end method

.method blacklist setCarrierThreadLocal(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 258
    .local p0, "this":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<TT;>;"
    .local p1, "value":Ljava/lang/Object;, "TT;"
    nop

    .line 259
    invoke-static {}, Ljava/lang/Thread;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Thread;Ljava/lang/Object;)V

    .line 260
    return-void
.end method
