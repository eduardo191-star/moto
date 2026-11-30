.class public abstract Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;
.super Ljava/lang/Object;
.source "Preconditions.java"


# direct methods
.method public static checkArgument(ZLjava/lang/Object;)V
    .registers 2

    if-nez p0, :cond_5

    .line 65
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public static checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 712
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 713
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 715
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->contains([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 716
    invoke-static {p1, p0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForUnsupportedValue(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_f
    return-object p1
.end method

.method public static checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    if-nez p0, :cond_5

    .line 173
    invoke-static {}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException()V

    :cond_5
    return-object p0
.end method

.method public static checkState(ZLjava/lang/String;)V
    .registers 2

    if-nez p0, :cond_5

    .line 261
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public static checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;
    .registers 3

    .line 117
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 118
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    :cond_9
    return-object p0
.end method

.method private static contains([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    move v1, v0

    .line 725
    :goto_5
    array-length v2, p0

    if-ge v1, v2, :cond_15

    .line 726
    aget-object v2, p0, v1

    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_15
    return v0
.end method

.method private static illegalArgumentExceptionForUnsupportedValue(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    .line 851
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "is not supported "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 852
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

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
