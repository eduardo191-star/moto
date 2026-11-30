.class public abstract Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;
.super Ljava/util/AbstractSequentialList;
.source "AbstractForwardSequentialList.java"


# direct methods
.method static bridge synthetic -$$Nest$miterator(Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;->iterator(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    return-void
.end method

.method private iterator(I)Ljava/util/Iterator;
    .registers 3

    if-ltz p1, :cond_10

    .line 47
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_7
    if-ge v0, p1, :cond_f

    .line 49
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_f
    return-object p0

    .line 44
    :cond_10
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method


# virtual methods
.method public abstract iterator()Ljava/util/Iterator;
.end method

.method public listIterator()Ljava/util/ListIterator;
    .registers 2

    const/4 v0, 0x0

    .line 115
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .registers 4

    .line 60
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;->iterator(I)Ljava/util/Iterator;

    move-result-object v0
    :try_end_4
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_4} :catch_a

    .line 65
    new-instance v1, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;-><init>(Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;ILjava/util/Iterator;)V

    return-object v1

    .line 62
    :catch_a
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method
