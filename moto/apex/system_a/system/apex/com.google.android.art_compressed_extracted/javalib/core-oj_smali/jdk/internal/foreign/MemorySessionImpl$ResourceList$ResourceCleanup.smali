.class public abstract Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
.super Ljava/lang/Object;
.source "MemorySessionImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/foreign/MemorySessionImpl$ResourceList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ResourceCleanup"
.end annotation


# static fields
.field static final blacklist CLOSED_LIST:Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;


# instance fields
.field blacklist next:Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 314
    new-instance v0, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$1;

    invoke-direct {v0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$1;-><init>()V

    sput-object v0, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;->CLOSED_LIST:Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist ofRunnable(Ljava/lang/Runnable;)Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;
    .registers 2
    .param p0, "cleanupAction"    # Ljava/lang/Runnable;

    .line 322
    new-instance v0, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$2;

    invoke-direct {v0, p0}, Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup$2;-><init>(Ljava/lang/Runnable;)V

    return-object v0
.end method


# virtual methods
.method public abstract blacklist cleanup()V
.end method
