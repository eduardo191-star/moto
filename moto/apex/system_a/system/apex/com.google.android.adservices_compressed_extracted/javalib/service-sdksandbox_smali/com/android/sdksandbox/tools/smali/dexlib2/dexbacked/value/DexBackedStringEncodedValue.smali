.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseStringEncodedValue;
.source "DexBackedStringEncodedValue.java"


# instance fields
.field public final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field private final stringIndex:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V
    .registers 4

    .line 45
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseStringEncodedValue;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    add-int/lit8 p3, p3, 0x1

    .line 47
    invoke-virtual {p2, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;->stringIndex:I

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;->stringIndex:I

    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
