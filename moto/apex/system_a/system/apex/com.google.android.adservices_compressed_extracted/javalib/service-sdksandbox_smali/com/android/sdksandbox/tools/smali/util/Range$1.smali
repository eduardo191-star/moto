.class Lcom/android/sdksandbox/tools/smali/util/Range$1;
.super Ljava/lang/Object;
.source "Range.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/util/Range;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/sdksandbox/tools/smali/util/Range;Lcom/android/sdksandbox/tools/smali/util/Range;)I
    .registers 6

    .line 46
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    const/4 v0, -0x1

    if-nez p0, :cond_e

    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_e

    return v0

    .line 48
    :cond_e
    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    const/4 v1, 0x1

    if-nez p0, :cond_1c

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_1c

    return v1

    .line 50
    :cond_1c
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_35

    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_35

    .line 51
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->-$$Nest$fgetlowerBound(Lcom/android/sdksandbox/tools/smali/util/Range;)Ljava/lang/Comparable;

    move-result-object p0

    invoke-static {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->-$$Nest$fgetlowerBound(Lcom/android/sdksandbox/tools/smali/util/Range;)Ljava/lang/Comparable;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    goto :goto_36

    :cond_35
    const/4 p0, 0x0

    :goto_36
    if-eqz p0, :cond_39

    goto :goto_6b

    .line 57
    :cond_39
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v2

    if-nez v2, :cond_46

    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v2

    if-eqz v2, :cond_46

    return v1

    .line 59
    :cond_46
    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v1

    if-nez v1, :cond_53

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v1

    if-eqz v1, :cond_53

    return v0

    .line 61
    :cond_53
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_6b

    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 62
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->-$$Nest$fgetupperBound(Lcom/android/sdksandbox/tools/smali/util/Range;)Ljava/lang/Comparable;

    move-result-object p0

    invoke-static {p2}, Lcom/android/sdksandbox/tools/smali/util/Range;->-$$Nest$fgetupperBound(Lcom/android/sdksandbox/tools/smali/util/Range;)Ljava/lang/Comparable;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    :cond_6b
    :goto_6b
    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 42
    check-cast p1, Lcom/android/sdksandbox/tools/smali/util/Range;

    check-cast p2, Lcom/android/sdksandbox/tools/smali/util/Range;

    invoke-virtual {p0, p1, p2}, Lcom/android/sdksandbox/tools/smali/util/Range$1;->compare(Lcom/android/sdksandbox/tools/smali/util/Range;Lcom/android/sdksandbox/tools/smali/util/Range;)I

    move-result p0

    return p0
.end method
