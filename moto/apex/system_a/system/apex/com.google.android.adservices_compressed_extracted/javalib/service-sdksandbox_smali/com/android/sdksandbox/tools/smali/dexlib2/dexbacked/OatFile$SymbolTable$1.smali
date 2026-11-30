.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;
.super Ljava/util/AbstractList;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->getSymbols()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)V
    .registers 2

    .line 467
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;
    .registers 5

    if-ltz p1, :cond_3c

    .line 469
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->-$$Nest$fgetentryCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v0

    if-ge p1, v0, :cond_3c

    .line 472
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetis64bit(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 473
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol64;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->-$$Nest$fgetoffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v2

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->-$$Nest$fgetentrySize(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol64;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-object v0

    .line 475
    :cond_28
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->-$$Nest$fgetoffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v2

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->-$$Nest$fgetentrySize(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-object v0

    .line 470
    :cond_3c
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 467
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 480
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->-$$Nest$fgetentryCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    return p0
.end method
