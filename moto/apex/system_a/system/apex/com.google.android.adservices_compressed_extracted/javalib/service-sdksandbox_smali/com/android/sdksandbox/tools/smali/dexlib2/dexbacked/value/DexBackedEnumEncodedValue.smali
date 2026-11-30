.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseEnumEncodedValue;
.source "DexBackedEnumEncodedValue.java"


# instance fields
.field public final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field private final fieldIndex:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V
    .registers 4

    .line 46
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseEnumEncodedValue;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    add-int/lit8 p3, p3, 0x1

    .line 48
    invoke-virtual {p2, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;->fieldIndex:I

    return-void
.end method


# virtual methods
.method public getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;
    .registers 3

    .line 52
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;->fieldIndex:I

    invoke-direct {v0, v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v0
.end method
