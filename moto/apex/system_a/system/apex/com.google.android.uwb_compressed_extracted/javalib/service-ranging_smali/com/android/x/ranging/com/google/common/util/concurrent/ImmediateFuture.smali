.class Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;
.super Ljava/lang/Object;
.source "ImmediateFuture.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;


# static fields
.field static final NULL:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

.field private static final log:Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;


# instance fields
.field private final value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 33
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;->NULL:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    .line 35
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;

    const-class v1, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;->log:Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 7

    .line 46
    const-string p0, "Runnable was null."

    invoke-static {p1, p0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    const-string p0, "Executor was null."

    invoke-static {p2, p0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    :try_start_a
    invoke-interface {p2, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 53
    sget-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;->log:Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;->get()Ljava/util/logging/Logger;

    move-result-object v0

    sget-object v1, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RuntimeException while executing runnable "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " with executor "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-virtual {v0, v1, p1, p0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public cancel(Z)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public get()Ljava/lang/Object;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 4

    .line 79
    invoke-static {p3}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public isCancelled()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isDone()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[status=SUCCESS, result=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture;->value:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
