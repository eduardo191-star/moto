.class public abstract Lcom/android/x/uwb/com/google/common/primitives/Doubles;
.super Lcom/android/x/uwb/com/google/common/primitives/DoublesMethodsForWeb;
.source "Doubles.java"


# static fields
.field static final FLOATING_POINT_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 722
    invoke-static {}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->fpPattern()Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->FLOATING_POINT_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method static synthetic access$000([DDII)I
    .registers 5

    .line 51
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->indexOf([DDII)I

    move-result p0

    return p0
.end method

.method static synthetic access$100([DDII)I
    .registers 5

    .line 51
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->lastIndexOf([DDII)I

    move-result p0

    return p0
.end method

.method public static varargs asList([D)Ljava/util/List;
    .registers 2

    .line 578
    array-length v0, p0

    if-nez v0, :cond_6

    .line 579
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 581
    :cond_6
    new-instance v0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;-><init>([D)V

    return-object v0
.end method

.method private static fpPattern()Ljava/util/regex/Pattern;
    .registers 3

    .line 738
    const-string v0, "#"

    const-string v1, "+"

    .line 739
    const-string v2, "[+-]?(?:NaN|Infinity|(?:\\d+#(?:\\.\\d*#)?|\\.\\d+#)(?:[eE][+-]?\\d+#)?[fFdD]?|0[xX](?:[0-9a-fA-F]+#(?:\\.[0-9a-fA-F]*#)?|\\.[0-9a-fA-F]+#)[pP][+-]?\\d+#[fFdD]?)"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 745
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    return-object v0
.end method

.method public static hashCode(D)I
    .registers 2

    .line 73
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Double;->hashCode()I

    move-result p0

    return p0
.end method

.method private static indexOf([DDII)I
    .registers 7

    :goto_0
    if-ge p3, p4, :cond_c

    .line 143
    aget-wide v0, p0, p3

    cmpl-double v0, v0, p1

    if-nez v0, :cond_9

    return p3

    :cond_9
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_c
    const/4 p0, -0x1

    return p0
.end method

.method private static lastIndexOf([DDII)I
    .registers 7

    add-int/lit8 p4, p4, -0x1

    :goto_2
    if-lt p4, p3, :cond_e

    .line 197
    aget-wide v0, p0, p4

    cmpl-double v0, v0, p1

    if-nez v0, :cond_b

    return p4

    :cond_b
    add-int/lit8 p4, p4, -0x1

    goto :goto_2

    :cond_e
    const/4 p0, -0x1

    return p0
.end method
