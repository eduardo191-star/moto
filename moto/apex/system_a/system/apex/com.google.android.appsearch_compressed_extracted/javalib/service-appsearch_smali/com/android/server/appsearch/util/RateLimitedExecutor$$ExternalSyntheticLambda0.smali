.class public final synthetic Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/util/RateLimitedExecutor;

.field public synthetic f$1:Ljava/lang/Runnable;

.field public synthetic f$2:Ljava/lang/String;

.field public synthetic f$3:I


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    .line 6
    .line 7
    iget p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$3:I

    .line 8
    .line 9
    :try_start_8
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_f

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v2, p0}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->removeTaskFromQueue(Ljava/lang/String;I)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :catchall_f
    move-exception v1

    .line 17
    invoke-virtual {v0, v2, p0}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->removeTaskFromQueue(Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    throw v1
.end method
