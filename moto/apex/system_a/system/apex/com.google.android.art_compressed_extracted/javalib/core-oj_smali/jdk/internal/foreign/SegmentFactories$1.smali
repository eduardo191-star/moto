.class Ljdk/internal/foreign/SegmentFactories$1;
.super Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
.source "SegmentFactories.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljdk/internal/foreign/SegmentFactories;->allocateNativeInternal(JJLjdk/internal/foreign/MemorySessionImpl;ZZ)J
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$allocationBase:J


# direct methods
.method constructor blacklist <init>(J)V
    .registers 3

    .line 230
    iput-wide p1, p0, Ljdk/internal/foreign/SegmentFactories$1;->val$allocationBase:J

    invoke-direct {p0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist cleanup()V
    .registers 4

    .line 233
    invoke-static {}, Ljdk/internal/foreign/SegmentFactories;->-$$Nest$sfgetUNSAFE()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    iget-wide v1, p0, Ljdk/internal/foreign/SegmentFactories$1;->val$allocationBase:J

    invoke-virtual {v0, v1, v2}, Ljdk/internal/misc/Unsafe;->freeMemory(J)V

    .line 241
    return-void
.end method
