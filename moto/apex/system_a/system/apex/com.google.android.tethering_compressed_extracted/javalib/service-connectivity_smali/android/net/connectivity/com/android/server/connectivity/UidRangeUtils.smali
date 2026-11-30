.class public abstract Landroid/net/connectivity/com/android/server/connectivity/UidRangeUtils;
.super Ljava/lang/Object;
.source "UidRangeUtils.java"


# direct methods
.method public static synthetic $r8$lambda$baKetvYBZRWXR6i2qraUoh0NTxY(Landroid/net/UidRange;Landroid/net/UidRange;)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/UidRangeUtils;->compare(Landroid/net/UidRange;Landroid/net/UidRange;)I

    move-result p0

    return p0
.end method

.method private static compare(Landroid/net/UidRange;Landroid/net/UidRange;)I
    .registers 2

    .line 189
    iget p0, p0, Landroid/net/UidRange;->start:I

    iget p1, p1, Landroid/net/UidRange;->start:I

    sub-int/2addr p0, p1

    return p0
.end method

.method public static convertArrayToUidRange([I)Landroid/util/ArraySet;
    .registers 8

    .line 165
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 167
    array-length v1, p0

    if-nez v1, :cond_c

    return-object v0

    .line 170
    :cond_c
    invoke-virtual {p0}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 171
    invoke-static {p0}, Ljava/util/Arrays;->sort([I)V

    const/4 v1, 0x0

    .line 172
    aget v2, p0, v1

    .line 175
    array-length v3, p0

    move v4, v2

    :goto_1a
    if-ge v1, v3, :cond_30

    aget v5, p0, v1

    add-int/lit8 v6, v4, 0x1

    if-gt v5, v6, :cond_23

    goto :goto_2c

    .line 179
    :cond_23
    new-instance v6, Landroid/net/UidRange;

    invoke-direct {v6, v2, v4}, Landroid/net/UidRange;-><init>(II)V

    invoke-virtual {v0, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move v2, v5

    :goto_2c
    add-int/lit8 v1, v1, 0x1

    move v4, v5

    goto :goto_1a

    .line 184
    :cond_30
    new-instance p0, Landroid/net/UidRange;

    invoke-direct {p0, v2, v4}, Landroid/net/UidRange;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static doesRangeSetOverlap(Ljava/util/Set;Ljava/util/Set;)Z
    .registers 7

    .line 111
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_56

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_14

    goto :goto_56

    .line 117
    :cond_14
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/UidRange;

    .line 118
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_28
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/UidRange;

    .line 119
    iget v4, v3, Landroid/net/UidRange;->start:I

    invoke-virtual {v0, v4}, Landroid/net/UidRange;->contains(I)Z

    move-result v4

    if-nez v4, :cond_54

    iget v4, v3, Landroid/net/UidRange;->stop:I

    invoke-virtual {v0, v4}, Landroid/net/UidRange;->contains(I)Z

    move-result v4

    if-nez v4, :cond_54

    iget v4, v0, Landroid/net/UidRange;->start:I

    .line 120
    invoke-virtual {v3, v4}, Landroid/net/UidRange;->contains(I)Z

    move-result v4

    if-nez v4, :cond_54

    iget v4, v0, Landroid/net/UidRange;->stop:I

    invoke-virtual {v3, v4}, Landroid/net/UidRange;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_28

    :cond_54
    const/4 p0, 0x1

    return p0

    :cond_56
    :goto_56
    return v1
.end method

.method public static isRangeSetInUidRange(Landroid/net/UidRange;Ljava/util/Set;)Z
    .registers 5

    .line 45
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_e

    return v1

    .line 50
    :cond_e
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/UidRange;

    .line 51
    iget v2, v0, Landroid/net/UidRange;->start:I

    invoke-virtual {p0, v2}, Landroid/net/UidRange;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_2e

    iget v0, v0, Landroid/net/UidRange;->stop:I

    invoke-virtual {p0, v0}, Landroid/net/UidRange;->contains(I)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_2e
    const/4 p0, 0x0

    return p0

    :cond_30
    return v1
.end method

.method public static removeRangeSetFromUidRange(Landroid/net/UidRange;Landroid/util/ArraySet;)Landroid/util/ArraySet;
    .registers 7

    .line 73
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 76
    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result v1

    if-nez v1, :cond_15

    .line 77
    invoke-virtual {v0, p0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 81
    :cond_15
    iget v1, p0, Landroid/net/UidRange;->start:I

    .line 83
    invoke-virtual {p1}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_54

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/UidRange;

    if-eqz v2, :cond_38

    .line 85
    iget v2, v2, Landroid/net/UidRange;->stop:I

    iget v4, v3, Landroid/net/UidRange;->start:I

    if-gt v2, v4, :cond_31

    goto :goto_38

    .line 86
    :cond_31
    const-string p0, "UID ranges are not increasing order"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 89
    :cond_38
    :goto_38
    iget v2, v3, Landroid/net/UidRange;->start:I

    if-le v2, v1, :cond_4d

    .line 90
    new-instance v2, Landroid/net/UidRange;

    iget v4, v3, Landroid/net/UidRange;->start:I

    add-int/lit8 v4, v4, -0x1

    invoke-direct {v2, v1, v4}, Landroid/net/UidRange;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 91
    iget v1, v3, Landroid/net/UidRange;->stop:I

    :goto_4a
    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    :cond_4d
    if-ne v2, v1, :cond_52

    .line 93
    iget v1, v3, Landroid/net/UidRange;->stop:I

    goto :goto_4a

    :cond_52
    :goto_52
    move-object v2, v3

    goto :goto_1c

    .line 97
    :cond_54
    iget p1, p0, Landroid/net/UidRange;->stop:I

    if-ge v1, p1, :cond_62

    .line 98
    new-instance p1, Landroid/net/UidRange;

    iget p0, p0, Landroid/net/UidRange;->stop:I

    invoke-direct {p1, v1, p0}, Landroid/net/UidRange;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_62
    return-object v0
.end method

.method public static sortRangesByStartUid([Landroid/net/UidRange;)[Landroid/net/UidRange;
    .registers 2

    .line 199
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 200
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/UidRangeUtils$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/UidRangeUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 p0, 0x0

    .line 201
    new-array p0, p0, [Landroid/net/UidRange;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/UidRange;

    return-object p0
.end method

.method public static sortedRangesContainOverlap([Landroid/net/UidRange;)Z
    .registers 5

    .line 215
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 p0, 0x0

    move v1, p0

    :goto_b
    add-int/lit8 v2, v1, 0x1

    .line 216
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_29

    .line 217
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/UidRange;

    iget v3, v3, Landroid/net/UidRange;->start:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/UidRange;

    iget v1, v1, Landroid/net/UidRange;->stop:I

    if-gt v3, v1, :cond_27

    const/4 p0, 0x1

    return p0

    :cond_27
    move v1, v2

    goto :goto_b

    :cond_29
    return p0
.end method
