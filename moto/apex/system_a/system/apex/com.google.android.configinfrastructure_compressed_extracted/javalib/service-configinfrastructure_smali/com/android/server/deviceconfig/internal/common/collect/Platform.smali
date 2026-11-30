.class abstract Lcom/android/server/deviceconfig/internal/common/collect/Platform;
.super Ljava/lang/Object;
.source "Platform.java"


# direct methods
.method static copy([Ljava/lang/Object;II[Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 4

    .line 120
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static newArray([Ljava/lang/Object;I)[Ljava/lang/Object;
    .registers 3

    .line 101
    array-length v0, p0

    if-nez v0, :cond_4

    goto :goto_9

    :cond_4
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    .line 102
    :goto_9
    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static tryWeakKeys(Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;)Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;
    .registers 1

    .line 130
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->weakKeys()Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;

    move-result-object p0

    return-object p0
.end method
