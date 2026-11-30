.class Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$1;
.super Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
.source "MemorySessionImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 314
    invoke-direct {p0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist cleanup()V
    .registers 3

    .line 317
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This resource list has already been closed!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
