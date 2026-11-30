.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;
.super Ljava/lang/Object;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "Symbol"
.end annotation


# instance fields
.field protected final offset:I

.field final synthetic this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;I)V
    .registers 3

    .line 487
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->offset:I

    return-void
.end method


# virtual methods
.method public getFileOffset()I
    .registers 9

    .line 496
    :try_start_0
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->this$1:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$mgetSections(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->getSectionIndex()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;
    :try_end_12
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_12} :catch_3d

    .line 501
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->getAddress()J

    move-result-wide v1

    .line 502
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->getOffset()I

    move-result v3

    .line 503
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->getSize()I

    move-result v0

    .line 505
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->getValue()J

    move-result-wide v4

    cmp-long v6, v4, v1

    if-ltz v6, :cond_35

    int-to-long v6, v0

    add-long/2addr v6, v1

    cmp-long v0, v4, v6

    if-gez v0, :cond_35

    int-to-long v3, v3

    .line 511
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->getValue()J

    move-result-wide v5

    sub-long/2addr v5, v1

    add-long/2addr v3, v5

    long-to-int p0, v3

    return p0

    .line 508
    :cond_35
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string v0, "symbol address lies outside it\'s associated section"

    invoke-direct {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 498
    :catch_3d
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string v0, "Section index for symbol is out of bounds"

    invoke-direct {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getSectionIndex()I
.end method

.method public abstract getValue()J
.end method
