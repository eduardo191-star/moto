.class public Ljdk/internal/vm/ThreadContainers;
.super Ljava/lang/Object;
.source "ThreadContainers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/vm/ThreadContainers$RootContainer;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist CONTAINER_REGISTRY:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/ref/WeakReference<",
            "Ljdk/internal/vm/ThreadContainer;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;

.field private static final blacklist QUEUE:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist ROOT_CONTAINER:Ljdk/internal/vm/ThreadContainers$RootContainer;

.field private static final blacklist TRACK_ALL_THREADS:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetJLA()Ljava/lang/JavaLangAccess;
    .registers 1

    .line 0
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->JLA:Ljava/lang/JavaLangAccess;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 40
    nop

    .line 41
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljdk/internal/vm/ThreadContainers;->JLA:Ljava/lang/JavaLangAccess;

    .line 50
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Ljdk/internal/vm/ThreadContainers;->CONTAINER_REGISTRY:Ljava/util/Set;

    .line 51
    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    sput-object v0, Ljdk/internal/vm/ThreadContainers;->QUEUE:Ljava/lang/ref/ReferenceQueue;

    .line 54
    const-string v0, "jdk.trackAllThreads"

    invoke-static {v0}, Lsun/security/action/GetPropertyAction;->privilegedGetProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    .local v0, "s":Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_29

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a

    :cond_29
    goto :goto_35

    .line 59
    :cond_2a
    const/4 v2, 0x0

    sput-boolean v2, Ljdk/internal/vm/ThreadContainers;->TRACK_ALL_THREADS:Z

    .line 60
    new-instance v2, Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;

    invoke-direct {v2, v1}, Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;-><init>(Ljdk/internal/vm/ThreadContainers-IA;)V

    sput-object v2, Ljdk/internal/vm/ThreadContainers;->ROOT_CONTAINER:Ljdk/internal/vm/ThreadContainers$RootContainer;

    goto :goto_3f

    .line 56
    :goto_35
    const/4 v2, 0x1

    sput-boolean v2, Ljdk/internal/vm/ThreadContainers;->TRACK_ALL_THREADS:Z

    .line 57
    new-instance v2, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;

    invoke-direct {v2, v1}, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;-><init>(Ljdk/internal/vm/ThreadContainers-IA;)V

    sput-object v2, Ljdk/internal/vm/ThreadContainers;->ROOT_CONTAINER:Ljdk/internal/vm/ThreadContainers$RootContainer;

    .line 62
    .end local v0    # "s":Ljava/lang/String;
    :goto_3f
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist children(Ljdk/internal/vm/ThreadContainer;)Ljava/util/stream/Stream;
    .registers 5
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljdk/internal/vm/ThreadContainer;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljdk/internal/vm/ThreadContainer;",
            ">;"
        }
    .end annotation

    .line 137
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->CONTAINER_REGISTRY:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda1;-><init>()V

    .line 138
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda2;-><init>(Ljdk/internal/vm/ThreadContainer;)V

    .line 139
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 142
    .local v0, "s1":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljdk/internal/vm/ThreadContainer;>;"
    invoke-static {}, Ljava/util/stream/Stream;->empty()Ljava/util/stream/Stream;

    move-result-object v1

    .line 143
    .local v1, "s2":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljdk/internal/vm/ThreadContainer;>;"
    invoke-virtual {p0}, Ljdk/internal/vm/StackableScope;->owner()Ljava/lang/Thread;

    move-result-object v2

    if-eqz v2, :cond_2c

    .line 144
    invoke-static {p0}, Ljdk/internal/vm/ThreadContainers;->next(Ljdk/internal/vm/ThreadContainer;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v2

    .line 145
    .local v2, "next":Ljdk/internal/vm/ThreadContainer;
    if-eqz v2, :cond_2c

    .line 146
    invoke-static {v2}, Ljava/util/stream/Stream;->of(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 150
    .end local v2    # "next":Ljdk/internal/vm/ThreadContainer;
    :cond_2c
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->threads()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda3;-><init>()V

    .line 151
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda4;-><init>()V

    .line 152
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 154
    .local v2, "s3":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljdk/internal/vm/ThreadContainer;>;"
    invoke-static {v1, v2}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v3

    return-object v3
.end method

.method public static blacklist container(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;
    .registers 3
    .param p0, "thread"    # Ljava/lang/Thread;

    .line 164
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-ne v0, v1, :cond_f

    :cond_e
    goto :goto_17

    .line 168
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Thread not started"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :goto_17
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->threadContainer(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    .line 166
    .local v0, "container":Ljdk/internal/vm/ThreadContainer;
    if-eqz v0, :cond_21

    move-object v1, v0

    goto :goto_25

    :cond_21
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->root()Ljdk/internal/vm/ThreadContainer;

    move-result-object v1

    :goto_25
    return-object v1
.end method

.method public static blacklist deregisterContainer(Ljava/lang/Object;)V
    .registers 2
    .param p0, "key"    # Ljava/lang/Object;

    .line 99
    nop

    .line 100
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->CONTAINER_REGISTRY:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 101
    return-void
.end method

.method private static blacklist expungeStaleEntries()V
    .registers 2

    .line 71
    nop

    :goto_1
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->QUEUE:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    move-object v1, v0

    .local v1, "key":Ljava/lang/Object;
    if-eqz v0, :cond_10

    .line 72
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->CONTAINER_REGISTRY:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 74
    :cond_10
    return-void
.end method

.method static synthetic blacklist lambda$children$0(Ljdk/internal/vm/ThreadContainer;Ljdk/internal/vm/ThreadContainer;)Z
    .registers 3
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;
    .param p1, "c"    # Ljdk/internal/vm/ThreadContainer;

    .line 139
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljdk/internal/vm/ThreadContainer;->parent()Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    if-ne v0, p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method static synthetic blacklist lambda$children$1(Ljava/lang/Thread;)Ljava/util/Optional;
    .registers 2
    .param p0, "t"    # Ljava/lang/Thread;

    .line 151
    invoke-static {p0}, Ljdk/internal/vm/ThreadContainers;->top(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist next(Ljdk/internal/vm/ThreadContainer;)Ljdk/internal/vm/ThreadContainer;
    .registers 4
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;

    .line 191
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {p0}, Ljdk/internal/vm/StackableScope;->owner()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/JavaLangAccess;->headStackableScope(Ljava/lang/Thread;)Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 192
    .local v0, "current":Ljdk/internal/vm/StackableScope;
    if-eqz v0, :cond_20

    .line 193
    const/4 v1, 0x0

    .line 194
    .local v1, "next":Ljdk/internal/vm/ThreadContainer;
    :goto_d
    if-eqz v0, :cond_20

    .line 195
    if-ne v0, p0, :cond_12

    .line 196
    return-object v1

    .line 197
    :cond_12
    instance-of v2, v0, Ljdk/internal/vm/ThreadContainer;

    nop

    if-eqz v2, :cond_1b

    move-object v2, v0

    check-cast v2, Ljdk/internal/vm/ThreadContainer;

    .line 198
    .local v2, "tc":Ljdk/internal/vm/ThreadContainer;
    move-object v1, v2

    .line 200
    .end local v2    # "tc":Ljdk/internal/vm/ThreadContainer;
    :cond_1b
    invoke-virtual {v0}, Ljdk/internal/vm/StackableScope;->previous()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    goto :goto_d

    .line 203
    .end local v1    # "next":Ljdk/internal/vm/ThreadContainer;
    :cond_20
    const/4 v1, 0x0

    return-object v1
.end method

.method static blacklist parent(Ljdk/internal/vm/ThreadContainer;)Ljdk/internal/vm/ThreadContainer;
    .registers 4
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;

    .line 120
    invoke-virtual {p0}, Ljdk/internal/vm/StackableScope;->owner()Ljava/lang/Thread;

    move-result-object v0

    .line 121
    .local v0, "owner":Ljava/lang/Thread;
    if-eqz v0, :cond_19

    .line 122
    const-class v1, Ljdk/internal/vm/ThreadContainer;

    invoke-virtual {p0, v1}, Ljdk/internal/vm/StackableScope;->enclosingScope(Ljava/lang/Class;)Ljdk/internal/vm/StackableScope;

    move-result-object v1

    check-cast v1, Ljdk/internal/vm/ThreadContainer;

    .line 123
    .local v1, "parent":Ljdk/internal/vm/ThreadContainer;
    if-eqz v1, :cond_11

    .line 124
    return-object v1

    .line 125
    :cond_11
    invoke-static {v0}, Ljdk/internal/vm/ThreadContainers;->container(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v2

    move-object v1, v2

    if-eqz v2, :cond_19

    .line 126
    return-object v1

    .line 128
    .end local v1    # "parent":Ljdk/internal/vm/ThreadContainer;
    :cond_19
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->root()Ljdk/internal/vm/ThreadContainer;

    move-result-object v1

    .line 129
    .local v1, "root":Ljdk/internal/vm/ThreadContainer;
    if-eq p0, v1, :cond_21

    move-object v2, v1

    goto :goto_22

    :cond_21
    const/4 v2, 0x0

    :goto_22
    return-object v2
.end method

.method public static blacklist registerContainer(Ljdk/internal/vm/ThreadContainer;)Ljava/lang/Object;
    .registers 3
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;

    .line 88
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->expungeStaleEntries()V

    .line 89
    new-instance v0, Ljava/lang/ref/WeakReference;

    sget-object v1, Ljdk/internal/vm/ThreadContainers;->QUEUE:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 90
    .local v0, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Ljdk/internal/vm/ThreadContainer;>;"
    sget-object v1, Ljdk/internal/vm/ThreadContainers;->CONTAINER_REGISTRY:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 91
    return-object v0
.end method

.method public static blacklist root()Ljdk/internal/vm/ThreadContainer;
    .registers 1

    .line 107
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->ROOT_CONTAINER:Ljdk/internal/vm/ThreadContainers$RootContainer;

    return-object v0
.end method

.method private static blacklist top(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;
    .registers 4
    .param p0, "thread"    # Ljava/lang/Thread;

    .line 176
    sget-object v0, Ljdk/internal/vm/ThreadContainers;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->headStackableScope(Ljava/lang/Thread;)Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 177
    .local v0, "current":Ljdk/internal/vm/StackableScope;
    const/4 v1, 0x0

    .line 178
    .local v1, "top":Ljdk/internal/vm/ThreadContainer;
    :goto_7
    if-eqz v0, :cond_17

    .line 179
    instance-of v2, v0, Ljdk/internal/vm/ThreadContainer;

    nop

    if-eqz v2, :cond_12

    move-object v2, v0

    check-cast v2, Ljdk/internal/vm/ThreadContainer;

    .line 180
    .local v2, "tc":Ljdk/internal/vm/ThreadContainer;
    move-object v1, v2

    .line 182
    .end local v2    # "tc":Ljdk/internal/vm/ThreadContainer;
    :cond_12
    invoke-virtual {v0}, Ljdk/internal/vm/StackableScope;->previous()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    goto :goto_7

    .line 184
    :cond_17
    return-object v1
.end method

.method public static blacklist trackAllThreads()Z
    .registers 1

    .line 80
    sget-boolean v0, Ljdk/internal/vm/ThreadContainers;->TRACK_ALL_THREADS:Z

    return v0
.end method
