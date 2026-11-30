.class Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;
.super Lcom/android/sdksandbox/tools/smali/util/AbstractListIterator;
.source "AbstractForwardSequentialList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;->listIterator(I)Ljava/util/ListIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private forwardIterator:Ljava/util/Iterator;

.field private index:I

.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;

.field final synthetic val$initialIndex:I

.field final synthetic val$initialIterator:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;ILjava/util/Iterator;)V
    .registers 4

    .line 65
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->this$0:Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->val$initialIndex:I

    iput-object p3, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->val$initialIterator:Ljava/util/Iterator;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/util/AbstractListIterator;-><init>()V

    add-int/lit8 p2, p2, -0x1

    .line 66
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    .line 67
    iput-object p3, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    return-void
.end method

.method private getForwardIterator()Ljava/util/Iterator;
    .registers 3

    .line 71
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    if-nez v0, :cond_17

    .line 73
    :try_start_4
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->this$0:Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;->-$$Nest$miterator(Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;
    :try_end_10
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_10} :catch_11

    goto :goto_17

    .line 75
    :catch_11
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    .line 78
    :cond_17
    :goto_17
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    return-object p0
.end method


# virtual methods
.method public hasNext()Z
    .registers 1

    .line 82
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->getForwardIterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasPrevious()Z
    .registers 1

    .line 86
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    if-ltz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .registers 3

    .line 90
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->getForwardIterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 91
    iget v1, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    return-object v0
.end method

.method public nextIndex()I
    .registers 1

    .line 96
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public previous()Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    .line 100
    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    .line 102
    :try_start_3
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->this$0:Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    invoke-static {v0, v1}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;->-$$Nest$miterator(Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3 .. :try_end_13} :catch_14

    return-object p0

    .line 104
    :catch_14
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public previousIndex()I
    .registers 1

    .line 109
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    return p0
.end method
