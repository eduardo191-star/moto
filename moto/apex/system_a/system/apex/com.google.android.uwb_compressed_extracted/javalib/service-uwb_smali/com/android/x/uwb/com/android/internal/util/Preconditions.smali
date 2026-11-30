.class public abstract Lcom/android/x/uwb/com/android/internal/util/Preconditions;
.super Ljava/lang/Object;
.source "Preconditions.java"


# direct methods
.method public static checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    if-nez p0, :cond_5

    .line 173
    invoke-static {}, Lcom/android/x/uwb/com/android/internal/util/Preconditions;->nullPointerException()V

    :cond_5
    return-object p0
.end method

.method private static nullPointerException()V
    .registers 1

    const/4 v0, 0x0

    .line 891
    throw v0
.end method
