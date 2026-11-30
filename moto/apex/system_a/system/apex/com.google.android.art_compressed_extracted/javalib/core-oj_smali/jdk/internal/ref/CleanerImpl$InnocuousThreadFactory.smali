.class final Ljdk/internal/ref/CleanerImpl$InnocuousThreadFactory;
.super Ljava/lang/Object;
.source "CleanerImpl.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/ref/CleanerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "InnocuousThreadFactory"
.end annotation


# static fields
.field static final blacklist factory:Ljava/util/concurrent/ThreadFactory;


# instance fields
.field final blacklist cleanerThreadNumber:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 347
    new-instance v0, Ljdk/internal/ref/CleanerImpl$InnocuousThreadFactory;

    invoke-direct {v0}, Ljdk/internal/ref/CleanerImpl$InnocuousThreadFactory;-><init>()V

    sput-object v0, Ljdk/internal/ref/CleanerImpl$InnocuousThreadFactory;->factory:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 2

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 353
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Ljdk/internal/ref/CleanerImpl$InnocuousThreadFactory;->cleanerThreadNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method static blacklist factory()Ljava/util/concurrent/ThreadFactory;
    .registers 1

    .line 350
    sget-object v0, Ljdk/internal/ref/CleanerImpl$InnocuousThreadFactory;->factory:Ljava/util/concurrent/ThreadFactory;

    return-object v0
.end method


# virtual methods
.method public whitelist test-api newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cleaner-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljdk/internal/ref/CleanerImpl$InnocuousThreadFactory;->cleanerThreadNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    invoke-static {v0, p1, v1}, Ljdk/internal/misc/InnocuousThread;->newThread(Ljava/lang/String;Ljava/lang/Runnable;I)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method
