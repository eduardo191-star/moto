.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodTypeEncodedValue;
.source "DexBackedMethodTypeEncodedValue.java"


# instance fields
.field public final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field private final methodProtoIndex:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V
    .registers 4

    .line 47
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseMethodTypeEncodedValue;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    add-int/lit8 p3, p3, 0x1

    .line 49
    invoke-virtual {p2, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;->methodProtoIndex:I

    return-void
.end method


# virtual methods
.method public getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;
    .registers 3

    .line 55
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;->methodProtoIndex:I

    invoke-direct {v0, v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v0
.end method
