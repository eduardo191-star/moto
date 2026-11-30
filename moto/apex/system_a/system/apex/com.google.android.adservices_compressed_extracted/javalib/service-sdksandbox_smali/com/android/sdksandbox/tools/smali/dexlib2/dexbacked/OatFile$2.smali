.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;
.super Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getDexEntryNames()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)V
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/util/AbstractForwardSequentialList;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .registers 5

    .line 209
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;

    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile-IA;)V

    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2$1;

    invoke-direct {v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2$1;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;)V

    invoke-direct {v0, v1, v2}, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public size()I
    .registers 3

    .line 204
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile-IA;)V

    .line 205
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->getSize()I

    move-result p0

    return p0
.end method
