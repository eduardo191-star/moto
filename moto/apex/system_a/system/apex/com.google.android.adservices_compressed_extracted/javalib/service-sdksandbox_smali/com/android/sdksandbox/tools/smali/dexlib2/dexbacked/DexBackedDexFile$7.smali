.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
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

    .line 393
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;
    .registers 3

    .line 396
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 393
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;->get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;

    move-result-object p0

    return-object p0
.end method

.method public getOffset(I)I
    .registers 3

    if-ltz p1, :cond_12

    .line 406
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;->size()I

    move-result v0

    if-ge p1, v0, :cond_12

    .line 411
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->-$$Nest$fgetfieldStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    mul-int/lit8 p1, p1, 0x8

    add-int/2addr p0, p1

    return p0

    .line 407
    :cond_12
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 408
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid field index %d, not in [0, %d)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .registers 1

    .line 401
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->-$$Nest$fgetfieldCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    return p0
.end method
