.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
.source "DexBackedDexFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V
    .registers 2

    .line 319
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 319
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/lang/String;
    .registers 3

    .line 322
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->getOffset(I)I

    move-result p1

    .line 323
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->-$$Nest$fgetdexBuffer(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    .line 324
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->-$$Nest$fgetdataBuffer(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    move-result-object p0

    .line 325
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    .line 326
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOffset(I)I
    .registers 3

    if-ltz p1, :cond_12

    .line 345
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->size()I

    move-result v0

    if-ge p1, v0, :cond_12

    .line 349
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->-$$Nest$fgetstringStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr p0, p1

    return p0

    .line 346
    :cond_12
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 347
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid string index %d, not in [0, %d)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .registers 1

    .line 331
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->-$$Nest$fgetstringCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    return p0
.end method
