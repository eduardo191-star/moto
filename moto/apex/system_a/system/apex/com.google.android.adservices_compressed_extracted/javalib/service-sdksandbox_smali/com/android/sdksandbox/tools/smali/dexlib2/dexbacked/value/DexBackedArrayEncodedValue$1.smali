.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue$1;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;
.source "DexBackedArrayEncodedValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;->getValue()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V
    .registers 5

    .line 70
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue$1;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V

    return-void
.end method


# virtual methods
.method protected readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;
    .registers 3

    .line 74
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue$1;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEncodedValue;->readFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
    .registers 3

    .line 70
    invoke-virtual {p0, p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue$1;->readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    return-object p0
.end method
