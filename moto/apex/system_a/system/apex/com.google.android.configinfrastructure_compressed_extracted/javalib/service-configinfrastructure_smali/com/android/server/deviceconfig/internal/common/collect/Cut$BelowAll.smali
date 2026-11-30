.class final Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;
.super Lcom/android/server/deviceconfig/internal/common/collect/Cut;
.source "Cut.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/Cut;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BelowAll"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/deviceconfig/internal/common/collect/Cut<",
        "Ljava/lang/Comparable<",
        "*>;>;"
    }
.end annotation


# static fields
.field private static final INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;

.field private static final serialVersionUID:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 124
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 133
    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/Cut;-><init>(Ljava/lang/Comparable;)V

    return-void
.end method

.method static synthetic access$000()Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;
    .registers 1

    .line 123
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;

    return-object v0
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 1

    .line 213
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;

    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/android/server/deviceconfig/internal/common/collect/Cut;)I
    .registers 2

    .line 0
    if-ne p1, p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 123
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/Cut;

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Cut$BelowAll;->compareTo(Lcom/android/server/deviceconfig/internal/common/collect/Cut;)I

    move-result p0

    return p0
.end method

.method describeAsLowerBound(Ljava/lang/StringBuilder;)V
    .registers 2

    .line 170
    const-string p0, "(-\u221e"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method describeAsUpperBound(Ljava/lang/StringBuilder;)V
    .registers 2

    .line 175
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method endpoint()Ljava/lang/Comparable;
    .registers 2

    .line 138
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "range unbounded on this side"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public hashCode()I
    .registers 1

    .line 204
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method isLessThan(Ljava/lang/Comparable;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 209
    const-string p0, "-\u221e"

    return-object p0
.end method
