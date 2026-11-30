.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;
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

    .line 531
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;
    .registers 3

    .line 534
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 531
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;->get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;

    move-result-object p0

    return-object p0
.end method

.method public getOffset(I)I
    .registers 5

    .line 548
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;

    move-result-object v0

    if-ltz p1, :cond_17

    .line 549
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;->size()I

    move-result v2

    if-ge p1, v2, :cond_17

    .line 553
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;->getOffset()I

    move-result p0

    mul-int/2addr p1, v1

    add-int/2addr p0, p1

    return p0

    .line 550
    :cond_17
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 551
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid method handle index %d, not in [0, %d)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .registers 2

    .line 539
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;

    move-result-object p0

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 543
    :cond_c
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;->getItemCount()I

    move-result p0

    return p0
.end method
