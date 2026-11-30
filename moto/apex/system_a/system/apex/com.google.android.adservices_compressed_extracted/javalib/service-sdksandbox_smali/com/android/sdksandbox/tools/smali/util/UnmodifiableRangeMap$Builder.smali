.class public final Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;
.super Ljava/lang/Object;
.source "UnmodifiableRangeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final entries:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$0vbnUQ6vOjBG2uyxfkS33gOAdDM(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .registers 3

    .line 99
    sget-object v0, Lcom/android/sdksandbox/tools/smali/util/Range;->RANGE_LEX_COMPARATOR:Ljava/util/Comparator;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/sdksandbox/tools/smali/util/Range;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/sdksandbox/tools/smali/util/Range;

    invoke-interface {v0, p0, p1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;
    .registers 7

    .line 98
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    new-instance v1, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 101
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 102
    :goto_21
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_8e

    .line 103
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/sdksandbox/tools/smali/util/Range;

    if-lez v2, :cond_79

    .line 105
    iget-object v4, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    add-int/lit8 v5, v2, -0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/sdksandbox/tools/smali/util/Range;

    .line 106
    invoke-virtual {v3, v4}, Lcom/android/sdksandbox/tools/smali/util/Range;->isConnected(Lcom/android/sdksandbox/tools/smali/util/Range;)Z

    move-result v5

    if-eqz v5, :cond_79

    invoke-virtual {v3, v4}, Lcom/android/sdksandbox/tools/smali/util/Range;->intersection(Lcom/android/sdksandbox/tools/smali/util/Range;)Lcom/android/sdksandbox/tools/smali/util/Range;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/sdksandbox/tools/smali/util/Range;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5a

    goto :goto_79

    .line 107
    :cond_5a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Overlapping ranges: range "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " overlaps with entry "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 112
    :cond_79
    :goto_79
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 115
    :cond_8e
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;-><init>(Ljava/util/List;Ljava/util/List;Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap-IA;)V

    return-object p0
.end method

.method public put(Lcom/android/sdksandbox/tools/smali/util/Range;Ljava/lang/Object;)Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;
    .registers 5

    if-eqz p1, :cond_1d

    if-eqz p2, :cond_1d

    .line 84
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    .line 87
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/List;

    new-instance v1, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;

    invoke-direct {v1, p1, p2}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 85
    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Ranges cannot be empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 81
    :cond_1d
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Both range and value must be non-null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
