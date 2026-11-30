.class public final Ljdk/internal/foreign/NativeMemorySegmentImpl;
.super Ljdk/internal/foreign/AbstractMemorySegmentImpl;
.source "NativeMemorySegmentImpl.java"


# instance fields
.field final blacklist min:J


# direct methods
.method constructor blacklist <init>(JJZLjdk/internal/foreign/MemorySessionImpl;)V
    .registers 9
    .param p1, "min"    # J
    .param p3, "length"    # J
    .param p5, "readOnly"    # Z
    .param p6, "scope"    # Ljdk/internal/foreign/MemorySessionImpl;

    .line 43
    invoke-direct {p0, p3, p4, p5, p6}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;-><init>(JZLjdk/internal/foreign/MemorySessionImpl;)V

    .line 44
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    invoke-virtual {v0}, Ljdk/internal/misc/Unsafe;->addressSize()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_15

    .line 46
    const-wide v0, 0xffffffffL

    and-long/2addr v0, p1

    goto :goto_16

    .line 48
    :cond_15
    move-wide v0, p1

    :goto_16
    iput-wide v0, p0, Ljdk/internal/foreign/NativeMemorySegmentImpl;->min:J

    .line 49
    return-void
.end method


# virtual methods
.method public blacklist address()J
    .registers 3

    .line 53
    iget-wide v0, p0, Ljdk/internal/foreign/NativeMemorySegmentImpl;->min:J

    return-wide v0
.end method

.method public blacklist heapBase()Ljava/util/Optional;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 58
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method public blacklist unsafeGetBase()Ljava/lang/Object;
    .registers 2

    .line 93
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist unsafeGetOffset()J
    .registers 3

    .line 88
    iget-wide v0, p0, Ljdk/internal/foreign/NativeMemorySegmentImpl;->min:J

    return-wide v0
.end method
