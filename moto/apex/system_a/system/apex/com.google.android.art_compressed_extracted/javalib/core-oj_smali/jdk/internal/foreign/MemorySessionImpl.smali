.class public abstract Ljdk/internal/foreign/MemorySessionImpl;
.super Ljava/lang/Object;
.source "MemorySessionImpl.java"

# interfaces
.implements Ljava/lang/foreign/MemorySegment$Scope;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/foreign/MemorySessionImpl$ResourceList;
    }
.end annotation

.annotation system Ldalvik/annotation/PermittedSubclasses;
    value = {
        Ljdk/internal/foreign/GlobalSession;
    }
.end annotation


# static fields
.field static final blacklist ALREADY_CLOSED:Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;

.field static final blacklist CLOSED:I = -0x1

.field public static final blacklist GLOBAL_SESSION:Ljdk/internal/foreign/MemorySessionImpl;

.field static final blacklist NONCLOSEABLE:I = 0x1

.field static final blacklist OPEN:I

.field static final blacklist WRONG_THREAD:Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;


# instance fields
.field blacklist acquireCount:I

.field final blacklist owner:Ljava/lang/Thread;

.field final blacklist resourceList:Ljdk/internal/foreign/MemorySessionImpl$ResourceList;

.field blacklist state:I
    .annotation runtime Ljdk/internal/vm/annotation/Stable;
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 77
    new-instance v0, Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;

    new-instance v1, Ljdk/internal/foreign/MemorySessionImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Ljdk/internal/foreign/MemorySessionImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;-><init>(Ljava/util/function/Supplier;)V

    sput-object v0, Ljdk/internal/foreign/MemorySessionImpl;->ALREADY_CLOSED:Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;

    .line 78
    new-instance v0, Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;

    new-instance v1, Ljdk/internal/foreign/MemorySessionImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Ljdk/internal/foreign/MemorySessionImpl$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {v0, v1}, Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;-><init>(Ljava/util/function/Supplier;)V

    sput-object v0, Ljdk/internal/foreign/MemorySessionImpl;->WRONG_THREAD:Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;

    .line 80
    new-instance v0, Ljdk/internal/foreign/GlobalSession;

    invoke-direct {v0}, Ljdk/internal/foreign/GlobalSession;-><init>()V

    sput-object v0, Ljdk/internal/foreign/MemorySessionImpl;->GLOBAL_SESSION:Ljdk/internal/foreign/MemorySessionImpl;

    return-void
.end method

.method protected constructor blacklist <init>(Ljava/lang/Thread;Ljdk/internal/foreign/MemorySessionImpl$ResourceList;)V
    .registers 3
    .param p1, "owner"    # Ljava/lang/Thread;
    .param p2, "resourceList"    # Ljdk/internal/foreign/MemorySessionImpl$ResourceList;

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput-object p1, p0, Ljdk/internal/foreign/MemorySessionImpl;->owner:Ljava/lang/Thread;

    .line 145
    iput-object p2, p0, Ljdk/internal/foreign/MemorySessionImpl;->resourceList:Ljdk/internal/foreign/MemorySessionImpl$ResourceList;

    .line 146
    return-void
.end method

.method static blacklist alreadyClosed()Ljava/lang/IllegalStateException;
    .registers 2

    .line 347
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist nonCloseable()Ljava/lang/UnsupportedOperationException;
    .registers 2

    .line 355
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempted to close a non-closeable session"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static blacklist toMemorySession(Ljava/lang/foreign/Arena;)Ljdk/internal/foreign/MemorySessionImpl;
    .registers 2
    .param p0, "arena"    # Ljava/lang/foreign/Arena;

    .line 96
    invoke-interface {p0}, Ljava/lang/foreign/Arena;->scope()Ljava/lang/foreign/MemorySegment$Scope;

    move-result-object v0

    check-cast v0, Ljdk/internal/foreign/MemorySessionImpl;

    return-object v0
.end method

