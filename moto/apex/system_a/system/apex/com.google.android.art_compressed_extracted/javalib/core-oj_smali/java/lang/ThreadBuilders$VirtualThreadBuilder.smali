.class final Ljava/lang/ThreadBuilders$VirtualThreadBuilder;
.super Ljava/lang/ThreadBuilders$BaseThreadBuilder;
.source "ThreadBuilders.java"

# interfaces
.implements Ljava/lang/Thread$Builder$OfVirtual;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/ThreadBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "VirtualThreadBuilder"
.end annotation


# instance fields
.field private blacklist scheduler:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 214
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;-><init>(Ljava/lang/ThreadBuilders-IA;)V

    .line 215
    return-void
.end method

.method constructor blacklist <init>(Ljava/util/concurrent/Executor;)V
    .registers 3
    .param p1, "scheduler"    # Ljava/util/concurrent/Executor;

    .line 218
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;-><init>(Ljava/lang/ThreadBuilders-IA;)V

    .line 219
    invoke-static {}, Ljdk/internal/vm/ContinuationSupport;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 221
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/util/concurrent/Executor;

    iput-object v0, p0, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->scheduler:Ljava/util/concurrent/Executor;

    .line 222
    return-void

    .line 220
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method


# virtual methods
.method public blacklist factory()Ljava/util/concurrent/ThreadFactory;
    .registers 8

    .line 267
    new-instance v0, Ljava/lang/ThreadBuilders$VirtualThreadFactory;

    iget-object v1, p0, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->scheduler:Ljava/util/concurrent/Executor;

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter()J

    move-result-wide v3

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics()I

    move-result v5

    .line 268
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v6

    invoke-direct/range {v0 .. v6}, Ljava/lang/ThreadBuilders$VirtualThreadFactory;-><init>(Ljava/util/concurrent/Executor;Ljava/lang/String;JILjava/lang/Thread$UncaughtExceptionHandler;)V

    .line 267
    return-object v0
.end method

.method public blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfVirtual;
    .registers 2
    .param p1, "inherit"    # Z

    .line 238
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setInheritInheritableThreadLocals(Z)V

    .line 239
    return-object p0
.end method

.method public bridge synthetic blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 210
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfVirtual;

    move-result-object p1

    return-object p1
.end method

.method public blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfVirtual;
    .registers 2
    .param p1, "name"    # Ljava/lang/String;

    .line 226
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setName(Ljava/lang/String;)V

    .line 227
    return-object p0
.end method

.method public blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfVirtual;
    .registers 4
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "start"    # J

    .line 232
    invoke-virtual {p0, p1, p2, p3}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setName(Ljava/lang/String;J)V

    .line 233
    return-object p0
.end method

.method public bridge synthetic blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 210
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfVirtual;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 210
    invoke-virtual {p0, p1, p2, p3}, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfVirtual;

    move-result-object p1

    return-object p1
.end method

.method public blacklist start(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 260
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->unstarted(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    .line 261
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 262
    return-object v0
.end method

.method public blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfVirtual;
    .registers 2
    .param p1, "ueh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 244
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 245
    return-object p0
.end method

.method public bridge synthetic blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 210
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfVirtual;

    move-result-object p1

    return-object p1
.end method

.method public blacklist unstarted(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 5
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 250
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    iget-object v0, p0, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;->scheduler:Ljava/util/concurrent/Executor;

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->nextThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics()I

    move-result v2

    invoke-static {v0, v1, v2, p1}, Ljava/lang/ThreadBuilders;->newVirtualThread(Ljava/util/concurrent/Executor;Ljava/lang/String;ILjava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    .line 252
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    .line 253
    .local v1, "uhe":Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v1, :cond_1a

    .line 254
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 255
    :cond_1a
    return-object v0
.end method
