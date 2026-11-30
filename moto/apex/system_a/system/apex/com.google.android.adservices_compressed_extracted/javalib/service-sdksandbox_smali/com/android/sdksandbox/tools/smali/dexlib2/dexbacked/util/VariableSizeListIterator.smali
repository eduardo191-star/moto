.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;
.super Ljava/lang/Object;
.source "VariableSizeListIterator.java"

# interfaces
.implements Ljava/util/ListIterator;


# instance fields
.field private index:I

.field private reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

.field protected final size:I

.field private final startOffset:I


# direct methods
.method protected constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V
    .registers 4

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-virtual {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    .line 49
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->startOffset:I

    .line 50
    iput p3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->size:I

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .registers 2

    .line 107
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public hasNext()Z
    .registers 2

    .line 68
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->size:I

    if-ge v0, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasPrevious()Z
    .registers 1

    .line 81
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    if-lez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .registers 4

    .line 73
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->size:I

    if-ge v0, v1, :cond_11

    .line 76
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    invoke-virtual {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 74
    :cond_11
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public nextIndex()I
    .registers 1

    .line 97
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    return p0
.end method

.method public previous()Ljava/lang/Object;
    .registers 5

    .line 86
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    add-int/lit8 v0, v0, -0x1

    .line 87
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->startOffset:I

    invoke-virtual {v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    const/4 v1, 0x0

    .line 88
    iput v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    .line 89
    :goto_e
    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    if-ge v1, v0, :cond_1c

    .line 90
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    invoke-virtual {p0, v2, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    goto :goto_e

    .line 92
    :cond_1c
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    invoke-virtual {p0, v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public previousIndex()I
    .registers 1

    .line 102
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method protected abstract readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
.end method

.method public remove()V
    .registers 1

    .line 105
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public set(Ljava/lang/Object;)V
    .registers 2

    .line 106
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
