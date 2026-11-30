.class public interface abstract Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;
.super Ljava/lang/Object;
.source "FlagEnum.java"


# direct methods
.method public static longToEnumSet(J[Ljava/lang/Enum;)Ljava/util/EnumSet;
    .registers 12

    .line 68
    array-length v0, p2

    if-eqz v0, :cond_39

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 72
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v3, v1, :cond_23

    aget-object v4, p2, v3

    .line 73
    move-object v5, v4

    check-cast v5, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;

    invoke-interface {v5}, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;->getValue()J

    move-result-wide v5

    and-long/2addr v5, p0

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_20

    .line 74
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_20
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 77
    :cond_23
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_34

    .line 78
    aget-object p0, p2, v2

    invoke-virtual {p0}, Ljava/lang/Enum;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p0

    .line 79
    invoke-static {p0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    .line 81
    :cond_34
    invoke-static {v0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    .line 69
    :cond_39
    const-string p0, "Empty FlagEnum"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;
    .registers 9

    .line 42
    array-length v0, p1

    if-eqz v0, :cond_39

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 46
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v3, v1, :cond_23

    aget-object v4, p1, v3

    .line 47
    move-object v5, v4

    check-cast v5, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;

    invoke-interface {v5}, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;->getValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->toIntExact(J)I

    move-result v5

    and-int/2addr v5, p0

    if-eqz v5, :cond_20

    .line 48
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_20
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 51
    :cond_23
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_34

    .line 52
    aget-object p0, p1, v2

    invoke-virtual {p0}, Ljava/lang/Enum;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p0

    .line 53
    invoke-static {p0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    .line 55
    :cond_34
    invoke-static {v0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    .line 43
    :cond_39
    const-string p0, "Empty FlagEnum"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static toInt(Ljava/util/Set;)I
    .registers 4

    .line 35
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Enum;

    .line 36
    check-cast v1, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;

    invoke-interface {v1}, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;->getValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toIntExact(J)I

    move-result v1

    or-int/2addr v0, v1

    goto :goto_5

    :cond_1d
    return v0
.end method

.method public static toLong(Ljava/util/Set;)J
    .registers 5

    .line 61
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Enum;

    .line 62
    check-cast v2, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;

    invoke-interface {v2}, Lcom/android/x/ranging/com/google/uwb/support/base/FlagEnum;->getValue()J

    move-result-wide v2

    or-long/2addr v0, v2

    goto :goto_6

    :cond_1a
    return-wide v0
.end method


# virtual methods
.method public abstract getValue()J
.end method
