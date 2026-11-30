.class final Lcom/android/x/ranging/com/google/common/util/concurrent/ImmediateFuture$ImmediateFailedFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;
.source "ImmediateFuture.java"


# direct methods
.method constructor <init>(Ljava/lang/Throwable;)V
    .registers 2

    .line 100
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;-><init>()V

    .line 101
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method
