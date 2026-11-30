.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;
.super Ljava/util/AbstractSequentialList;
.source "VariableSizeList.java"


# instance fields
.field private final buffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

.field private final offset:I

.field private final size:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->buffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    .line 46
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->offset:I

    .line 47
    iput p3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->size:I

    return-void
.end method


# virtual methods
.method public listIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;
    .registers 2

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->listIterator(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;

    move-result-object p0

    return-object p0
.end method

.method public listIterator(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;
    .registers 6

    .line 63
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList$1;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->buffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->offset:I

    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->size:I

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList$1;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V

    const/4 p0, 0x0

    :goto_c
    if-ge p0, p1, :cond_14

    .line 70
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;->next()Ljava/lang/Object;

    add-int/lit8 p0, p0, 0x1

    goto :goto_c

    :cond_14
    return-object v0
.end method

.method public bridge synthetic listIterator()Ljava/util/ListIterator;
    .registers 1

    .line 39
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->listIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic listIterator(I)Ljava/util/ListIterator;
    .registers 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->listIterator(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;

    move-result-object p0

    return-object p0
.end method

.method protected abstract readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
.end method

.method public size()I
    .registers 1

    .line 58
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->size:I

    return p0
.end method
