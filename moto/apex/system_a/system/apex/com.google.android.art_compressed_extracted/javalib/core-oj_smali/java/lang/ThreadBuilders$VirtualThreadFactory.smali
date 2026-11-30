.class Ljava/lang/ThreadBuilders$VirtualThreadFactory;
.super Ljava/lang/ThreadBuilders$BaseThreadFactory;
.source "ThreadBuilders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/ThreadBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VirtualThreadFactory"
.end annotation


# instance fields
.field private final blacklist scheduler:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Ljava/util/concurrent/Executor;Ljava/lang/String;JILjava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 13
    .param p1, "scheduler"    # Ljava/util/concurrent/Executor;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "start"    # J
    .param p5, "characteristics"    # I
    .param p6, "uhe"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 384
    move-object v0, p0

    move-object v1, p2

    move-wide v2, p3

    move v4, p5

    move-object v5, p6

    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "start":J
    .end local p5    # "characteristics":I
    .end local p6    # "uhe":Ljava/lang/Thread$UncaughtExceptionHandler;
    .local v1, "name":Ljava/lang/String;
    .local v2, "start":J
    .local v4, "characteristics":I
    .local v5, "uhe":Ljava/lang/Thread$UncaughtExceptionHandler;
    invoke-direct/range {v0 .. v5}, Ljava/lang/ThreadBuilders$BaseThreadFactory;-><init>(Ljava/lang/String;JILjava/lang/Thread$UncaughtExceptionHandler;)V

    .line 385
    iput-object p1, v0, Ljava/lang/ThreadBuilders$VirtualThreadFactory;->scheduler:Ljava/util/concurrent/Executor;

    .line 386
    return-void
.end method


# virtual methods
.method public whitelist test-api newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 5
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 390
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadFactory;->nextThreadName()Ljava/lang/String;

    move-result-object v0

    .line 392
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Ljava/lang/ThreadBuilders$VirtualThreadFactory;->scheduler:Ljava/util/concurrent/Executor;

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadFactory;->characteristics()I

    move-result v2

    invoke-static {v1, v0, v2, p1}, Ljava/lang/ThreadBuilders;->newVirtualThread(Ljava/util/concurrent/Executor;Ljava/lang/String;ILjava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v1

    .line 393
    .local v1, "thread":Ljava/lang/Thread;
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadFactory;->uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v2

    .line 394
    .local v2, "uhe":Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v2, :cond_1a

    .line 395
    invoke-virtual {v1, v2}, Ljava/lang/Thread;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 396
    :cond_1a
    return-object v1
.end method
