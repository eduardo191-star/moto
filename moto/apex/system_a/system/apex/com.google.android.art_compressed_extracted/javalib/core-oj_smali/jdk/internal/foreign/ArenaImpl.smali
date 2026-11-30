.class public final Ljdk/internal/foreign/ArenaImpl;
.super Ljava/lang/Object;
.source "ArenaImpl.java"

# interfaces
.implements Ljava/lang/foreign/Arena;


# instance fields
.field private final blacklist session:Ljdk/internal/foreign/MemorySessionImpl;

.field private final blacklist shouldReserveMemory:Z


# direct methods
.method constructor blacklist <init>(Ljdk/internal/foreign/MemorySessionImpl;)V
    .registers 3
    .param p1, "session"    # Ljdk/internal/foreign/MemorySessionImpl;

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Ljdk/internal/foreign/ArenaImpl;->session:Ljdk/internal/foreign/MemorySessionImpl;

    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljdk/internal/foreign/ArenaImpl;->shouldReserveMemory:Z

    .line 40
    return-void
.end method


# virtual methods
.method public bridge synthetic blacklist allocate(JJ)Ljava/lang/foreign/MemorySegment;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 31
    invoke-virtual {p0, p1, p2, p3, p4}, Ljdk/internal/foreign/ArenaImpl;->allocate(JJ)Ljdk/internal/foreign/NativeMemorySegmentImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist allocate(JJ)Ljdk/internal/foreign/NativeMemorySegmentImpl;
    .registers 12
    .param p1, "byteSize"    # J
    .param p3, "byteAlignment"    # J

    .line 58
    iget-object v4, p0, Ljdk/internal/foreign/ArenaImpl;->session:Ljdk/internal/foreign/MemorySessionImpl;

    iget-boolean v5, p0, Ljdk/internal/foreign/ArenaImpl;->shouldReserveMemory:Z

    const/4 v6, 0x1

    move-wide v0, p1

    move-wide v2, p3

    .end local p1    # "byteSize":J
    .end local p3    # "byteAlignment":J
    .local v0, "byteSize":J
    .local v2, "byteAlignment":J
    invoke-static/range {v0 .. v6}, Ljdk/internal/foreign/SegmentFactories;->allocateNativeSegment(JJLjdk/internal/foreign/MemorySessionImpl;ZZ)Ljdk/internal/foreign/NativeMemorySegmentImpl;

    move-result-object p1

    return-object p1
.end method

.method public blacklist allocateNoInit(JJ)Ljdk/internal/foreign/NativeMemorySegmentImpl;
    .registers 12
    .param p1, "byteSize"    # J
    .param p3, "byteAlignment"    # J

    .line 53
    iget-object v4, p0, Ljdk/internal/foreign/ArenaImpl;->session:Ljdk/internal/foreign/MemorySessionImpl;

    iget-boolean v5, p0, Ljdk/internal/foreign/ArenaImpl;->shouldReserveMemory:Z

    const/4 v6, 0x0

    move-wide v0, p1

    move-wide v2, p3

    .end local p1    # "byteSize":J
    .end local p3    # "byteAlignment":J
    .local v0, "byteSize":J
    .local v2, "byteAlignment":J
    invoke-static/range {v0 .. v6}, Ljdk/internal/foreign/SegmentFactories;->allocateNativeSegment(JJLjdk/internal/foreign/MemorySessionImpl;ZZ)Ljdk/internal/foreign/NativeMemorySegmentImpl;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api close()V
    .registers 2

    .line 49
    iget-object v0, p0, Ljdk/internal/foreign/ArenaImpl;->session:Ljdk/internal/foreign/MemorySessionImpl;

    invoke-virtual {v0}, Ljdk/internal/foreign/MemorySessionImpl;->close()V

    .line 50
    return-void
.end method

.method public blacklist scope()Ljava/lang/foreign/MemorySegment$Scope;
    .registers 2

    .line 44
    iget-object v0, p0, Ljdk/internal/foreign/ArenaImpl;->session:Ljdk/internal/foreign/MemorySessionImpl;

    return-object v0
.end method
