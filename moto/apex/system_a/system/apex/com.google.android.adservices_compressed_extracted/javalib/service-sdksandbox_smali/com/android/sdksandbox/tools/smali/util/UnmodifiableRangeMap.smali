.class public Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;
.super Ljava/lang/Object;
.source "UnmodifiableRangeMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;,
        Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;


# instance fields
.field private final transient ranges:Ljava/util/List;

.field private final transient values:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 44
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;

    .line 45
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {v0, v1, v1}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;-><init>(Ljava/util/List;Ljava/util/List;)V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->EMPTY:Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;

    return-void
.end method

.method private constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 3

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->ranges:Ljava/util/List;

    .line 124
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->values:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Ljava/util/List;Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static builder()Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;
    .registers 1

    .line 49
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$Builder;-><init>()V

    return-object v0
.end method

.method private static rangeBinarySearch(Ljava/util/List;Ljava/lang/Comparable;)I
    .registers 7

    .line 159
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_7
    if-gt v1, v0, :cond_3e

    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 163
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/sdksandbox/tools/smali/util/Range;

    .line 164
    invoke-virtual {v3, p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v4

    if-eqz v4, :cond_1a

    goto :goto_3d

    .line 168
    :cond_1a
    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result v4

    if-eqz v4, :cond_29

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/util/Range;->getLowerBound()Ljava/lang/Comparable;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v3

    goto :goto_31

    .line 169
    :cond_29
    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/util/Range;->getUpperBound()Ljava/lang/Comparable;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v3

    :goto_31
    if-lez v3, :cond_37

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_7

    :cond_37
    if-gez v3, :cond_3d

    add-int/lit8 v2, v2, -0x1

    move v0, v2

    goto :goto_7

    :cond_3d
    :goto_3d
    return v2

    :cond_3e
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public get(Ljava/lang/Comparable;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 133
    :cond_4
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->ranges:Ljava/util/List;

    invoke-static {v1, p1}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->rangeBinarySearch(Ljava/util/List;Ljava/lang/Comparable;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_e

    return-object v0

    .line 137
    :cond_e
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->ranges:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/sdksandbox/tools/smali/util/Range;

    .line 138
    invoke-virtual {v2, p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result p1

    if-eqz p1, :cond_23

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->values:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_23
    return-object v0
.end method
