.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Symbol32"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;I)V
    .registers 3

    .line 518
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-direct {p0, p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 3

    .line 521
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->-$$Nest$fgetstringTable(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;

    move-result-object v0

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v1, v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->offset:I

    invoke-virtual {v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSectionIndex()I
    .registers 2

    .line 524
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->offset:I

    add-int/lit8 p0, p0, 0xe

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    return p0
.end method

.method public getValue()J
    .registers 3

    .line 522
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->offset:I

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method
