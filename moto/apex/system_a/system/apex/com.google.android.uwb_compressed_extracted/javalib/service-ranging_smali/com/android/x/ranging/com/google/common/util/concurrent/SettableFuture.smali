.class public final Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;
.source "SettableFuture.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;-><init>()V

    return-void
.end method

.method public static create()Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;
    .registers 1

    .line 43
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;-><init>()V

    return-object v0
.end method


# virtual methods
.method public set(Ljava/lang/Object;)Z
    .registers 2

    .line 49
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->set(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public setException(Ljava/lang/Throwable;)Z
    .registers 2

    .line 55
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method public setFuture(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Z
    .registers 2

    .line 61
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setFuture(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Z

    move-result p0

    return p0
.end method
