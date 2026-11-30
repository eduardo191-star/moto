.class final Ljava/lang/ThreadBuilders$BoundVirtualThread;
.super Ljava/lang/BaseVirtualThread;
.source "ThreadBuilders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/ThreadBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BoundVirtualThread"
.end annotation


# static fields
.field private static final blacklist U:Ljdk/internal/misc/Unsafe;


# instance fields
.field private blacklist runInvoked:Z

.field private final blacklist task:Ljava/lang/Runnable;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 422
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->U:Ljdk/internal/misc/Unsafe;

    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/String;ILjava/lang/Runnable;)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "characteristics"    # I
    .param p3, "task"    # Ljava/lang/Runnable;

    .line 427
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Ljava/lang/BaseVirtualThread;-><init>(Ljava/lang/String;IZ)V

    .line 428
    iput-object p3, p0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->task:Ljava/lang/Runnable;

    .line 429
    return-void
.end method


# virtual methods
.method blacklist park()V
    .registers 5

    .line 445
    sget-object v0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->U:Ljdk/internal/misc/Unsafe;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->park(ZJ)V

    .line 446
    return-void
.end method

.method blacklist parkNanos(J)V
    .registers 5
    .param p1, "nanos"    # J

    .line 450
    sget-object v0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->U:Ljdk/internal/misc/Unsafe;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, p2}, Ljdk/internal/misc/Unsafe;->park(ZJ)V

    .line 451
    return-void
.end method

.method public whitelist test-api run()V
    .registers 3

    .line 434
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_13

    iget-boolean v0, p0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->runInvoked:Z

    if-nez v0, :cond_13

    .line 435
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->runInvoked:Z

    .line 438
    const/4 v0, 0x0

    .line 439
    .local v0, "bindings":Ljava/lang/Object;
    iget-object v1, p0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->task:Ljava/lang/Runnable;

    invoke-virtual {p0, v0, v1}, Ljava/lang/Thread;->runWith(Ljava/lang/Object;Ljava/lang/Runnable;)V

    .line 441
    .end local v0    # "bindings":Ljava/lang/Object;
    :cond_13
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 460
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VirtualThread[#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 461
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 462
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    .line 463
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_20

    .line 464
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 467
    :cond_20
    const-string v2, "]/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    invoke-virtual {p0}, Ljava/lang/Thread;->threadState()Ljava/lang/Thread$State;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v2

    .line 469
    .local v2, "stateAsString":Ljava/lang/String;
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 470
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method blacklist unpark()V
    .registers 2

    .line 455
    sget-object v0, Ljava/lang/ThreadBuilders$BoundVirtualThread;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v0, p0}, Ljdk/internal/misc/Unsafe;->unpark(Ljava/lang/Object;)V

    .line 456
    return-void
.end method
