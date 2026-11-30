.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;
.super Ljava/lang/Object;
.source "VariableSizeIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field private index:I

.field private final reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

.field protected final size:I


# direct methods
.method protected constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V
    .registers 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-virtual {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    .line 48
    iput p3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->size:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 71
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->index:I

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->size:I

    if-ge v0, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .registers 4

    .line 76
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->index:I

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->size:I

    if-ge v0, v1, :cond_11

    .line 79
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->index:I

    invoke-virtual {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeIterator;->readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 77
    :cond_11
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method protected abstract readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
.end method

.method public remove()V
    .registers 1

    .line 82
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
