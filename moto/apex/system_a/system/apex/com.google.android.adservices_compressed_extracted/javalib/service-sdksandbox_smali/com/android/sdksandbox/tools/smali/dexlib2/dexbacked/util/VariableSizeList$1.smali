.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList$1;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;
.source "VariableSizeList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->listIterator(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V
    .registers 5

    .line 63
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList$1;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeListIterator;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;II)V

    return-void
.end method


# virtual methods
.method protected readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
    .registers 3

    .line 66
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList$1;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;

    invoke-virtual {p0, p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/VariableSizeList;->readNextItem(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
