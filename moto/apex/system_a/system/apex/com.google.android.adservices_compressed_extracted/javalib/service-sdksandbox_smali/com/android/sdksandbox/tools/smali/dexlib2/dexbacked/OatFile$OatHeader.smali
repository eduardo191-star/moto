.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;
.super Ljava/lang/Object;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OatHeader"
.end annotation


# instance fields
.field private final headerOffset:I

.field private final keyValueStoreOffset:I

.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method static bridge synthetic -$$Nest$fgetheaderOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    return p0
.end method

.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;I)V
    .registers 3

    .line 255
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    .line 257
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0xaa

    if-lt p1, p2, :cond_14

    const/16 p1, 0x38

    .line 258
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    .line 259
    :cond_14
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0xa6

    if-lt p1, p2, :cond_21

    const/16 p1, 0x40

    .line 260
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    .line 261
    :cond_21
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0xa2

    if-lt p1, p2, :cond_2e

    const/16 p1, 0x44

    .line 262
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    .line 263
    :cond_2e
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0x7f

    if-lt p1, p2, :cond_3b

    const/16 p1, 0x4c

    .line 264
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    :cond_3b
    const/16 p1, 0x48

    .line 266
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void
.end method


# virtual methods
.method public getDexFileCount()I
    .registers 2

    .line 291
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/lit8 p0, p0, 0x14

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getDexListStart()I
    .registers 3

    .line 344
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result v0

    const/16 v1, 0x7f

    if-lt v0, v1, :cond_14

    .line 345
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    add-int/lit8 v1, v0, 0x18

    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    :goto_12
    add-int/2addr v0, p0

    return v0

    .line 347
    :cond_14
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getHeaderSize()I

    move-result p0

    goto :goto_12
.end method

.method public getHeaderSize()I
    .registers 3

    .line 303
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result v0

    const/16 v1, 0x38

    if-lt v0, v1, :cond_10

    .line 306
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getKeyValueStoreSize()I

    move-result p0

    add-int/2addr v0, p0

    return v0

    .line 304
    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unsupported oat version"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getKeyValueStoreSize()I
    .registers 3

    .line 295
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result v0

    const/16 v1, 0x38

    if-lt v0, v1, :cond_16

    .line 298
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    add-int/lit8 v0, v0, -0x4

    .line 299
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr p0, v0

    invoke-virtual {v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0

    .line 296
    :cond_16
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unsupported oat version"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getVersion()I
    .registers 4

    .line 287
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v1, v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/lit8 p0, p0, 0x4

    const/4 v2, 0x3

    invoke-direct {v0, v1, p0, v2}, Ljava/lang/String;-><init>([BII)V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public isValid()Z
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 271
    :goto_2
    invoke-static {}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$sfgetOAT_MAGIC()[B

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_1e

    .line 272
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v2, v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr v3, v1

    aget-byte v2, v2, v3

    invoke-static {}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$sfgetOAT_MAGIC()[B

    move-result-object v3

    aget-byte v3, v3, v1

    if-eq v2, v3, :cond_1b

    return v0

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1e
    const/4 v1, 0x4

    :goto_1f
    const/4 v2, 0x7

    if-ge v1, v2, :cond_3c

    .line 278
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v2, v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int v4, v3, v1

    aget-byte v4, v2, v4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_3b

    add-int/2addr v3, v1

    aget-byte v2, v2, v3

    const/16 v3, 0x39

    if-le v2, v3, :cond_38

    goto :goto_3b

    :cond_38
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_3b
    :goto_3b
    return v0

    .line 283
    :cond_3c
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v1, v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr p0, v2

    aget-byte p0, v1, p0

    if-nez p0, :cond_49

    const/4 p0, 0x1

    return p0

    :cond_49
    return v0
.end method
