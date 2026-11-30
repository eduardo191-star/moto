.class public interface abstract Ljava/lang/foreign/MemorySegment;
.super Ljava/lang/Object;
.source "MemorySegment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/foreign/MemorySegment$Scope;
    }
.end annotation

.annotation system Ldalvik/annotation/PermittedSubclasses;
    value = {
        Ljdk/internal/foreign/AbstractMemorySegmentImpl;
    }
.end annotation


# static fields
.field public static final blacklist NULL:Ljava/lang/foreign/MemorySegment;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 1522
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/foreign/MemorySegment;->ofAddress(J)Ljava/lang/foreign/MemorySegment;

    move-result-object v0

    sput-object v0, Ljava/lang/foreign/MemorySegment;->NULL:Ljava/lang/foreign/MemorySegment;

    return-void
.end method

.method public static blacklist ofAddress(J)Ljava/lang/foreign/MemorySegment;
    .registers 4
    .param p0, "address"    # J

    .line 1539
    const-wide/16 v0, 0x0

    invoke-static {p0, p1, v0, v1}, Ljdk/internal/foreign/SegmentFactories;->makeNativeSegmentUnchecked(JJ)Ljdk/internal/foreign/NativeMemorySegmentImpl;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract blacklist address()J
.end method

.method public abstract blacklist byteSize()J
.end method

.method public abstract whitelist test-api equals(Ljava/lang/Object;)Z
.end method

.method public abstract whitelist test-api hashCode()I
.end method

.method public abstract blacklist heapBase()Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public abstract blacklist scope()Ljava/lang/foreign/MemorySegment$Scope;
.end method
