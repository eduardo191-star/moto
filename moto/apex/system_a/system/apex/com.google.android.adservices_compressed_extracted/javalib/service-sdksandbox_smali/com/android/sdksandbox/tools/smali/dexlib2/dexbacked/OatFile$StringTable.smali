.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;
.super Ljava/lang/Object;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StringTable"
.end annotation


# instance fields
.field private final offset:I

.field private final size:I

.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;)V
    .registers 4

    .line 542
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 543
    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->getOffset()I

    move-result v0

    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->offset:I

    .line 544
    invoke-virtual {p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->getSize()I

    move-result p2

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->size:I

    add-int/2addr v0, p2

    .line 546
    iget-object p0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    array-length p0, p0

    if-gt v0, p0, :cond_18

    return-void

    .line 547
    :cond_18
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string p1, "String table extends past end of file"

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getString(I)Ljava/lang/String;
    .registers 5

    .line 553
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->size:I

    if-ge p1, v0, :cond_2f

    .line 557
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->offset:I

    add-int/2addr v0, p1

    move p1, v0

    .line 559
    :goto_8
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v1, v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    aget-byte v2, v1, p1

    if-eqz v2, :cond_22

    add-int/lit8 p1, p1, 0x1

    .line 561
    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->offset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;->size:I

    add-int/2addr v1, v2

    if-ge p1, v1, :cond_1a

    goto :goto_8

    .line 562
    :cond_1a
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string p1, "String extends past end of string table"

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 566
    :cond_22
    new-instance p0, Ljava/lang/String;

    sub-int/2addr p1, v0

    const-string v2, "US-ASCII"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {p0, v1, v0, p1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p0

    .line 554
    :cond_2f
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string p1, "String index is out of bounds"

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
