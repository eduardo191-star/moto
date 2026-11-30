.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
.source "EncodedArrayItemIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EncodedArrayItemIteratorImpl"
.end annotation


# instance fields
.field private final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field private index:I

.field private final reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

.field private final size:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V
    .registers 4

    .line 69
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    .line 70
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 71
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    .line 72
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .registers 1

    .line 99
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    return p0
.end method

.method public getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;
    .registers 3

    .line 77
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    if-ge v0, v1, :cond_13

    add-int/lit8 v0, v0, 0x1

    .line 78
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    .line 79
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    invoke-static {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEncodedValue;->readFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    return-object p0

    :cond_13
    const/4 p0, 0x0

    return-object p0
.end method

.method public skipNext()V
    .registers 3

    .line 86
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    if-ge v0, v1, :cond_f

    add-int/lit8 v0, v0, 0x1

    .line 87
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    .line 88
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->reader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEncodedValue;->skipFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V

    :cond_f
    return-void
.end method
