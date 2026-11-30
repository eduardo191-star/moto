.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseTypeReference;
.source "DexBackedClassDef.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/TypeReference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;
    }
.end annotation


# instance fields
.field private final classDefOffset:I

.field public final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field private final directMethodCount:I

.field private directMethodsOffset:I

.field private final hiddenApiRestrictionsReader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;

.field private final instanceFieldCount:I

.field private instanceFieldsOffset:I

.field private final staticFieldCount:I

.field private final staticFieldsOffset:I

.field private final virtualMethodCount:I

.field private virtualMethodsOffset:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;II)V
    .registers 6

    .line 77
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseTypeReference;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->instanceFieldsOffset:I

    .line 65
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->directMethodsOffset:I

    .line 66
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->virtualMethodsOffset:I

    .line 78
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 79
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->classDefOffset:I

    .line 81
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    add-int/lit8 p2, p2, 0x18

    invoke-virtual {v1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p2

    if-nez p2, :cond_26

    const/4 p1, -0x1

    .line 83
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->staticFieldsOffset:I

    .line 84
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->staticFieldCount:I

    .line 85
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->instanceFieldCount:I

    .line 86
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->directMethodCount:I

    .line 87
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->virtualMethodCount:I

    goto :goto_4c

    .line 89
    :cond_26
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    move-result-object p1

    .line 90
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->staticFieldCount:I

    .line 91
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->instanceFieldCount:I

    .line 92
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->directMethodCount:I

    .line 93
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->virtualMethodCount:I

    .line 94
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->staticFieldsOffset:I

    :goto_4c
    if-eqz p3, :cond_56

    .line 98
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;

    invoke-direct {p1, p0, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;I)V

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->hiddenApiRestrictionsReader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;

    return-void

    :cond_56
    const/4 p1, 0x0

    .line 100
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->hiddenApiRestrictionsReader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;

    return-void
.end method


# virtual methods
.method public getType()Ljava/lang/String;
    .registers 3

    .line 107
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 108
    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->classDefOffset:I

    invoke-virtual {v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    .line 107
    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
