.class Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$2;
.super Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
.source "MemorySessionImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;->ofRunnable(Ljava/lang/Runnable;)Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$cleanupAction:Ljava/lang/Runnable;


# direct methods
.method constructor blacklist <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 322
    iput-object p1, p0, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$2;->val$cleanupAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist cleanup()V
    .registers 2

    .line 325
    iget-object v0, p0, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$2;->val$cleanupAction:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 326
    return-void
.end method
