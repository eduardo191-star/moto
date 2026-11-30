.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;
.source "DexBackedMethodProtoReference.java"


# instance fields
.field public final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field private final protoIndex:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V
    .registers 3

    .line 48
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 50
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->protoIndex:I

    return-void
.end method


# virtual methods
.method public getParameterTypes()Ljava/util/List;
    .registers 4

    .line 56
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getProtoSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v1

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->protoIndex:I

    invoke-virtual {v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    if-lez v0, :cond_2c

    .line 59
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x4

    .line 62
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;

    invoke-direct {v2, p0, v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;II)V

    return-object v2

    .line 71
    :cond_2c
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .registers 4

    .line 77
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 78
    invoke-virtual {v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getProtoSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v2

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->protoIndex:I

    invoke-virtual {v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    .line 77
    invoke-virtual {v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
