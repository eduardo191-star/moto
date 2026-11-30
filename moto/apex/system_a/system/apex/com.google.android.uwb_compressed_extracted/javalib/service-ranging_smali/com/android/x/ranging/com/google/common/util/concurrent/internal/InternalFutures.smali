.class public abstract Lcom/android/x/ranging/com/google/common/util/concurrent/internal/InternalFutures;
.super Ljava/lang/Object;
.source "InternalFutures.java"


# direct methods
.method public static tryInternalFastPathGetFailure(Lcom/android/x/ranging/com/google/common/util/concurrent/internal/InternalFutureFailureAccess;)Ljava/lang/Throwable;
    .registers 1

    .line 43
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/internal/InternalFutureFailureAccess;->tryInternalFastPathGetFailure()Ljava/lang/Throwable;

    move-result-object p0

    return-object p0
.end method
