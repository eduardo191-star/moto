.class public Ljdk/internal/vm/SharedThreadContainer;
.super Ljdk/internal/vm/ThreadContainer;
.source "SharedThreadContainer.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final blacklist CLOSED:Ljava/lang/invoke/VarHandle;

.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;

.field private static final blacklist VIRTUAL_THREADS:Ljava/lang/invoke/VarHandle;


# instance fields
.field private volatile blacklist closed:Z

.field private volatile blacklist key:Ljava/lang/Object;

.field private final blacklist name:Ljava/lang/String;

.field private volatile blacklist virtualThreads:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$u-RmNEjANY46o5xy6egLaVL6D24(Ljdk/internal/vm/SharedThreadContainer;Ljava/lang/Thread;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljdk/internal/vm/SharedThreadContainer;->lambda$threads$0(Ljava/lang/Thread;)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 39
    const-class v0, Ljdk/internal/vm/SharedThreadContainer;

    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v1

    sput-object v1, Ljdk/internal/vm/SharedThreadContainer;->JLA:Ljava/lang/JavaLangAccess;

    .line 44
    :try_start_8
    invoke-static {}, Ljava/lang/invoke/MethodHandles;->lookup()Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v1

    .line 45
    .local v1, "l":Ljava/lang/invoke/MethodHandles$Lookup;
    const-string v2, "closed"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v2

    sput-object v2, Ljdk/internal/vm/SharedThreadContainer;->CLOSED:Ljava/lang/invoke/VarHandle;

    .line 47
    const-string v2, "virtualThreads"

    const-class v3, Ljava/util/Set;

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v0

    sput-object v0, Ljdk/internal/vm/SharedThreadContainer;->VIRTUAL_THREADS:Ljava/lang/invoke/VarHandle;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_20} :catch_22

    .line 51
    .end local v1    # "l":Ljava/lang/invoke/MethodHandles$Lookup;
    nop

    .line 52
    return-void

    .line 49
    :catch_22
    move-exception v0

    .line 50
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/ExceptionInInitializerError;

    invoke-direct {v1, v0}, Ljava/lang/ExceptionInInitializerError;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private constructor blacklist <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;

    .line 71
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljdk/internal/vm/ThreadContainer;-><init>(Z)V

    .line 72
    iput-object p1, p0, Ljdk/internal/vm/SharedThreadContainer;->name:Ljava/lang/String;

    .line 73
    return-void
.end method

