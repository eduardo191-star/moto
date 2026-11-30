.class Ljdk/internal/foreign/GlobalSession;
.super Ljdk/internal/foreign/MemorySessionImpl;
.source "GlobalSession.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 38
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Ljdk/internal/foreign/MemorySessionImpl;-><init>(Ljava/lang/Thread;Ljdk/internal/foreign/MemorySessionImpl$ResourceList;)V

    .line 39
    const/4 v0, 0x1

    iput v0, p0, Ljdk/internal/foreign/MemorySessionImpl;->state:I

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist acquire0()V
    .registers 1

    .line 52
    return-void
.end method

.method blacklist addInternal(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V
    .registers 2
    .param p1, "resource"    # Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;

    .line 57
    return-void
.end method

.method public blacklist justClose()V
    .registers 2

    .line 61
    invoke-static {}, Ljdk/internal/foreign/MemorySessionImpl;->nonCloseable()Ljava/lang/UnsupportedOperationException;

    move-result-object v0

    throw v0
.end method

.method public blacklist release0()V
    .registers 1

    .line 46
    return-void
.end method
