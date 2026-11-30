.class Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;
.super Ljava/lang/Object;
.source "ThreadPerTaskExecutor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/concurrent/ThreadPerTaskExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AnyResultHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final blacklist EXCEPTION:Ljava/lang/invoke/VarHandle;

.field private static final blacklist EXCEPTION_COUNT:Ljava/lang/invoke/VarHandle;

.field private static final blacklist NULL:Ljava/lang/Object;

.field private static final blacklist RESULT:Ljava/lang/invoke/VarHandle;


# instance fields
.field private volatile blacklist exception:Ljava/lang/Throwable;

.field private volatile blacklist exceptionCount:I

.field private final blacklist owner:Ljava/lang/Thread;

.field private volatile blacklist result:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetNULL()Ljava/lang/Object;
    .registers 1

    .line 0
    sget-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->NULL:Ljava/lang/Object;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 509
    const-class v0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;

    :try_start_2
    invoke-static {}, Ljava/lang/invoke/MethodHandles;->lookup()Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v1

    .line 510
    .local v1, "l":Ljava/lang/invoke/MethodHandles$Lookup;
    const-string v2, "result"

    const-class v3, Ljava/lang/Object;

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v2

    sput-object v2, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->RESULT:Ljava/lang/invoke/VarHandle;

    .line 511
    const-string v2, "exception"

    const-class v3, Ljava/lang/Throwable;

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v2

    sput-object v2, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->EXCEPTION:Ljava/lang/invoke/VarHandle;

    .line 512
    const-string v2, "exceptionCount"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v0

    sput-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->EXCEPTION_COUNT:Ljava/lang/invoke/VarHandle;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_24} :catch_2d

    .line 515
    .end local v1    # "l":Ljava/lang/invoke/MethodHandles$Lookup;
    nop

    .line 517
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->NULL:Ljava/lang/Object;

    return-void

    .line 513
    :catch_2d
    move-exception v0

    .line 514
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/InternalError;

    invoke-direct {v1, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method constructor blacklist <init>(Ljava/lang/Thread;)V
    .registers 2
    .param p1, "owner"    # Ljava/lang/Thread;

    .line 524
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 525
    iput-object p1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->owner:Ljava/lang/Thread;

    .line 526
    return-void
.end method


# virtual methods
.method blacklist complete(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 534
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .local p1, "value":Ljava/lang/Object;, "TT;"
    if-eqz p1, :cond_4

    move-object v0, p1

    goto :goto_6

    :cond_4
    sget-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->NULL:Ljava/lang/Object;

    .line 535
    .local v0, "v":Ljava/lang/Object;, "TT;"
    :goto_6
    iget-object v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->result:Ljava/lang/Object;

    if-nez v1, :cond_19

    sget-object v1, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->RESULT:Ljava/lang/invoke/VarHandle;

    const/4 v2, 0x0

    invoke-polymorphic {v1, p0, v2, v0}, Ljava/lang/invoke/VarHandle;->compareAndSet([Ljava/lang/Object;)Z, (Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;Ljava/lang/Void;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 536
    iget-object v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->owner:Ljava/lang/Thread;

    invoke-static {v1}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    .line 538
    :cond_19
    return-void
.end method

.method blacklist completeExceptionally(Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "exc"    # Ljava/lang/Throwable;

    .line 545
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->result:Ljava/lang/Object;

    if-nez v0, :cond_1b

    .line 546
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_f

    .line 547
    sget-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->EXCEPTION:Ljava/lang/invoke/VarHandle;

    const/4 v1, 0x0

    invoke-polymorphic {v0, p0, v1, p1}, Ljava/lang/invoke/VarHandle;->compareAndSet([Ljava/lang/Object;)Z, (Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;Ljava/lang/Void;Ljava/lang/Throwable;)Z

    .line 548
    :cond_f
    sget-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->EXCEPTION_COUNT:Ljava/lang/invoke/VarHandle;

    const/4 v1, 0x1

    invoke-polymorphic {v0, p0, v1}, Ljava/lang/invoke/VarHandle;->getAndAdd([Ljava/lang/Object;)Ljava/lang/Object;, (Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;I)V

    .line 549
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->owner:Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    .line 551
    :cond_1b
    return-void
.end method

.method blacklist exceptionCount()I
    .registers 2

    .line 576
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    iget v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->exceptionCount:I

    return v0
.end method

.method blacklist firstException()Ljava/lang/Throwable;
    .registers 2

    .line 568
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->exception:Ljava/lang/Throwable;

    return-object v0
.end method

.method blacklist result()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 558
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->result:Ljava/lang/Object;

    return-object v0
.end method