.method public static blacklist create(Ljava/lang/String;)Ljdk/internal/vm/SharedThreadContainer;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 93
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->root()Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    invoke-static {v0, p0}, Ljdk/internal/vm/SharedThreadContainer;->create(Ljdk/internal/vm/ThreadContainer;Ljava/lang/String;)Ljdk/internal/vm/SharedThreadContainer;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist create(Ljdk/internal/vm/ThreadContainer;Ljava/lang/String;)Ljdk/internal/vm/SharedThreadContainer;
    .registers 4
    .param p0, "parent"    # Ljdk/internal/vm/ThreadContainer;
    .param p1, "name"    # Ljava/lang/String;

    .line 80
    invoke-virtual {p0}, Ljdk/internal/vm/StackableScope;->owner()Ljava/lang/Thread;

    move-result-object v0

    if-nez v0, :cond_12

    .line 82
    new-instance v0, Ljdk/internal/vm/SharedThreadContainer;

    invoke-direct {v0, p1}, Ljdk/internal/vm/SharedThreadContainer;-><init>(Ljava/lang/String;)V

    .line 84
    .local v0, "container":Ljdk/internal/vm/SharedThreadContainer;
    invoke-static {v0}, Ljdk/internal/vm/ThreadContainers;->registerContainer(Ljdk/internal/vm/ThreadContainer;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Ljdk/internal/vm/SharedThreadContainer;->key:Ljava/lang/Object;

    .line 85
    return-object v0

    .line 81
    .end local v0    # "container":Ljdk/internal/vm/SharedThreadContainer;
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "parent has owner"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private synthetic blacklist lambda$threads$0(Ljava/lang/Thread;)Z
    .registers 3
    .param p1, "t"    # Ljava/lang/Thread;

    .line 132
    sget-object v0, Ljdk/internal/vm/SharedThreadContainer;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p1}, Ljava/lang/JavaLangAccess;->threadContainer(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    if-ne v0, p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 4

    .line 161
    iget-boolean v0, p0, Ljdk/internal/vm/SharedThreadContainer;->closed:Z

    if-nez v0, :cond_14

    sget-object v0, Ljdk/internal/vm/SharedThreadContainer;->CLOSED:Ljava/lang/invoke/VarHandle;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-polymorphic {v0, p0, v1, v2}, Ljava/lang/invoke/VarHandle;->compareAndSet([Ljava/lang/Object;)Z, (Ljdk/internal/vm/SharedThreadContainer;ZZ)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 162
    iget-object v0, p0, Ljdk/internal/vm/SharedThreadContainer;->key:Ljava/lang/Object;

    invoke-static {v0}, Ljdk/internal/vm/ThreadContainers;->deregisterContainer(Ljava/lang/Object;)V

    .line 164
    :cond_14
    return-void
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Ljdk/internal/vm/SharedThreadContainer;->name:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist onExit(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 124
    invoke-virtual {p1}, Ljava/lang/Thread;->isVirtual()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 125
    iget-object v0, p0, Ljdk/internal/vm/SharedThreadContainer;->virtualThreads:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 126
    :cond_b
    return-void
.end method

.method public blacklist onStart(Ljava/lang/Thread;)V
    .registers 5
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 109
    invoke-virtual {p1}, Ljava/lang/Thread;->isVirtual()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 110
    iget-object v0, p0, Ljdk/internal/vm/SharedThreadContainer;->virtualThreads:Ljava/util/Set;

    .line 111
    .local v0, "vthreads":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Thread;>;"
    if-nez v0, :cond_1a

    .line 112
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    .line 113
    sget-object v1, Ljdk/internal/vm/SharedThreadContainer;->VIRTUAL_THREADS:Ljava/lang/invoke/VarHandle;

    const/4 v2, 0x0

    invoke-polymorphic {v1, p0, v2, v0}, Ljava/lang/invoke/VarHandle;->compareAndSet([Ljava/lang/Object;)Z, (Ljdk/internal/vm/SharedThreadContainer;Ljava/lang/Void;Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 115
    iget-object v0, p0, Ljdk/internal/vm/SharedThreadContainer;->virtualThreads:Ljava/util/Set;

    .line 118
    :cond_1a
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 120
    .end local v0    # "vthreads":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Thread;>;"
    :cond_1d
    return-void
.end method

.method public blacklist owner()Ljava/lang/Thread;
    .registers 2

    .line 103
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist start(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 149
    iget-boolean v0, p0, Ljdk/internal/vm/SharedThreadContainer;->closed:Z

    if-nez v0, :cond_a

    .line 151
    sget-object v0, Ljdk/internal/vm/SharedThreadContainer;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p1, p0}, Ljava/lang/JavaLangAccess;->start(Ljava/lang/Thread;Ljdk/internal/vm/ThreadContainer;)V

    .line 152
    return-void

    .line 150
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public blacklist threads()Ljava/util/stream/Stream;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 131
    sget-object v0, Ljdk/internal/vm/SharedThreadContainer;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0}, Ljava/lang/JavaLangAccess;->getAllThreads()[Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/SharedThreadContainer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Ljdk/internal/vm/SharedThreadContainer$$ExternalSyntheticLambda0;-><init>(Ljdk/internal/vm/SharedThreadContainer;)V

    .line 132
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 133
    .local v0, "platformThreads":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/lang/Thread;>;"
    iget-object v1, p0, Ljdk/internal/vm/SharedThreadContainer;->virtualThreads:Ljava/util/Set;

    .line 134
    .local v1, "vthreads":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Thread;>;"
    if-nez v1, :cond_18

    .line 136
    return-object v0

    .line 139
    :cond_18
    nop

    .line 140
    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 139
    invoke-static {v0, v2}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v2

    return-object v2
.end method
