.class public final Ldalvik/system/VirtualThreadContext;
.super Ljava/lang/Object;
.source "VirtualThreadContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final blacklist UNSAFE:Ljdk/internal/misc/Unsafe;


# instance fields
.field public final blacklist carrierName:Ljava/lang/String;

.field public final blacklist id:J

.field public volatile blacklist parkedStates:Ldalvik/system/VirtualThreadParkedStates;

.field public volatile blacklist pinnedCarrierThread:Ljava/lang/Thread;

.field public final blacklist target:Ljava/lang/Runnable;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 32
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ldalvik/system/VirtualThreadContext;->UNSAFE:Ljdk/internal/misc/Unsafe;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/Runnable;J)V
    .registers 6
    .param p1, "target"    # Ljava/lang/Runnable;
    .param p2, "id"    # J

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    iput-wide p2, p0, Ldalvik/system/VirtualThreadContext;->id:J

    .line 68
    iput-object p1, p0, Ldalvik/system/VirtualThreadContext;->target:Ljava/lang/Runnable;

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VirtualThread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldalvik/system/VirtualThreadContext;->carrierName:Ljava/lang/String;

    .line 70
    return-void
.end method


# virtual methods
.method public blacklist isParked()Z
    .registers 2

    .line 78
    iget-object v0, p0, Ldalvik/system/VirtualThreadContext;->parkedStates:Ldalvik/system/VirtualThreadParkedStates;

    if-nez v0, :cond_8

    iget-object v0, p0, Ldalvik/system/VirtualThreadContext;->pinnedCarrierThread:Ljava/lang/Thread;

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public blacklist isPinned()Z
    .registers 2

    .line 82
    iget-object v0, p0, Ldalvik/system/VirtualThreadContext;->pinnedCarrierThread:Ljava/lang/Thread;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public blacklist isUnmounted()Z
    .registers 2

    .line 90
    iget-object v0, p0, Ldalvik/system/VirtualThreadContext;->parkedStates:Ldalvik/system/VirtualThreadParkedStates;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public blacklist parkOnCarrierThreadIfPinned()V
    .registers 5

    .line 94
    invoke-virtual {p0}, Ldalvik/system/VirtualThreadContext;->isPinned()Z

    move-result v0

    if-nez v0, :cond_7

    .line 95
    return-void

    .line 98
    :cond_7
    sget-object v0, Ldalvik/system/VirtualThreadContext;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->park(ZJ)V

    .line 99
    return-void
.end method

.method public whitelist test-api run()V
    .registers 2

    .line 74
    iget-object v0, p0, Ldalvik/system/VirtualThreadContext;->target:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 75
    return-void
.end method

.method public blacklist unparkOnCarrierThread()Ljava/lang/Thread;
    .registers 3

    .line 102
    iget-object v0, p0, Ldalvik/system/VirtualThreadContext;->pinnedCarrierThread:Ljava/lang/Thread;

    .line 103
    .local v0, "t":Ljava/lang/Thread;
    const/4 v1, 0x0

    iput-object v1, p0, Ldalvik/system/VirtualThreadContext;->pinnedCarrierThread:Ljava/lang/Thread;

    .line 104
    sget-object v1, Ldalvik/system/VirtualThreadContext;->UNSAFE:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v1, v0}, Ljdk/internal/misc/Unsafe;->unpark(Ljava/lang/Object;)V

    .line 105
    return-object v0
.end method
