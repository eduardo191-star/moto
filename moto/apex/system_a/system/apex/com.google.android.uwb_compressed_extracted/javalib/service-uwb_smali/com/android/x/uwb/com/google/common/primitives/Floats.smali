.class public abstract Lcom/android/x/uwb/com/google/common/primitives/Floats;
.super Lcom/android/x/uwb/com/google/common/primitives/FloatsMethodsForWeb;
.source "Floats.java"


# direct methods
.method public static toArray(Ljava/util/Collection;)[F
    .registers 5

    .line 544
    invoke-interface {p0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    .line 545
    array-length v0, p0

    .line 546
    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_1b

    .line 549
    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1b
    return-object v1
.end method
