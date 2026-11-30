.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue$1;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeSet;
.source "DexBackedAnnotationEncodedValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->getElements()Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V
    .registers 5

    .line 76
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue$1;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeSet;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V

    return-void
.end method


# virtual methods
.method protected readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;
    .registers 3

    .line 80
    new-instance p2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue$1;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p2, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-object p2
.end method

.method protected bridge synthetic readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
    .registers 3

    .line 76
    invoke-virtual {p0, p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue$1;->readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedAnnotationElement;

    move-result-object p0

    return-object p0
.end method
