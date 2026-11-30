.class public abstract Ljdk/internal/foreign/MemorySessionImpl$ResourceList;
.super Ljava/lang/Object;
.source "MemorySessionImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/foreign/MemorySessionImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ResourceList"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
    }
.end annotation


# instance fields
.field blacklist fst:Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist cleanup(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V
    .registers 2
    .param p0, "first"    # Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;

    .line 281
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList;->cleanup(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;Ljava/lang/RuntimeException;)V

    .line 282
    return-void
.end method

.method static blacklist cleanup(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;Ljava/lang/RuntimeException;)V
    .registers 3
    .param p0, "first"    # Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
    .param p1, "pendingException"    # Ljava/lang/RuntimeException;

    .line 285
    move-object v0, p0

    .line 286
    .local v0, "current":Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
    :goto_1
    if-eqz v0, :cond_a

    .line 287
    invoke-static {v0, p1}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList;->cleanupSingle(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;Ljava/lang/RuntimeException;)Ljava/lang/RuntimeException;

    move-result-object p1

    .line 288
    iget-object v0, v0, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;->next:Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;

    goto :goto_1

    .line 290
    :cond_a
    if-nez p1, :cond_d

    .line 293
    return-void

    .line 291
    :cond_d
    throw p1
.end method

.method static blacklist cleanupSingle(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;Ljava/lang/RuntimeException;)Ljava/lang/RuntimeException;
    .registers 3
    .param p0, "resource"    # Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
    .param p1, "pendingException"    # Ljava/lang/RuntimeException;

    .line 297
    :try_start_0
    invoke-virtual {p0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;->cleanup()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    .line 305
    goto :goto_e

    .line 298
    :catch_4
    move-exception v0

    .line 299
    .local v0, "ex":Ljava/lang/RuntimeException;
    if-nez p1, :cond_9

    .line 300
    move-object p1, v0

    goto :goto_e

    .line 301
    :cond_9
    if-eq v0, p1, :cond_e

    .line 303
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 306
    .end local v0    # "ex":Ljava/lang/RuntimeException;
    :cond_e
    :goto_e
    return-object p1
.end method


# virtual methods
.method abstract blacklist add(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V
.end method

.method abstract blacklist cleanup()V
.end method

.method public final whitelist test-api run()V
    .registers 1

    .line 277
    invoke-virtual {p0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList;->cleanup()V

    .line 278
    return-void
.end method
