.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseFieldReference;
.source "DexBackedFieldReference.java"


# instance fields
.field public final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field private final fieldIndex:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V
    .registers 3

    .line 43
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 45
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->fieldIndex:I

    return-void
.end method


# virtual methods
.method public getDefiningClass()Ljava/lang/String;
    .registers 4

    .line 51
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 52
    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 53
    invoke-virtual {v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getFieldSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v2

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->fieldIndex:I

    invoke-virtual {v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p0

    .line 52
    invoke-virtual {v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    .line 51
    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 59
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 60
    invoke-virtual {v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getFieldSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v2

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->fieldIndex:I

    invoke-virtual {v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    .line 59
    invoke-virtual {v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .registers 4

    .line 66
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 67
    invoke-virtual {v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getFieldSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v2

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;->fieldIndex:I

    invoke-virtual {v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    .line 66
    invoke-virtual {v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
