.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/BaseAnnotationElement;
.source "DexBackedAnnotationElement.java"


# instance fields
.field private final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field public final nameIndex:I

.field public final value:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/BaseAnnotationElement;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 46
    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v0

    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;->nameIndex:I

    .line 47
    invoke-static {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEncodedValue;->readFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;->value:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;->nameIndex:I

    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;->value:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    return-object p0
.end method
