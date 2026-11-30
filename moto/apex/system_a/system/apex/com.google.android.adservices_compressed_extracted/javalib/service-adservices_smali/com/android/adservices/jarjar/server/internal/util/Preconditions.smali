.class public abstract Lcom/android/adservices/jarjar/server/internal/util/Preconditions;
.super Ljava/lang/Object;
.source "Preconditions.java"


# direct methods
.method public static checkArgument(ZLjava/lang/Object;)V
    .registers 2

    if-nez p0, :cond_5

    .line 65
    invoke-static {p1}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public static varargs checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_5

    .line 84
    invoke-static {p1, p2}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public static checkArgumentNonnegative(ILjava/lang/String;)I
    .registers 2

    if-gez p0, :cond_5

    .line 369
    invoke-static {p1}, Lcom/android/adservices/jarjar/server/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    :cond_5
    return p0
.end method

.method private static illegalArgumentException(Ljava/lang/String;)V
    .registers 2

    .line 856
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 867
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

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
