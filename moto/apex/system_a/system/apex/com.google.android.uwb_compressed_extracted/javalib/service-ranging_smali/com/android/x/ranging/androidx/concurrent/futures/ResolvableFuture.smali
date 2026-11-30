.class public final Lcom/android/x/ranging/androidx/concurrent/futures/ResolvableFuture;
.super Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;
.source "ResolvableFuture.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;-><init>()V

    return-void
.end method

.method public static create()Lcom/android/x/ranging/androidx/concurrent/futures/ResolvableFuture;
    .registers 1

    .line 46
    new-instance v0, Lcom/android/x/ranging/androidx/concurrent/futures/ResolvableFuture;

    invoke-direct {v0}, Lcom/android/x/ranging/androidx/concurrent/futures/ResolvableFuture;-><init>()V

    return-object v0
.end method


# virtual methods
.method public set(Ljava/lang/Object;)Z
    .registers 2

    .line 51
    invoke-super {p0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->set(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public setException(Ljava/lang/Throwable;)Z
    .registers 2

    .line 56
    invoke-super {p0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->setException(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method
