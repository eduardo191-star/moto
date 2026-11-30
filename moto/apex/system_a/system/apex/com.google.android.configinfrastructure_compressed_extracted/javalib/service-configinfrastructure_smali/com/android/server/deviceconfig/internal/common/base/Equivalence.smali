.class public abstract Lcom/android/server/deviceconfig/internal/common/base/Equivalence;
.super Ljava/lang/Object;
.source "Equivalence.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/base/Equivalence$Equals;,
        Lcom/android/server/deviceconfig/internal/common/base/Equivalence$Identity;
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static equals()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;
    .registers 1

    .line 333
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/base/Equivalence$Equals;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/base/Equivalence$Equals;

    return-object v0
.end method

.method public static identity()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;
    .registers 1

    .line 345
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/base/Equivalence$Identity;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/base/Equivalence$Identity;

    return-object v0
.end method


# virtual methods
.method protected abstract doEquivalent(Ljava/lang/Object;Ljava/lang/Object;)Z
.end method

.method protected abstract doHash(Ljava/lang/Object;)I
.end method

.method public final equivalent(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    if-ne p1, p2, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    if-eqz p1, :cond_e

    if-nez p2, :cond_9

    goto :goto_e

    .line 76
    :cond_9
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/base/Equivalence;->doEquivalent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_e
    :goto_e
    const/4 p0, 0x0

    return p0
.end method

.method public final hash(Ljava/lang/Object;)I
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 107
    :cond_4
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/base/Equivalence;->doHash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
