.class public abstract Ljdk/internal/foreign/AbstractMemorySegmentImpl;
.super Ljava/lang/Object;
.source "AbstractMemorySegmentImpl.java"

# interfaces
.implements Ljava/lang/foreign/MemorySegment;


# annotations
.annotation system Ldalvik/annotation/PermittedSubclasses;
    value = {
        Ljdk/internal/foreign/NativeMemorySegmentImpl;
    }
.end annotation


# static fields
.field static final blacklist NIO_ACCESS:Ljdk/internal/access/JavaNioAccess;


# instance fields
.field final blacklist length:J

.field final blacklist readOnly:Z

.field final blacklist scope:Ljdk/internal/foreign/MemorySessionImpl;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 49
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaNioAccess()Ljdk/internal/access/JavaNioAccess;

    move-result-object v0

    sput-object v0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->NIO_ACCESS:Ljdk/internal/access/JavaNioAccess;

    return-void
.end method

.method constructor blacklist <init>(JZLjdk/internal/foreign/MemorySessionImpl;)V
    .registers 5
    .param p1, "length"    # J
    .param p3, "readOnly"    # Z
    .param p4, "scope"    # Ljdk/internal/foreign/MemorySessionImpl;

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-wide p1, p0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->length:J

    .line 59
    iput-boolean p3, p0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->readOnly:Z

    .line 60
    iput-object p4, p0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->scope:Ljdk/internal/foreign/MemorySessionImpl;

    .line 61
    return-void
.end method


# virtual methods
.method public final blacklist byteSize()J
    .registers 3

    .line 211
    iget-wide v0, p0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->length:J

    return-wide v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 526
    instance-of v0, p1, Ljdk/internal/foreign/AbstractMemorySegmentImpl;

    if-eqz v0, :cond_1f

    .line 525
    move-object v0, p1

    check-cast v0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;

    .line 526
    .local v0, "that":Ljdk/internal/foreign/AbstractMemorySegmentImpl;
    invoke-virtual {p0}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->unsafeGetBase()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->unsafeGetBase()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_1f

    .line 527
    invoke-virtual {p0}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->unsafeGetOffset()J

    move-result-wide v1

    invoke-virtual {v0}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->unsafeGetOffset()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_1f

    const/4 v1, 0x1

    goto :goto_20

    .end local v0    # "that":Ljdk/internal/foreign/AbstractMemorySegmentImpl;
    :cond_1f
    const/4 v1, 0x0

    .line 525
    :goto_20
    return v1
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 532
    nop

    .line 533
    invoke-virtual {p0}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->unsafeGetOffset()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 534
    invoke-virtual {p0}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->unsafeGetBase()Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 532
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist scope()Ljava/lang/foreign/MemorySegment$Scope;
    .registers 2

    .line 45
    invoke-virtual {p0}, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->scope()Ljdk/internal/foreign/MemorySessionImpl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist scope()Ljdk/internal/foreign/MemorySessionImpl;
    .registers 2

    .line 407
    iget-object v0, p0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->scope:Ljdk/internal/foreign/MemorySessionImpl;

    return-object v0
.end method

.method public abstract blacklist unsafeGetBase()Ljava/lang/Object;
.end method

.method public abstract blacklist unsafeGetOffset()J
.end method
