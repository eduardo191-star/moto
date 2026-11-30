.class public abstract Landroid/net/connectivity/com/android/internal/util/Preconditions;
.super Ljava/lang/Object;
.source "Preconditions.java"


# direct methods
.method public static checkArgument(Z)V
    .registers 1

    if-nez p0, :cond_5

    .line 49
    invoke-static {}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->illegalArgumentException()V

    :cond_5
    return-void
.end method

.method public static checkArgument(ZLjava/lang/Object;)V
    .registers 2

    if-nez p0, :cond_5

    .line 65
    invoke-static {p1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public static checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    if-nez p0, :cond_5

    .line 173
    invoke-static {}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->nullPointerException()V

    :cond_5
    return-object p0
.end method

.method public static checkState(ZLjava/lang/String;)V
    .registers 2

    if-nez p0, :cond_5

    .line 261
    invoke-static {p1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private static illegalArgumentException()V
    .registers 1

    .line 830
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static illegalArgumentExceptionObj(Ljava/lang/Object;)V
    .registers 2

    .line 860
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static illegalStateException(Ljava/lang/String;)V
    .registers 2

    .line 880
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static nullPointerException()V
    .registers 1

    const/4 v0, 0x0

    .line 891
    throw v0
.end method