.method static blacklist wrongThread()Ljava/lang/WrongThreadException;
    .registers 2

    .line 351
    new-instance v0, Ljava/lang/WrongThreadException;

    const-string v1, "Attempted access outside owning thread"

    invoke-direct {v0, v1}, Ljava/lang/WrongThreadException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public abstract blacklist acquire0()V
.end method

.method public blacklist addCloseAction(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .line 109
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    invoke-static {p1}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;->ofRunnable(Ljava/lang/Runnable;)Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljdk/internal/foreign/MemorySessionImpl;->addInternal(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V

    .line 111
    return-void
.end method

.method blacklist addInternal(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V
    .registers 3
    .param p1, "resource"    # Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;

    .line 133
    invoke-virtual {p0}, Ljdk/internal/foreign/MemorySessionImpl;->checkValidState()V

    .line 140
    iget-object v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->resourceList:Ljdk/internal/foreign/MemorySessionImpl$ResourceList;

    invoke-virtual {v0, p1}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList;->add(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V

    .line 141
    return-void
.end method

.method public blacklist addOrCleanupIfFail(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V
    .registers 3
    .param p1, "resource"    # Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;

    .line 125
    :try_start_0
    invoke-virtual {p0, p1}, Ljdk/internal/foreign/MemorySessionImpl;->addInternal(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_5

    .line 129
    nop

    .line 130
    return-void

    .line 126
    :catchall_5
    move-exception v0

    .line 127
    .local v0, "ex":Ljava/lang/Throwable;
    invoke-virtual {p1}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;->cleanup()V

    .line 128
    throw v0
.end method

.method public blacklist asArena()Ljdk/internal/foreign/ArenaImpl;
    .registers 2

    .line 91
    new-instance v0, Ljdk/internal/foreign/ArenaImpl;

    invoke-direct {v0, p0}, Ljdk/internal/foreign/ArenaImpl;-><init>(Ljdk/internal/foreign/MemorySessionImpl;)V

    return-object v0
.end method

.method public blacklist checkValidState()V
    .registers 3

    .line 228
    :try_start_0
    invoke-virtual {p0}, Ljdk/internal/foreign/MemorySessionImpl;->checkValidStateRaw()V
    :try_end_3
    .catch Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError; {:try_start_0 .. :try_end_3} :catch_5

    .line 231
    nop

    .line 232
    return-void

    .line 229
    :catch_5
    move-exception v0

    .line 230
    .local v0, "error":Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;
    invoke-virtual {v0}, Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;->newRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist checkValidStateRaw()V
    .registers 3

    .line 213
    iget-object v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->owner:Ljava/lang/Thread;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->owner:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_d

    :cond_c
    goto :goto_10

    .line 214
    :cond_d
    sget-object v0, Ljdk/internal/foreign/MemorySessionImpl;->WRONG_THREAD:Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;

    throw v0

    .line 216
    :goto_10
    iget v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->state:I

    if-ltz v0, :cond_15

    .line 219
    return-void

    .line 217
    :cond_15
    sget-object v0, Ljdk/internal/foreign/MemorySessionImpl;->ALREADY_CLOSED:Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;

    throw v0
.end method

.method protected whitelist test-api clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/lang/CloneNotSupportedException;

    invoke-direct {v0}, Ljava/lang/CloneNotSupportedException;-><init>()V

    throw v0
.end method

.method public blacklist close()V
    .registers 2

    .line 257
    invoke-virtual {p0}, Ljdk/internal/foreign/MemorySessionImpl;->justClose()V

    .line 258
    iget-object v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->resourceList:Ljdk/internal/foreign/MemorySessionImpl$ResourceList;

    invoke-virtual {v0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList;->cleanup()V

    .line 259
    return-void
.end method

.method public blacklist isAlive()Z
    .registers 2

    .line 200
    iget v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->state:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public final blacklist isCloseable()Z
    .registers 2

    .line 248
    iget v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->state:I

    if-gtz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method abstract blacklist justClose()V
.end method

.method public abstract blacklist release0()V
.end method
