.class Ljava/util/zip/ZipFile$Source;
.super Ljava/lang/Object;
.source "ZipFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/zip/ZipFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Source"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/zip/ZipFile$Source$Key;,
        Ljava/util/zip/ZipFile$Source$End;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist BUF_SIZE:I = 0x2000

.field private static final blacklist EMPTY_META_VERSIONS:[I

.field private static final blacklist META_INF_LEN:I = 0x9

.field private static final blacklist ZIP_ENDCHAIN:I = -0x1

.field private static final blacklist builtInFS:Ljava/nio/file/FileSystem;

.field private static final blacklist files:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/util/zip/ZipFile$Source$Key;",
            "Ljava/util/zip/ZipFile$Source;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist cen:Ljava/nio/DirectByteBuffer;

.field private blacklist cenlen:I

.field private blacklist cenpos:J

.field private blacklist comment:[B

.field private blacklist entries:[I

.field private final blacklist key:Ljava/util/zip/ZipFile$Source$Key;

.field private blacklist locpos:J

.field private blacklist manifestNum:I

.field private blacklist manifestPos:I

.field private blacklist metaVersions:[I

.field private blacklist refs:I

.field private blacklist signatureMetaNames:[I

.field private final blacklist startsWithLoc:Z

.field private blacklist table:[I

.field private blacklist tablelen:I

.field private blacklist total:I

.field private final blacklist zc:Ljava/util/zip/ZipCoder;
    .annotation runtime Ljdk/internal/vm/annotation/Stable;
    .end annotation
.end field

.field private blacklist zfile:Ljava/io/RandomAccessFile;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetcen(Ljava/util/zip/ZipFile$Source;)Ljava/nio/DirectByteBuffer;
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetcomment(Ljava/util/zip/ZipFile$Source;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/util/zip/ZipFile$Source;->comment:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetlocpos(Ljava/util/zip/ZipFile$Source;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Ljava/util/zip/ZipFile$Source;->locpos:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmanifestNum(Ljava/util/zip/ZipFile$Source;)I
    .registers 1

    .line 0
    iget p0, p0, Ljava/util/zip/ZipFile$Source;->manifestNum:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmanifestPos(Ljava/util/zip/ZipFile$Source;)I
    .registers 1

    .line 0
    iget p0, p0, Ljava/util/zip/ZipFile$Source;->manifestPos:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmetaVersions(Ljava/util/zip/ZipFile$Source;)[I
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/util/zip/ZipFile$Source;->metaVersions:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetsignatureMetaNames(Ljava/util/zip/ZipFile$Source;)[I
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/util/zip/ZipFile$Source;->signatureMetaNames:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetstartsWithLoc(Ljava/util/zip/ZipFile$Source;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Ljava/util/zip/ZipFile$Source;->startsWithLoc:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgettotal(Ljava/util/zip/ZipFile$Source;)I
    .registers 1

    .line 0
    iget p0, p0, Ljava/util/zip/ZipFile$Source;->total:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetzc(Ljava/util/zip/ZipFile$Source;)Ljava/util/zip/ZipCoder;
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetEntryPos(Ljava/util/zip/ZipFile$Source;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/zip/ZipFile$Source;->getEntryPos(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetEntryPos(Ljava/util/zip/ZipFile$Source;Ljava/lang/String;Z)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Ljava/util/zip/ZipFile$Source;->getEntryPos(Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mreadAt(Ljava/util/zip/ZipFile$Source;[BIIJ)I
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Ljava/util/zip/ZipFile$Source;->readAt([BIIJ)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mreadFullyAt(Ljava/util/zip/ZipFile$Source;[BIIJ)I
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mzipCoderForPos(Ljava/util/zip/ZipFile$Source;I)Ljava/util/zip/ZipCoder;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/zip/ZipFile$Source;->zipCoderForPos(I)Ljava/util/zip/ZipCoder;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1268
    nop

    .line 1275
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Ljava/util/zip/ZipFile$Source;->EMPTY_META_VERSIONS:[I

    .line 1562
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    .line 1570
    invoke-static {}, Ljava/nio/file/FileSystems;->getDefault()Ljava/nio/file/FileSystem;

    move-result-object v0

    sput-object v0, Ljava/util/zip/ZipFile$Source;->builtInFS:Ljava/nio/file/FileSystem;

    .line 1567
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/zip/ZipFile$Source$Key;ZLjava/util/zip/ZipCoder;)V
    .registers 13
    .param p1, "key"    # Ljava/util/zip/ZipFile$Source$Key;
    .param p2, "toDelete"    # Z
    .param p3, "zc"    # Ljava/util/zip/ZipCoder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1622
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1280
    const/4 v0, 0x1

    iput v0, p0, Ljava/util/zip/ZipFile$Source;->refs:I

    .line 1289
    const/4 v1, -0x1

    iput v1, p0, Ljava/util/zip/ZipFile$Source;->manifestPos:I

    .line 1290
    const/4 v2, 0x0

    iput v2, p0, Ljava/util/zip/ZipFile$Source;->manifestNum:I

    .line 1623
    iput-object p3, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    .line 1624
    iput-object p1, p0, Ljava/util/zip/ZipFile$Source;->key:Ljava/util/zip/ZipFile$Source$Key;

    .line 1625
    const-string v3, "r"

    if-eqz p2, :cond_23

    .line 1637
    new-instance v4, Ljava/io/RandomAccessFile;

    iget-object v5, p1, Ljava/util/zip/ZipFile$Source$Key;->file:Ljava/io/File;

    invoke-direct {v4, v5, v3, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;Z)V

    iput-object v4, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    .line 1638
    iget-object v3, p1, Ljava/util/zip/ZipFile$Source$Key;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_2c

    .line 1643
    :cond_23
    new-instance v4, Ljava/io/RandomAccessFile;

    iget-object v5, p1, Ljava/util/zip/ZipFile$Source$Key;->file:Ljava/io/File;

    invoke-direct {v4, v5, v3, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;Z)V

    iput-object v4, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    .line 1646
    :goto_2c
    const/4 v3, 0x0

    :try_start_2d
    invoke-direct {p0, v3, v1}, Ljava/util/zip/ZipFile$Source;->initCEN([BI)V

    .line 1647
    const/4 v1, 0x4

    new-array v1, v1, [B
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_33} :catch_76

    move-object v4, v1

    .line 1648
    .local v4, "buf":[B
    const/4 v6, 0x4

    const-wide/16 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p0

    :try_start_39
    invoke-direct/range {v3 .. v8}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    .line 1651
    invoke-static {v4}, Ljava/util/zip/ZipUtils;->LOCSIG([B)J

    move-result-wide v5

    .line 1652
    .local v5, "locsig":J
    const-wide/32 v7, 0x4034b50

    cmp-long v1, v5, v7

    if-nez v1, :cond_48

    goto :goto_49

    :cond_48
    move v0, v2

    :goto_49
    iput-boolean v0, v3, Ljava/util/zip/ZipFile$Source;->startsWithLoc:Z

    .line 1655
    cmp-long v0, v5, v7

    if-eqz v0, :cond_56

    const-wide/32 v0, 0x6054b50

    cmp-long v0, v5, v0

    if-nez v0, :cond_57

    :cond_56
    goto :goto_74

    .line 1656
    :cond_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Entry at offset zero has invalid LFH signature "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1657
    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1658
    .local v0, "msg":Ljava/lang/String;
    new-instance v1, Ljava/util/zip/ZipException;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Ljava/util/zip/ZipFile$Source;
    .end local p1    # "key":Ljava/util/zip/ZipFile$Source$Key;
    .end local p2    # "toDelete":Z
    .end local p3    # "zc":Ljava/util/zip/ZipCoder;
    throw v1
    :try_end_72
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_72} :catch_72

    .line 1661
    .end local v0    # "msg":Ljava/lang/String;
    .end local v4    # "buf":[B
    .end local v5    # "locsig":J
    .restart local p0    # "this":Ljava/util/zip/ZipFile$Source;
    .restart local p1    # "key":Ljava/util/zip/ZipFile$Source$Key;
    .restart local p2    # "toDelete":Z
    .restart local p3    # "zc":Ljava/util/zip/ZipCoder;
    :catch_72
    move-exception v0

    goto :goto_78

    .line 1666
    :goto_74
    nop

    .line 1667
    return-void

    .line 1661
    :catch_76
    move-exception v0

    move-object v3, p0

    :goto_78
    move-object v1, v0

    .line 1663
    .local v1, "x":Ljava/io/IOException;
    :try_start_79
    iget-object v0, v3, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7e
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_7e} :catch_7f

    .line 1664
    :goto_7e
    goto :goto_81

    :catch_7f
    move-exception v0

    goto :goto_7e

    .line 1665
    :goto_81
    throw v1
.end method

.method private blacklist checkAndAddEntry([BII)I
    .registers 15
    .param p1, "cen"    # [B
    .param p2, "pos"    # I
    .param p3, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/ZipException;
        }
    .end annotation

    .line 1324
    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENSIG([BI)J

    move-result-wide v0

    const-wide/32 v2, 0x2014b50    # 1.6619997E-316

    cmp-long v0, v0, v2

    if-eqz v0, :cond_10

    .line 1325
    const-string v0, "invalid CEN header (bad signature)"

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1327
    :cond_10
    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENHOW([BI)I

    move-result v0

    .line 1328
    .local v0, "method":I
    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENFLG([BI)I

    move-result v1

    .line 1329
    .local v1, "flag":I
    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_21

    .line 1330
    const-string v2, "invalid CEN header (encrypted entry)"

    invoke-static {v2}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1332
    :cond_21
    if-eqz v0, :cond_40

    const/16 v2, 0x8

    if-eq v0, v2, :cond_40

    .line 1333
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invalid CEN header (bad compression method: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1335
    :cond_40
    add-int/lit8 v2, p2, 0x2e

    .line 1336
    .local v2, "entryPos":I
    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENNAM([BI)I

    move-result v3

    .line 1337
    .local v3, "nlen":I
    add-int v4, v2, v3

    array-length v5, p1

    add-int/lit8 v5, v5, -0x16

    if-le v4, v5, :cond_52

    .line 1338
    const-string v4, "invalid CEN header (bad header size)"

    invoke-static {v4}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1341
    :cond_52
    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENEXT([BI)I

    move-result v4

    .line 1342
    .local v4, "elen":I
    nop

    .line 1351
    :try_start_57
    invoke-direct {p0, p1, p2}, Ljava/util/zip/ZipFile$Source;->zipCoderForPos([BI)Ljava/util/zip/ZipCoder;

    move-result-object v5

    .line 1352
    .local v5, "zcp":Ljava/util/zip/ZipCoder;
    invoke-virtual {v5, p1, v2, v3}, Ljava/util/zip/ZipCoder;->checkedHash([BII)I

    move-result v6

    .line 1353
    .local v6, "hash":I
    const v7, 0x7fffffff

    and-int/2addr v7, v6

    iget v8, p0, Ljava/util/zip/ZipFile$Source;->tablelen:I

    rem-int/2addr v7, v8

    .line 1354
    .local v7, "hsh":I
    iget-object v8, p0, Ljava/util/zip/ZipFile$Source;->table:[I

    aget v8, v8, v7

    .line 1355
    .local v8, "next":I
    iget-object v9, p0, Ljava/util/zip/ZipFile$Source;->table:[I

    aput p3, v9, v7

    .line 1357
    iget-object v9, p0, Ljava/util/zip/ZipFile$Source;->entries:[I
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_70} :catch_84

    add-int/lit8 v10, p3, 0x1

    .end local p3    # "index":I
    .local v10, "index":I
    :try_start_72
    aput v6, v9, p3

    .line 1358
    iget-object p3, p0, Ljava/util/zip/ZipFile$Source;->entries:[I
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_76} :catch_81

    add-int/lit8 v9, v10, 0x1

    .end local v10    # "index":I
    .local v9, "index":I
    :try_start_78
    aput v8, p3, v10

    .line 1359
    iget-object p3, p0, Ljava/util/zip/ZipFile$Source;->entries:[I

    aput p2, p3, v9
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_7e} :catch_7f

    .line 1362
    .end local v5    # "zcp":Ljava/util/zip/ZipCoder;
    .end local v6    # "hash":I
    .end local v7    # "hsh":I
    .end local v8    # "next":I
    goto :goto_8c

    .line 1360
    :catch_7f
    move-exception p3

    goto :goto_87

    .end local v9    # "index":I
    .restart local v10    # "index":I
    :catch_81
    move-exception p3

    move v9, v10

    goto :goto_87

    .end local v10    # "index":I
    .restart local p3    # "index":I
    :catch_84
    move-exception v5

    move v9, p3

    move-object p3, v5

    .line 1361
    .restart local v9    # "index":I
    .local p3, "e":Ljava/lang/Exception;
    :goto_87
    const-string v5, "invalid CEN header (bad entry name)"

    invoke-static {v5}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1363
    .end local p3    # "e":Ljava/lang/Exception;
    :goto_8c
    return v3
.end method

.method private blacklist checkExtraFields(III)V
    .registers 15
    .param p1, "cenPos"    # I
    .param p2, "startingOffset"    # I
    .param p3, "extraFieldLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/ZipException;
        }
    .end annotation

    .line 1377
    const v0, 0xffff

    if-le p3, v0, :cond_a

    .line 1378
    const-string v0, "invalid extra field length"

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1381
    :cond_a
    add-int v0, p2, p3

    .line 1384
    .local v0, "extraEndOffset":I
    iget-object v1, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v1

    if-le v0, v1, :cond_19

    .line 1385
    const-string v1, "Invalid CEN header (extra data field size too long)"

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1387
    :cond_19
    move v1, p2

    .line 1391
    .local v1, "currentOffset":I
    :goto_1a
    add-int/lit8 v2, v1, 0x4

    if-gt v2, v0, :cond_5e

    .line 1392
    iget-object v2, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-static {v2, v1}, Ljava/util/zip/ZipUtils;->get16(Ljava/nio/DirectByteBuffer;I)I

    move-result v2

    .line 1393
    .local v2, "tag":I
    add-int/lit8 v1, v1, 0x2

    .line 1395
    iget-object v3, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-static {v3, v1}, Ljava/util/zip/ZipUtils;->get16(Ljava/nio/DirectByteBuffer;I)I

    move-result v6

    .line 1396
    .local v6, "tagBlockSize":I
    add-int/lit8 v5, v1, 0x2

    .line 1397
    .end local v1    # "currentOffset":I
    .local v5, "currentOffset":I
    add-int v1, v5, v6

    .line 1401
    .local v1, "tagBlockEndingOffset":I
    if-le v1, v0, :cond_48

    .line 1402
    nop

    .line 1405
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 1402
    const-string v4, "Invalid CEN header (invalid extra data field size for tag: 0x%04x at %d)"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1408
    :cond_48
    const/4 v3, 0x1

    if-ne v2, v3, :cond_5b

    .line 1410
    iget-object v3, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-static {v3, p1}, Ljava/util/zip/ZipUtils;->CENSIZ(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v7

    .line 1412
    .local v7, "csize":J
    iget-object v3, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-static {v3, p1}, Ljava/util/zip/ZipUtils;->CENLEN(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v9

    .line 1414
    .local v9, "size":J
    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Ljava/util/zip/ZipFile$Source;->checkZip64ExtraFieldValues(IIJJ)V

    .line 1417
    .end local v7    # "csize":J
    .end local v9    # "size":J
    :cond_5b
    add-int v1, v5, v6

    .line 1418
    .end local v2    # "tag":I
    .end local v5    # "currentOffset":I
    .end local v6    # "tagBlockSize":I
    .local v1, "currentOffset":I
    goto :goto_1a

    .line 1419
    :cond_5e
    return-void
.end method

.method private blacklist checkZip64ExtraFieldValues(IIJJ)V
    .registers 15
    .param p1, "off"    # I
    .param p2, "blockSize"    # I
    .param p3, "csize"    # J
    .param p5, "size"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/ZipException;
        }
    .end annotation

    .line 1438
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    .line 1442
    .local v0, "cen":Ljava/nio/DirectByteBuffer;
    const-string v1, "Invalid CEN header (invalid zip64 extra data field size)"

    const-wide v2, 0xffffffffL

    if-nez p2, :cond_17

    .line 1443
    cmp-long v4, p3, v2

    if-eqz v4, :cond_13

    cmp-long v2, p5, v2

    if-nez v2, :cond_16

    .line 1444
    :cond_13
    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1447
    :cond_16
    return-void

    .line 1451
    :cond_17
    invoke-static {p2}, Ljava/util/zip/ZipFile$Source;->isZip64ExtBlockSizeValid(I)Z

    move-result v4

    if-nez v4, :cond_20

    .line 1452
    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1458
    :cond_20
    cmp-long v1, p5, v2

    const-wide/16 v4, 0x0

    if-nez v1, :cond_33

    .line 1459
    invoke-static {v0, p1}, Ljava/util/zip/ZipUtils;->get64(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v6

    cmp-long v1, v6, v4

    if-gez v1, :cond_33

    .line 1460
    const-string v1, "Invalid zip64 extra block size value"

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1464
    :cond_33
    cmp-long v1, p3, v2

    if-nez v1, :cond_4a

    const/16 v1, 0x10

    if-lt p2, v1, :cond_4a

    .line 1465
    add-int/lit8 v1, p1, 0x8

    invoke-static {v0, v1}, Ljava/util/zip/ZipUtils;->get64(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v1

    cmp-long v1, v1, v4

    if-gez v1, :cond_4a

    .line 1466
    const-string v1, "Invalid zip64 extra block compressed size value"

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1469
    :cond_4a
    return-void
.end method

.method private blacklist close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1670
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 1671
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    .line 1672
    iget-object v1, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    if-eqz v1, :cond_19

    .line 1673
    iget-object v1, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-virtual {v1}, Ljava/nio/DirectByteBuffer;->cleaner()Lsun/misc/Cleaner;

    move-result-object v1

    .line 1674
    .local v1, "cleaner":Lsun/misc/Cleaner;
    if-eqz v1, :cond_17

    .line 1675
    invoke-virtual {v1}, Lsun/misc/Cleaner;->clean()V

    .line 1677
    :cond_17
    iput-object v0, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    .line 1679
    .end local v1    # "cleaner":Lsun/misc/Cleaner;
    :cond_19
    iput-object v0, p0, Ljava/util/zip/ZipFile$Source;->entries:[I

    .line 1680
    iput-object v0, p0, Ljava/util/zip/ZipFile$Source;->table:[I

    .line 1681
    const/4 v1, -0x1

    iput v1, p0, Ljava/util/zip/ZipFile$Source;->manifestPos:I

    .line 1682
    const/4 v1, 0x0

    iput v1, p0, Ljava/util/zip/ZipFile$Source;->manifestNum:I

    .line 1683
    iput-object v0, p0, Ljava/util/zip/ZipFile$Source;->signatureMetaNames:[I

    .line 1684
    sget-object v0, Ljava/util/zip/ZipFile$Source;->EMPTY_META_VERSIONS:[I

    iput-object v0, p0, Ljava/util/zip/ZipFile$Source;->metaVersions:[I

    .line 1685
    return-void
.end method

.method private static blacklist countCENHeaders([BI)I
    .registers 6
    .param p0, "cen"    # [B
    .param p1, "size"    # I

    .line 2195
    const/4 v0, 0x0

    .line 2196
    .local v0, "count":I
    const/4 v1, 0x0

    .line 2197
    .local v1, "p":I
    :goto_2
    add-int/lit8 v2, v1, 0x2e

    if-gt v2, p1, :cond_1a

    .line 2199
    add-int/lit8 v0, v0, 0x1

    .line 2198
    invoke-static {p0, v1}, Ljava/util/zip/ZipUtils;->CENNAM([BI)I

    move-result v2

    add-int/lit8 v2, v2, 0x2e

    invoke-static {p0, v1}, Ljava/util/zip/ZipUtils;->CENEXT([BI)I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {p0, v1}, Ljava/util/zip/ZipUtils;->CENCOM([BI)I

    move-result v3

    add-int/2addr v2, v3

    add-int/2addr v1, v2

    goto :goto_2

    .line 2197
    :cond_1a
    nop

    .line 2200
    .end local v1    # "p":I
    return v0
.end method

.method private blacklist findEND()Ljava/util/zip/ZipFile$Source$End;
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1728
    move-object/from16 v1, p0

    iget-object v0, v1, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v7

    .line 1729
    .local v7, "ziplen":J
    const-wide/16 v9, 0x0

    cmp-long v0, v7, v9

    if-gtz v0, :cond_13

    .line 1730
    const-string v0, "zip file is empty"

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1731
    :cond_13
    new-instance v0, Ljava/util/zip/ZipFile$Source$End;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/util/zip/ZipFile$Source$End;-><init>(Ljava/util/zip/ZipFile-IA;)V

    move-object v11, v0

    .line 1732
    .local v11, "end":Ljava/util/zip/ZipFile$Source$End;
    const/16 v0, 0x80

    new-array v2, v0, [B

    .line 1733
    .local v2, "buf":[B
    const-wide/32 v3, 0x10015

    sub-long v5, v7, v3

    cmp-long v0, v5, v9

    if-lez v0, :cond_2a

    sub-long v3, v7, v3

    goto :goto_2b

    :cond_2a
    move-wide v3, v9

    :goto_2b
    move-wide v12, v3

    .line 1734
    .local v12, "minHDR":J
    array-length v0, v2

    add-int/lit8 v0, v0, -0x16

    int-to-long v3, v0

    sub-long v14, v12, v3

    .line 1735
    .local v14, "minPos":J
    array-length v0, v2

    int-to-long v3, v0

    sub-long v3, v7, v3

    .local v3, "pos":J
    :goto_36
    cmp-long v0, v3, v14

    const-string v5, "zip END header not found"

    if-ltz v0, :cond_223

    .line 1736
    const/4 v0, 0x0

    .line 1737
    .local v0, "off":I
    cmp-long v6, v3, v9

    if-gez v6, :cond_4b

    .line 1739
    move-wide/from16 v16, v9

    neg-long v9, v3

    long-to-int v0, v9

    .line 1740
    const/4 v6, 0x0

    invoke-static {v2, v6, v0, v6}, Ljava/util/Arrays;->fill([BIIB)V

    move v6, v0

    goto :goto_4e

    .line 1737
    :cond_4b
    move-wide/from16 v16, v9

    move v6, v0

    .line 1742
    .end local v0    # "off":I
    .local v6, "off":I
    :goto_4e
    array-length v0, v2

    sub-int v9, v0, v6

    .line 1743
    .local v9, "len":I
    int-to-long v0, v6

    add-long/2addr v0, v3

    move-wide/from16 v30, v3

    move v4, v9

    move-wide/from16 v9, v30

    move v3, v6

    move-wide/from16 v30, v0

    move-object/from16 v1, p0

    move-object v0, v5

    move-wide/from16 v5, v30

    .end local v6    # "off":I
    .local v3, "off":I
    .local v4, "len":I
    .local v9, "pos":J
    invoke-direct/range {v1 .. v6}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    move-result v5

    move-object v1, v2

    move/from16 v18, v3

    move v2, v4

    .end local v3    # "off":I
    .end local v4    # "len":I
    .local v1, "buf":[B
    .local v2, "len":I
    .local v18, "off":I
    if-eq v5, v2, :cond_6d

    .line 1744
    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1747
    :cond_6d
    array-length v0, v1

    add-int/lit8 v0, v0, -0x16

    move v3, v0

    .local v3, "i":I
    :goto_71
    if-ltz v3, :cond_20d

    .line 1748
    add-int/lit8 v0, v3, 0x0

    aget-byte v0, v1, v0

    const/16 v4, 0x50

    if-ne v0, v4, :cond_1fd

    add-int/lit8 v0, v3, 0x1

    aget-byte v0, v1, v0

    const/16 v4, 0x4b

    if-ne v0, v4, :cond_1fd

    add-int/lit8 v0, v3, 0x2

    aget-byte v0, v1, v0

    const/4 v4, 0x5

    if-ne v0, v4, :cond_1fd

    add-int/lit8 v0, v3, 0x3

    aget-byte v0, v1, v0

    const/4 v4, 0x6

    if-ne v0, v4, :cond_1fd

    .line 1753
    add-int/lit8 v0, v3, 0x16

    invoke-static {v1, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v19

    .line 1754
    .local v19, "endbuf":[B
    invoke-static/range {v19 .. v19}, Ljava/util/zip/ZipUtils;->ENDTOT([B)I

    move-result v0

    iput v0, v11, Ljava/util/zip/ZipFile$Source$End;->centot:I

    .line 1755
    invoke-static/range {v19 .. v19}, Ljava/util/zip/ZipUtils;->ENDSIZ([B)J

    move-result-wide v4

    iput-wide v4, v11, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    .line 1756
    invoke-static/range {v19 .. v19}, Ljava/util/zip/ZipUtils;->ENDOFF([B)J

    move-result-wide v4

    iput-wide v4, v11, Ljava/util/zip/ZipFile$Source$End;->cenoff:J

    .line 1757
    int-to-long v4, v3

    add-long/2addr v4, v9

    iput-wide v4, v11, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    .line 1758
    invoke-static/range {v19 .. v19}, Ljava/util/zip/ZipUtils;->ENDCOM([B)I

    move-result v4

    .line 1759
    .local v4, "comlen":I
    iget-wide v5, v11, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    const-wide/16 v20, 0x16

    add-long v5, v5, v20

    move-object/from16 v22, v1

    .end local v1    # "buf":[B
    .local v22, "buf":[B
    int-to-long v0, v4

    add-long/2addr v5, v0

    cmp-long v0, v5, v7

    if-eqz v0, :cond_12b

    .line 1765
    const/4 v0, 0x4

    move v1, v2

    .end local v2    # "len":I
    .local v1, "len":I
    new-array v2, v0, [B

    .line 1766
    .local v2, "sbuf":[B
    iget-wide v5, v11, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    move/from16 v24, v1

    .end local v1    # "len":I
    .local v24, "len":I
    iget-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    sub-long/2addr v5, v0

    .line 1767
    .local v5, "cenpos":J
    iget-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->cenoff:J

    sub-long v25, v5, v0

    .line 1768
    .local v25, "locpos":J
    cmp-long v0, v5, v16

    if-ltz v0, :cond_11c

    cmp-long v0, v25, v16

    if-ltz v0, :cond_11c

    move v1, v4

    .end local v4    # "comlen":I
    .local v1, "comlen":I
    array-length v4, v2

    .line 1770
    move/from16 v27, v3

    .end local v3    # "i":I
    .local v27, "i":I
    const/4 v3, 0x0

    move-wide/from16 v28, v7

    move-object/from16 v7, v22

    move v8, v1

    move-object/from16 v1, p0

    .end local v1    # "comlen":I
    .end local v22    # "buf":[B
    .local v7, "buf":[B
    .local v8, "comlen":I
    .local v28, "ziplen":J
    invoke-direct/range {v1 .. v6}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    move-result v0

    move-wide/from16 v22, v5

    const/4 v1, 0x4

    .end local v5    # "cenpos":J
    .local v22, "cenpos":J
    if-ne v0, v1, :cond_116

    .line 1771
    invoke-static {v2}, Ljava/util/zip/ZipUtils;->GETSIG([B)J

    move-result-wide v3

    const-wide/32 v5, 0x2014b50    # 1.6619997E-316

    cmp-long v0, v3, v5

    if-nez v0, :cond_110

    array-length v4, v2

    .line 1772
    const/4 v3, 0x0

    move v0, v1

    move-wide/from16 v5, v25

    move-object/from16 v1, p0

    .end local v25    # "locpos":J
    .local v5, "locpos":J
    invoke-direct/range {v1 .. v6}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    move-result v3

    if-ne v3, v0, :cond_204

    .line 1773
    invoke-static {v2}, Ljava/util/zip/ZipUtils;->GETSIG([B)J

    move-result-wide v3

    const-wide/32 v25, 0x4034b50

    cmp-long v0, v3, v25

    if-eqz v0, :cond_136

    .line 1774
    goto/16 :goto_204

    .line 1771
    .end local v5    # "locpos":J
    .restart local v25    # "locpos":J
    :cond_110
    move-object/from16 v1, p0

    move-wide/from16 v5, v25

    .end local v25    # "locpos":J
    .restart local v5    # "locpos":J
    goto/16 :goto_204

    .line 1770
    .end local v5    # "locpos":J
    .restart local v25    # "locpos":J
    :cond_116
    move-object/from16 v1, p0

    move-wide/from16 v5, v25

    .end local v25    # "locpos":J
    .restart local v5    # "locpos":J
    goto/16 :goto_204

    .line 1768
    .end local v8    # "comlen":I
    .end local v27    # "i":I
    .end local v28    # "ziplen":J
    .restart local v3    # "i":I
    .restart local v4    # "comlen":I
    .local v5, "cenpos":J
    .local v7, "ziplen":J
    .local v22, "buf":[B
    .restart local v25    # "locpos":J
    :cond_11c
    move-object/from16 v1, p0

    move/from16 v27, v3

    move-wide/from16 v28, v7

    move-object/from16 v7, v22

    move v8, v4

    move-wide/from16 v22, v5

    move-wide/from16 v5, v25

    .end local v3    # "i":I
    .end local v4    # "comlen":I
    .end local v25    # "locpos":J
    .local v5, "locpos":J
    .local v7, "buf":[B
    .restart local v8    # "comlen":I
    .local v22, "cenpos":J
    .restart local v27    # "i":I
    .restart local v28    # "ziplen":J
    goto/16 :goto_204

    .line 1759
    .end local v5    # "locpos":J
    .end local v8    # "comlen":I
    .end local v24    # "len":I
    .end local v27    # "i":I
    .end local v28    # "ziplen":J
    .local v2, "len":I
    .restart local v3    # "i":I
    .restart local v4    # "comlen":I
    .local v7, "ziplen":J
    .local v22, "buf":[B
    :cond_12b
    move-object/from16 v1, p0

    move/from16 v24, v2

    move/from16 v27, v3

    move-wide/from16 v28, v7

    move-object/from16 v7, v22

    move v8, v4

    .line 1777
    .end local v2    # "len":I
    .end local v3    # "i":I
    .end local v4    # "comlen":I
    .end local v22    # "buf":[B
    .local v7, "buf":[B
    .restart local v8    # "comlen":I
    .restart local v24    # "len":I
    .restart local v27    # "i":I
    .restart local v28    # "ziplen":J
    :cond_136
    if-lez v8, :cond_14f

    .line 1778
    new-array v0, v8, [B

    iput-object v0, v1, Ljava/util/zip/ZipFile$Source;->comment:[B

    .line 1779
    iget-object v2, v1, Ljava/util/zip/ZipFile$Source;->comment:[B

    iget-wide v3, v11, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    add-long v5, v3, v20

    const/4 v3, 0x0

    move v4, v8

    .end local v8    # "comlen":I
    .restart local v4    # "comlen":I
    invoke-direct/range {v1 .. v6}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    move-result v0

    .end local v4    # "comlen":I
    .restart local v8    # "comlen":I
    if-eq v0, v8, :cond_14f

    .line 1780
    const-string v0, "zip comment read failed"

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1785
    :cond_14f
    const/16 v0, 0x14

    :try_start_151
    new-array v2, v0, [B

    .line 1786
    .local v2, "loc64":[B
    iget-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    const-wide/16 v3, 0x14

    cmp-long v0, v0, v3

    if-ltz v0, :cond_1f9

    move-wide v0, v3

    array-length v4, v2

    iget-wide v5, v11, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    sub-long/2addr v5, v0

    .line 1787
    const/4 v3, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    move-result v0

    move-object v1, v2

    .end local v2    # "loc64":[B
    .local v1, "loc64":[B
    array-length v2, v1

    if-ne v0, v2, :cond_1f6

    .line 1788
    invoke-static {v1}, Ljava/util/zip/ZipUtils;->GETSIG([B)J

    move-result-wide v2

    const-wide/32 v4, 0x7064b50

    cmp-long v0, v2, v4

    if-eqz v0, :cond_17a

    move-object/from16 v16, v1

    goto/16 :goto_1fb

    .line 1791
    :cond_17a
    invoke-static {v1}, Ljava/util/zip/ZipUtils;->ZIP64_LOCOFF([B)J

    move-result-wide v5

    .line 1792
    .local v5, "end64pos":J
    const/16 v0, 0x38

    new-array v2, v0, [B

    .line 1793
    .local v2, "end64buf":[B
    array-length v4, v2

    const/4 v3, 0x0

    move-object v0, v1

    move-object/from16 v1, p0

    .end local v1    # "loc64":[B
    .local v0, "loc64":[B
    invoke-direct/range {v1 .. v6}, Ljava/util/zip/ZipFile$Source;->readFullyAt([BIIJ)I

    move-result v3

    array-length v1, v2

    if-ne v3, v1, :cond_1f1

    .line 1794
    invoke-static {v2}, Ljava/util/zip/ZipUtils;->GETSIG([B)J

    move-result-wide v3

    const-wide/32 v16, 0x6064b50

    cmp-long v1, v3, v16

    if-eqz v1, :cond_19e

    move-object/from16 v16, v0

    move-object/from16 v17, v2

    goto :goto_1f5

    .line 1798
    :cond_19e
    invoke-static {v2}, Ljava/util/zip/ZipUtils;->ZIP64_ENDSIZ([B)J

    move-result-wide v3

    .line 1799
    .local v3, "cenlen64":J
    invoke-static {v2}, Ljava/util/zip/ZipUtils;->ZIP64_ENDOFF([B)J

    move-result-wide v16

    move-wide/from16 v20, v16

    .line 1800
    .local v20, "cenoff64":J
    invoke-static {v2}, Ljava/util/zip/ZipUtils;->ZIP64_ENDTOT([B)J

    move-result-wide v16

    move-wide/from16 v22, v16

    .line 1802
    .local v22, "centot64":J
    move-object/from16 v16, v0

    .end local v0    # "loc64":[B
    .local v16, "loc64":[B
    iget-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    cmp-long v0, v3, v0

    const-wide v25, 0xffffffffL

    if-eqz v0, :cond_1c1

    iget-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    cmp-long v0, v0, v25

    if-nez v0, :cond_1de

    :cond_1c1
    goto :goto_1c4

    .line 1812
    .end local v2    # "end64buf":[B
    .end local v3    # "cenlen64":J
    .end local v5    # "end64pos":J
    .end local v16    # "loc64":[B
    .end local v20    # "cenoff64":J
    .end local v22    # "centot64":J
    :catch_1c2
    move-exception v0

    goto :goto_1f0

    .line 1802
    .restart local v2    # "end64buf":[B
    .restart local v3    # "cenlen64":J
    .restart local v5    # "end64pos":J
    .restart local v16    # "loc64":[B
    .restart local v20    # "cenoff64":J
    .restart local v22    # "centot64":J
    :goto_1c4
    iget-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->cenoff:J

    cmp-long v0, v20, v0

    if-eqz v0, :cond_1d0

    iget-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->cenoff:J

    cmp-long v0, v0, v25

    if-nez v0, :cond_1de

    :cond_1d0
    iget v0, v11, Ljava/util/zip/ZipFile$Source$End;->centot:I

    int-to-long v0, v0

    cmp-long v0, v22, v0

    if-eqz v0, :cond_1df

    iget v0, v11, Ljava/util/zip/ZipFile$Source$End;->centot:I

    const v1, 0xffff

    if-eq v0, v1, :cond_1df

    .line 1805
    :cond_1de
    return-object v11

    .line 1808
    :cond_1df
    iput-wide v3, v11, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    .line 1809
    move-wide/from16 v0, v20

    .end local v20    # "cenoff64":J
    .local v0, "cenoff64":J
    iput-wide v0, v11, Ljava/util/zip/ZipFile$Source$End;->cenoff:J

    .line 1810
    move-wide/from16 v20, v0

    move-object/from16 v17, v2

    move-wide/from16 v0, v22

    .end local v2    # "end64buf":[B
    .end local v22    # "centot64":J
    .local v0, "centot64":J
    .local v17, "end64buf":[B
    .restart local v20    # "cenoff64":J
    long-to-int v2, v0

    iput v2, v11, Ljava/util/zip/ZipFile$Source$End;->centot:I

    .line 1811
    iput-wide v5, v11, Ljava/util/zip/ZipFile$Source$End;->endpos:J
    :try_end_1f0
    .catch Ljava/io/IOException; {:try_start_151 .. :try_end_1f0} :catch_1c2

    .line 1812
    .end local v0    # "centot64":J
    .end local v3    # "cenlen64":J
    .end local v5    # "end64pos":J
    .end local v16    # "loc64":[B
    .end local v17    # "end64buf":[B
    .end local v20    # "cenoff64":J
    :goto_1f0
    goto :goto_1fc

    .line 1793
    .local v0, "loc64":[B
    .restart local v2    # "end64buf":[B
    .restart local v5    # "end64pos":J
    :cond_1f1
    move-object/from16 v16, v0

    move-object/from16 v17, v2

    .line 1795
    .end local v0    # "loc64":[B
    .end local v2    # "end64buf":[B
    .restart local v16    # "loc64":[B
    .restart local v17    # "end64buf":[B
    :goto_1f5
    return-object v11

    .line 1787
    .end local v5    # "end64pos":J
    .end local v16    # "loc64":[B
    .end local v17    # "end64buf":[B
    .restart local v1    # "loc64":[B
    :cond_1f6
    move-object/from16 v16, v1

    .end local v1    # "loc64":[B
    .restart local v16    # "loc64":[B
    goto :goto_1fb

    .line 1786
    .end local v16    # "loc64":[B
    .local v2, "loc64":[B
    :cond_1f9
    move-object/from16 v16, v2

    .line 1789
    .end local v2    # "loc64":[B
    .restart local v16    # "loc64":[B
    :goto_1fb
    return-object v11

    .line 1813
    .end local v16    # "loc64":[B
    :goto_1fc
    return-object v11

    .line 1748
    .end local v8    # "comlen":I
    .end local v19    # "endbuf":[B
    .end local v24    # "len":I
    .end local v27    # "i":I
    .end local v28    # "ziplen":J
    .local v1, "buf":[B
    .local v2, "len":I
    .local v3, "i":I
    .local v7, "ziplen":J
    :cond_1fd
    move/from16 v24, v2

    move/from16 v27, v3

    move-wide/from16 v28, v7

    move-object v7, v1

    .line 1747
    .end local v1    # "buf":[B
    .end local v2    # "len":I
    .end local v3    # "i":I
    .local v7, "buf":[B
    .restart local v24    # "len":I
    .restart local v27    # "i":I
    .restart local v28    # "ziplen":J
    :cond_204
    :goto_204
    add-int/lit8 v3, v27, -0x1

    move-object v1, v7

    move/from16 v2, v24

    move-wide/from16 v7, v28

    .end local v27    # "i":I
    .restart local v3    # "i":I
    goto/16 :goto_71

    .end local v24    # "len":I
    .end local v28    # "ziplen":J
    .restart local v1    # "buf":[B
    .restart local v2    # "len":I
    .local v7, "ziplen":J
    :cond_20d
    move/from16 v24, v2

    move/from16 v27, v3

    move-wide/from16 v28, v7

    move-object v7, v1

    .line 1735
    .end local v1    # "buf":[B
    .end local v2    # "len":I
    .end local v3    # "i":I
    .end local v18    # "off":I
    .local v7, "buf":[B
    .restart local v28    # "ziplen":J
    array-length v0, v7

    add-int/lit8 v0, v0, -0x16

    int-to-long v0, v0

    sub-long v3, v9, v0

    move-object/from16 v1, p0

    move-object v2, v7

    move-wide/from16 v9, v16

    move-wide/from16 v7, v28

    .end local v9    # "pos":J
    .local v3, "pos":J
    goto/16 :goto_36

    .end local v28    # "ziplen":J
    .local v2, "buf":[B
    .local v7, "ziplen":J
    :cond_223
    move-object v0, v5

    .line 1817
    .end local v3    # "pos":J
    new-instance v1, Ljava/util/zip/ZipException;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static blacklist get(Ljava/io/File;ZLjava/util/zip/ZipCoder;Z)Ljava/util/zip/ZipFile$Source;
    .registers 9
    .param p0, "file"    # Ljava/io/File;
    .param p1, "toDelete"    # Z
    .param p2, "zc"    # Ljava/util/zip/ZipCoder;
    .param p3, "isZipPathValidatorEnabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1584
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile$Source$Key;

    sget-object v1, Ljava/util/zip/ZipFile$Source;->builtInFS:Ljava/nio/file/FileSystem;

    .line 1585
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/String;

    invoke-virtual {v1, v2, v4}, Ljava/nio/file/FileSystem;->getPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    const-class v2, Ljava/nio/file/attribute/BasicFileAttributes;

    new-array v3, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v1, v2, v3}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v1

    invoke-direct {v0, p0, v1, p2, p3}, Ljava/util/zip/ZipFile$Source$Key;-><init>(Ljava/io/File;Ljava/nio/file/attribute/BasicFileAttributes;Ljava/util/zip/ZipCoder;Z)V
    :try_end_1a
    .catch Ljava/nio/file/InvalidPathException; {:try_start_0 .. :try_end_1a} :catch_64

    .line 1590
    .local v0, "key":Ljava/util/zip/ZipFile$Source$Key;
    nop

    .line 1592
    sget-object v1, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    monitor-enter v1

    .line 1593
    :try_start_1e
    sget-object v2, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipFile$Source;

    .line 1594
    .local v2, "src":Ljava/util/zip/ZipFile$Source;
    if-eqz v2, :cond_32

    .line 1595
    iget v3, v2, Ljava/util/zip/ZipFile$Source;->refs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Ljava/util/zip/ZipFile$Source;->refs:I

    .line 1596
    monitor-exit v1

    return-object v2

    .line 1598
    .end local v2    # "src":Ljava/util/zip/ZipFile$Source;
    :catchall_30
    move-exception v2

    goto :goto_62

    .restart local v2    # "src":Ljava/util/zip/ZipFile$Source;
    :cond_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_1e .. :try_end_33} :catchall_30

    .line 1599
    new-instance v1, Ljava/util/zip/ZipFile$Source;

    invoke-direct {v1, v0, p1, p2}, Ljava/util/zip/ZipFile$Source;-><init>(Ljava/util/zip/ZipFile$Source$Key;ZLjava/util/zip/ZipCoder;)V

    .line 1601
    .end local v2    # "src":Ljava/util/zip/ZipFile$Source;
    .local v1, "src":Ljava/util/zip/ZipFile$Source;
    sget-object v2, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    monitor-enter v2

    .line 1602
    :try_start_3b
    sget-object v3, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_59

    .line 1603
    invoke-direct {v1}, Ljava/util/zip/ZipFile$Source;->close()V

    .line 1604
    sget-object v3, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipFile$Source;

    move-object v1, v3

    .line 1605
    iget v3, v1, Ljava/util/zip/ZipFile$Source;->refs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Ljava/util/zip/ZipFile$Source;->refs:I

    .line 1606
    monitor-exit v2

    return-object v1

    .line 1610
    :catchall_57
    move-exception v3

    goto :goto_60

    .line 1608
    :cond_59
    sget-object v3, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    invoke-virtual {v3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1609
    monitor-exit v2

    return-object v1

    .line 1610
    :goto_60
    monitor-exit v2
    :try_end_61
    .catchall {:try_start_3b .. :try_end_61} :catchall_57

    throw v3

    .line 1598
    .end local v1    # "src":Ljava/util/zip/ZipFile$Source;
    :goto_62
    :try_start_62
    monitor-exit v1
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_30

    throw v2

    .line 1588
    .end local v0    # "key":Ljava/util/zip/ZipFile$Source$Key;
    :catch_64
    move-exception v0

    .line 1589
    .local v0, "ipe":Ljava/nio/file/InvalidPathException;
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist getEntryHash(I)I
    .registers 3
    .param p1, "index"    # I

    .line 1500
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->entries:[I

    aget v0, v0, p1

    return v0
.end method

.method private blacklist getEntryNext(I)I
    .registers 4
    .param p1, "index"    # I

    .line 1501
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->entries:[I

    add-int/lit8 v1, p1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method private blacklist getEntryPos(I)I
    .registers 4
    .param p1, "index"    # I

    .line 1502
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->entries:[I

    add-int/lit8 v1, p1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method private blacklist getEntryPos(Ljava/lang/String;Z)I
    .registers 13
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "addSlash"    # Z

    .line 2005
    iget v0, p0, Ljava/util/zip/ZipFile$Source;->total:I

    const/4 v1, -0x1

    if-nez v0, :cond_6

    .line 2006
    return v1

    .line 2009
    :cond_6
    invoke-static {p1}, Ljava/util/zip/ZipCoder;->hash(Ljava/lang/String;)I

    move-result v0

    .line 2010
    .local v0, "hsh":I
    iget-object v2, p0, Ljava/util/zip/ZipFile$Source;->table:[I

    const v3, 0x7fffffff

    and-int/2addr v3, v0

    iget v4, p0, Ljava/util/zip/ZipFile$Source;->tablelen:I

    rem-int/2addr v3, v4

    aget v2, v2, v3

    .line 2014
    .local v2, "idx":I
    :goto_15
    if-eq v2, v1, :cond_6d

    .line 2015
    invoke-direct {p0, v2}, Ljava/util/zip/ZipFile$Source;->getEntryHash(I)I

    move-result v3

    if-ne v3, v0, :cond_68

    .line 2017
    invoke-direct {p0, v2}, Ljava/util/zip/ZipFile$Source;->getEntryPos(I)I

    move-result v3

    .line 2020
    .local v3, "pos":I
    :try_start_21
    invoke-direct {p0, v3}, Ljava/util/zip/ZipFile$Source;->zipCoderForPos(I)Ljava/util/zip/ZipCoder;

    move-result-object v4

    .line 2021
    .local v4, "zc":Ljava/util/zip/ZipCoder;
    iget-object v5, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    add-int/lit8 v6, v3, 0x2e

    iget-object v7, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-static {v7, v3}, Ljava/util/zip/ZipUtils;->CENNAM(Ljava/nio/DirectByteBuffer;I)I

    move-result v7

    invoke-virtual {v4, v5, v6, v7}, Ljava/util/zip/ZipCoder;->toString(Ljava/nio/DirectByteBuffer;II)Ljava/lang/String;

    move-result-object v5

    .line 2026
    .local v5, "entry":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    .line 2027
    .local v6, "entryLen":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    .line 2028
    .local v7, "nameLen":I
    if-ne v6, v7, :cond_46

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_46

    .line 2030
    return v3

    .line 2040
    .end local v4    # "zc":Ljava/util/zip/ZipCoder;
    .end local v5    # "entry":Ljava/lang/String;
    .end local v6    # "entryLen":I
    .end local v7    # "nameLen":I
    :catch_44
    move-exception v4

    goto :goto_68

    .line 2033
    .restart local v4    # "zc":Ljava/util/zip/ZipCoder;
    .restart local v5    # "entry":Ljava/lang/String;
    .restart local v6    # "entryLen":I
    .restart local v7    # "nameLen":I
    :cond_46
    if-eqz p2, :cond_67

    add-int/lit8 v8, v7, 0x1

    if-ne v8, v6, :cond_67

    .line 2034
    invoke-virtual {v5, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_67

    add-int/lit8 v8, v6, -0x1

    .line 2035
    invoke-virtual {v5, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x2f

    if-ne v8, v9, :cond_67

    .line 2037
    const/4 v8, 0x0

    invoke-direct {p0, p1, v8}, Ljava/util/zip/ZipFile$Source;->getEntryPos(Ljava/lang/String;Z)I

    move-result v8
    :try_end_61
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21 .. :try_end_61} :catch_44

    .line 2038
    .local v8, "exactPos":I
    if-ne v8, v1, :cond_65

    move v1, v3

    goto :goto_66

    :cond_65
    move v1, v8

    :goto_66
    return v1

    .line 2042
    .end local v4    # "zc":Ljava/util/zip/ZipCoder;
    .end local v5    # "entry":Ljava/lang/String;
    .end local v6    # "entryLen":I
    .end local v7    # "nameLen":I
    .end local v8    # "exactPos":I
    :cond_67
    nop

    .line 2044
    .end local v3    # "pos":I
    :cond_68
    :goto_68
    invoke-direct {p0, v2}, Ljava/util/zip/ZipFile$Source;->getEntryNext(I)I

    move-result v2

    goto :goto_15

    .line 2046
    :cond_6d
    return v1
.end method

.method private blacklist getMetaVersion([BII)I
    .registers 11
    .param p1, "name"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 2155
    add-int v0, p2, p3

    .line 2156
    .local v0, "nend":I
    const/16 v1, 0xa

    const/4 v2, 0x0

    if-le p3, v1, :cond_87

    add-int v1, p2, p3

    add-int/lit8 v1, v1, -0x1

    aget-byte v1, p1, v1

    const/16 v3, 0x2f

    if-eq v1, v3, :cond_87

    add-int/lit8 v1, p2, 0x1

    .end local p2    # "off":I
    .local v1, "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v4, 0x76

    if-ne p2, v4, :cond_65

    add-int/lit8 p2, v1, 0x1

    .end local v1    # "off":I
    .restart local p2    # "off":I
    aget-byte v1, p1, v1

    or-int/lit8 v1, v1, 0x20

    const/16 v4, 0x65

    if-ne v1, v4, :cond_87

    add-int/lit8 v1, p2, 0x1

    .end local p2    # "off":I
    .restart local v1    # "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v4, 0x72

    if-ne p2, v4, :cond_65

    add-int/lit8 p2, v1, 0x1

    .end local v1    # "off":I
    .restart local p2    # "off":I
    aget-byte v1, p1, v1

    or-int/lit8 v1, v1, 0x20

    const/16 v4, 0x73

    if-ne v1, v4, :cond_87

    add-int/lit8 v1, p2, 0x1

    .end local p2    # "off":I
    .restart local v1    # "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v5, 0x69

    if-ne p2, v5, :cond_65

    add-int/lit8 p2, v1, 0x1

    .end local v1    # "off":I
    .restart local p2    # "off":I
    aget-byte v1, p1, v1

    or-int/lit8 v1, v1, 0x20

    const/16 v5, 0x6f

    if-ne v1, v5, :cond_87

    add-int/lit8 v1, p2, 0x1

    .end local p2    # "off":I
    .restart local v1    # "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v5, 0x6e

    if-ne p2, v5, :cond_65

    add-int/lit8 p2, v1, 0x1

    .end local v1    # "off":I
    .restart local p2    # "off":I
    aget-byte v1, p1, v1

    or-int/lit8 v1, v1, 0x20

    if-ne v1, v4, :cond_87

    add-int/lit8 v1, p2, 0x1

    .end local p2    # "off":I
    .restart local v1    # "off":I
    aget-byte p2, p1, p2

    if-eq p2, v3, :cond_67

    :cond_65
    move p2, v1

    goto :goto_87

    .line 2169
    :cond_67
    const/4 p2, 0x0

    .line 2170
    .local p2, "version":I
    :goto_68
    if-ge v1, v0, :cond_86

    .line 2171
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "off":I
    .local v4, "off":I
    aget-byte v1, p1, v1

    .line 2172
    .local v1, "c":B
    if-ne v1, v3, :cond_71

    .line 2173
    return p2

    .line 2175
    :cond_71
    const/16 v5, 0x30

    if-lt v1, v5, :cond_79

    const/16 v6, 0x39

    if-le v1, v6, :cond_7a

    :cond_79
    goto :goto_85

    .line 2178
    :cond_7a
    mul-int/lit8 v6, p2, 0xa

    add-int/2addr v6, v1

    add-int/lit8 p2, v6, -0x30

    .line 2180
    if-gtz p2, :cond_82

    .line 2181
    return v2

    .line 2180
    :cond_82
    nop

    .line 2183
    .end local v1    # "c":B
    move v1, v4

    goto :goto_68

    .line 2176
    .restart local v1    # "c":B
    :goto_85
    return v2

    .line 2184
    .end local v4    # "off":I
    .local v1, "off":I
    :cond_86
    return v2

    .line 2167
    .end local v1    # "off":I
    .local p2, "off":I
    :cond_87
    :goto_87
    return v2
.end method

.method private blacklist initCEN([BI)V
    .registers 21
    .param p1, "cen"    # [B
    .param p2, "knownTotal"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1827
    move-object/from16 v0, p0

    move/from16 v1, p2

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v1, v3, :cond_8b

    .line 1828
    invoke-direct {v0}, Ljava/util/zip/ZipFile$Source;->findEND()Ljava/util/zip/ZipFile$Source$End;

    move-result-object v4

    .line 1829
    .local v4, "end":Ljava/util/zip/ZipFile$Source$End;
    iget-wide v5, v4, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_20

    .line 1830
    iput-wide v7, v0, Ljava/util/zip/ZipFile$Source;->locpos:J

    .line 1831
    iput v2, v0, Ljava/util/zip/ZipFile$Source;->total:I

    .line 1832
    new-array v2, v2, [I

    iput-object v2, v0, Ljava/util/zip/ZipFile$Source;->entries:[I

    .line 1833
    const/4 v2, 0x0

    iput-object v2, v0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    .line 1834
    return-void

    .line 1836
    :cond_20
    iget-wide v5, v4, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    iget-wide v9, v4, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    cmp-long v5, v5, v9

    if-lez v5, :cond_2d

    .line 1837
    const-string v5, "invalid END header (bad central directory size)"

    invoke-static {v5}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1839
    :cond_2d
    iget-wide v5, v4, Ljava/util/zip/ZipFile$Source$End;->endpos:J

    iget-wide v9, v4, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    sub-long/2addr v5, v9

    iput-wide v5, v0, Ljava/util/zip/ZipFile$Source;->cenpos:J

    .line 1842
    iget-wide v5, v0, Ljava/util/zip/ZipFile$Source;->cenpos:J

    iget-wide v9, v4, Ljava/util/zip/ZipFile$Source$End;->cenoff:J

    sub-long/2addr v5, v9

    iput-wide v5, v0, Ljava/util/zip/ZipFile$Source;->locpos:J

    .line 1843
    iget-wide v5, v0, Ljava/util/zip/ZipFile$Source;->locpos:J

    cmp-long v5, v5, v7

    if-gez v5, :cond_46

    .line 1844
    const-string v5, "invalid END header (bad central directory offset)"

    invoke-static {v5}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1847
    :cond_46
    iget-wide v5, v4, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    const-wide/16 v7, 0x16

    add-long/2addr v5, v7

    const-wide/32 v9, 0x7fffffff

    cmp-long v5, v5, v9

    if-ltz v5, :cond_57

    .line 1848
    const-string v5, "invalid END header (central directory size too large)"

    invoke-static {v5}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1855
    :cond_57
    iget-wide v5, v4, Ljava/util/zip/ZipFile$Source$End;->cenlen:J

    add-long/2addr v5, v7

    long-to-int v5, v5

    iput v5, v0, Ljava/util/zip/ZipFile$Source;->cenlen:I

    .line 1856
    iget-object v5, v0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lsun/nio/ch/FileChannelImpl;

    .line 1858
    .local v6, "channel":Lsun/nio/ch/FileChannelImpl;
    invoke-virtual {v6}, Lsun/nio/ch/FileChannelImpl;->setUninterruptible()V

    .line 1859
    sget-object v7, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    iget-wide v8, v0, Ljava/util/zip/ZipFile$Source;->cenpos:J

    iget v5, v0, Ljava/util/zip/ZipFile$Source;->cenlen:I

    int-to-long v10, v5

    .line 1860
    invoke-virtual/range {v6 .. v11}, Lsun/nio/ch/FileChannelImpl;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v5

    check-cast v5, Ljava/nio/DirectByteBuffer;

    iput-object v5, v0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    .line 1861
    .local v5, "cenBuf":Ljava/nio/DirectByteBuffer;
    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 1862
    iget v7, v0, Ljava/util/zip/ZipFile$Source;->cenlen:I

    new-array v7, v7, [B

    .line 1863
    .end local p1    # "cen":[B
    .local v7, "cen":[B
    iget v8, v0, Ljava/util/zip/ZipFile$Source;->cenlen:I

    invoke-virtual {v5, v2, v7, v2, v8}, Ljava/nio/DirectByteBuffer;->get(I[BII)Ljava/nio/ByteBuffer;

    .line 1865
    iget v8, v4, Ljava/util/zip/ZipFile$Source$End;->centot:I

    iput v8, v0, Ljava/util/zip/ZipFile$Source;->total:I

    .line 1866
    .end local v4    # "end":Ljava/util/zip/ZipFile$Source$End;
    .end local v5    # "cenBuf":Ljava/nio/DirectByteBuffer;
    .end local v6    # "channel":Lsun/nio/ch/FileChannelImpl;
    goto :goto_8f

    .line 1869
    .end local v7    # "cen":[B
    .restart local p1    # "cen":[B
    :cond_8b
    iput v1, v0, Ljava/util/zip/ZipFile$Source;->total:I

    move-object/from16 v7, p1

    .line 1872
    .end local p1    # "cen":[B
    .restart local v7    # "cen":[B
    :goto_8f
    iget v4, v0, Ljava/util/zip/ZipFile$Source;->total:I

    mul-int/lit8 v4, v4, 0x3

    .line 1873
    .local v4, "entriesLength":I
    new-array v5, v4, [I

    iput-object v5, v0, Ljava/util/zip/ZipFile$Source;->entries:[I

    .line 1875
    iget v5, v0, Ljava/util/zip/ZipFile$Source;->total:I

    div-int/lit8 v5, v5, 0x2

    or-int/lit8 v5, v5, 0x1

    .line 1876
    .local v5, "tablelen":I
    iput v5, v0, Ljava/util/zip/ZipFile$Source;->tablelen:I

    .line 1878
    new-array v6, v5, [I

    .line 1879
    .local v6, "table":[I
    iput-object v6, v0, Ljava/util/zip/ZipFile$Source;->table:[I

    .line 1881
    invoke-static {v6, v3}, Ljava/util/Arrays;->fill([II)V

    .line 1884
    const/4 v3, 0x0

    .line 1886
    .local v3, "signatureNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v8, 0x0

    .line 1889
    .local v8, "metaVersionsSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const/4 v9, 0x0

    .line 1890
    .local v9, "idx":I
    const/4 v10, 0x0

    .line 1891
    .local v10, "pos":I
    const/16 v11, 0x2e

    .line 1894
    .local v11, "entryPos":I
    iget v12, v0, Ljava/util/zip/ZipFile$Source;->cenlen:I

    add-int/lit8 v12, v12, -0x16

    .line 1895
    .local v12, "limit":I
    iput v2, v0, Ljava/util/zip/ZipFile$Source;->manifestNum:I

    .line 1897
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1898
    .local v2, "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_b7
    if-gt v11, v12, :cond_185

    .line 1899
    if-lt v9, v4, :cond_c3

    .line 1903
    invoke-static {v7, v12}, Ljava/util/zip/ZipFile$Source;->countCENHeaders([BI)I

    move-result v13

    invoke-direct {v0, v7, v13}, Ljava/util/zip/ZipFile$Source;->initCEN([BI)V

    .line 1904
    return-void

    .line 1908
    :cond_c3
    invoke-direct {v0, v7, v10, v9}, Ljava/util/zip/ZipFile$Source;->checkAndAddEntry([BII)I

    move-result v13

    .line 1913
    .local v13, "nlen":I
    invoke-direct {v0, v7, v11}, Ljava/util/zip/ZipFile$Source;->zipCoderForPos([BI)Ljava/util/zip/ZipCoder;

    move-result-object v14

    .line 1914
    .local v14, "zcp":Ljava/util/zip/ZipCoder;
    add-int/lit8 v15, v10, 0x2e

    invoke-virtual {v14, v7, v15, v13}, Ljava/util/zip/ZipCoder;->toString([BII)Ljava/lang/String;

    move-result-object v15

    .line 1915
    .local v15, "name":Ljava/lang/String;
    invoke-interface {v2, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_ee

    .line 1916
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v2

    .end local v2    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p1, "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v2, "Duplicate entry name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    goto :goto_f0

    .line 1915
    .end local p1    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v2    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_ee
    move-object/from16 p1, v2

    .line 1922
    .end local v2    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p1    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_f0
    const/4 v1, 0x0

    .local v1, "nameIdx":I
    :goto_f1
    if-ge v1, v13, :cond_11a

    .line 1923
    add-int/lit8 v2, v10, 0x2e

    add-int/2addr v2, v1

    aget-byte v2, v7, v2

    .line 1925
    .local v2, "b":B
    if-nez v2, :cond_113

    .line 1926
    move/from16 v16, v1

    .end local v1    # "nameIdx":I
    .local v16, "nameIdx":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v2

    .end local v2    # "b":B
    .local v17, "b":B
    const-string v2, "Filename contains NUL byte: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    goto :goto_117

    .line 1925
    .end local v16    # "nameIdx":I
    .end local v17    # "b":B
    .restart local v1    # "nameIdx":I
    .restart local v2    # "b":B
    :cond_113
    move/from16 v16, v1

    move/from16 v17, v2

    .line 1922
    .end local v1    # "nameIdx":I
    .end local v2    # "b":B
    .restart local v16    # "nameIdx":I
    :goto_117
    add-int/lit8 v1, v16, 0x1

    .end local v16    # "nameIdx":I
    .restart local v1    # "nameIdx":I
    goto :goto_f1

    :cond_11a
    move/from16 v16, v1

    .line 1931
    .end local v1    # "nameIdx":I
    iget-object v1, v0, Ljava/util/zip/ZipFile$Source;->key:Ljava/util/zip/ZipFile$Source$Key;

    iget-boolean v1, v1, Ljava/util/zip/ZipFile$Source$Key;->isZipFilePathValidatorEnabled:Z

    if-eqz v1, :cond_12f

    invoke-static {}, Ldalvik/system/ZipPathValidator;->isClear()Z

    move-result v1

    if-nez v1, :cond_12f

    .line 1932
    invoke-static {}, Ldalvik/system/ZipPathValidator;->getInstance()Ldalvik/system/ZipPathValidator$Callback;

    move-result-object v1

    invoke-interface {v1, v15}, Ldalvik/system/ZipPathValidator$Callback;->onZipEntryAccess(Ljava/lang/String;)V

    .line 1935
    :cond_12f
    add-int/lit8 v9, v9, 0x3

    .line 1938
    invoke-static {v7, v11, v13}, Ljava/util/zip/ZipFile$Source;->isMetaName([BII)Z

    move-result v1

    if-eqz v1, :cond_179

    .line 1940
    add-int/lit8 v1, v11, 0x9

    add-int/lit8 v2, v13, -0x9

    invoke-direct {v0, v7, v1, v2}, Ljava/util/zip/ZipFile$Source;->isManifestName([BII)Z

    move-result v1

    if-eqz v1, :cond_14a

    .line 1941
    iput v10, v0, Ljava/util/zip/ZipFile$Source;->manifestPos:I

    .line 1942
    iget v1, v0, Ljava/util/zip/ZipFile$Source;->manifestNum:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Ljava/util/zip/ZipFile$Source;->manifestNum:I

    goto :goto_179

    .line 1944
    :cond_14a
    invoke-direct {v0, v7, v11, v13}, Ljava/util/zip/ZipFile$Source;->isSignatureRelated([BII)Z

    move-result v1

    if-eqz v1, :cond_160

    .line 1945
    if-nez v3, :cond_159

    .line 1946
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v1

    .line 1947
    :cond_159
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1953
    :cond_160
    add-int/lit8 v1, v11, 0x9

    add-int/lit8 v2, v13, -0x9

    invoke-direct {v0, v7, v1, v2}, Ljava/util/zip/ZipFile$Source;->getMetaVersion([BII)I

    move-result v1

    .line 1954
    .local v1, "version":I
    if-lez v1, :cond_179

    .line 1955
    if-nez v8, :cond_172

    .line 1956
    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    move-object v8, v2

    .line 1957
    :cond_172
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1962
    .end local v1    # "version":I
    :cond_179
    :goto_179
    invoke-direct {v0, v7, v10, v11, v13}, Ljava/util/zip/ZipFile$Source;->nextEntryPos([BIII)I

    move-result v10

    .line 1963
    add-int/lit8 v11, v10, 0x2e

    .line 1964
    .end local v13    # "nlen":I
    .end local v14    # "zcp":Ljava/util/zip/ZipCoder;
    .end local v15    # "name":Ljava/lang/String;
    move-object/from16 v2, p1

    move/from16 v1, p2

    goto/16 :goto_b7

    .line 1967
    .end local p1    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v2, "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_185
    move-object/from16 p1, v2

    .end local v2    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p1    # "entriesNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    div-int/lit8 v1, v9, 0x3

    iput v1, v0, Ljava/util/zip/ZipFile$Source;->total:I

    .line 1969
    if-eqz v3, :cond_1a9

    .line 1970
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1971
    .local v1, "len":I
    new-array v2, v1, [I

    iput-object v2, v0, Ljava/util/zip/ZipFile$Source;->signatureMetaNames:[I

    .line 1972
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_196
    if-ge v2, v1, :cond_1a9

    .line 1973
    iget-object v13, v0, Ljava/util/zip/ZipFile$Source;->signatureMetaNames:[I

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    aput v14, v13, v2

    .line 1972
    add-int/lit8 v2, v2, 0x1

    goto :goto_196

    .line 1976
    .end local v1    # "len":I
    .end local v2    # "j":I
    :cond_1a9
    if-eqz v8, :cond_1d2

    .line 1977
    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, v0, Ljava/util/zip/ZipFile$Source;->metaVersions:[I

    .line 1978
    const/4 v1, 0x0

    .line 1979
    .local v1, "c":I
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    nop

    if-eqz v13, :cond_1d1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .line 1980
    .local v13, "version":Ljava/lang/Integer;
    iget-object v14, v0, Ljava/util/zip/ZipFile$Source;->metaVersions:[I

    add-int/lit8 v15, v1, 0x1

    .end local v1    # "c":I
    .local v15, "c":I
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v16

    aput v16, v14, v1

    .line 1981
    .end local v13    # "version":Ljava/lang/Integer;
    move v1, v15

    goto :goto_1b8

    .line 1982
    .end local v15    # "c":I
    :cond_1d1
    goto :goto_1d6

    .line 1983
    :cond_1d2
    sget-object v1, Ljava/util/zip/ZipFile$Source;->EMPTY_META_VERSIONS:[I

    iput-object v1, v0, Ljava/util/zip/ZipFile$Source;->metaVersions:[I

    .line 1985
    :goto_1d6
    add-int/lit8 v1, v10, 0x16

    array-length v2, v7

    if-eq v1, v2, :cond_1e0

    .line 1986
    const-string v1, "invalid CEN header (bad header size)"

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->zerror(Ljava/lang/String;)V

    .line 1988
    :cond_1e0
    return-void
.end method

.method private blacklist isManifestName([BII)Z
    .registers 8
    .param p1, "name"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 2096
    const/16 v0, 0xb

    if-ne p3, v0, :cond_6d

    add-int/lit8 v0, p2, 0x1

    .end local p2    # "off":I
    .local v0, "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v1, 0x6d

    if-ne p2, v1, :cond_6c

    add-int/lit8 p2, v0, 0x1

    .end local v0    # "off":I
    .restart local p2    # "off":I
    aget-byte v0, p1, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v2, 0x61

    if-ne v0, v2, :cond_6d

    add-int/lit8 v0, p2, 0x1

    .end local p2    # "off":I
    .restart local v0    # "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v2, 0x6e

    if-ne p2, v2, :cond_6c

    add-int/lit8 p2, v0, 0x1

    .end local v0    # "off":I
    .restart local p2    # "off":I
    aget-byte v0, p1, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v2, 0x69

    if-ne v0, v2, :cond_6d

    add-int/lit8 v0, p2, 0x1

    .end local p2    # "off":I
    .restart local v0    # "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v2, 0x66

    if-ne p2, v2, :cond_6c

    add-int/lit8 p2, v0, 0x1

    .end local v0    # "off":I
    .restart local p2    # "off":I
    aget-byte v0, p1, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v3, 0x65

    if-ne v0, v3, :cond_6d

    add-int/lit8 v0, p2, 0x1

    .end local p2    # "off":I
    .restart local v0    # "off":I
    aget-byte p2, p1, p2

    or-int/lit8 p2, p2, 0x20

    const/16 v3, 0x73

    if-ne p2, v3, :cond_6c

    add-int/lit8 p2, v0, 0x1

    .end local v0    # "off":I
    .restart local p2    # "off":I
    aget-byte v0, p1, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v3, 0x74

    if-ne v0, v3, :cond_6d

    add-int/lit8 v0, p2, 0x1

    .end local p2    # "off":I
    .restart local v0    # "off":I
    aget-byte p2, p1, p2

    const/16 v3, 0x2e

    if-ne p2, v3, :cond_6c

    add-int/lit8 p2, v0, 0x1

    .end local v0    # "off":I
    .restart local p2    # "off":I
    aget-byte v0, p1, v0

    or-int/lit8 v0, v0, 0x20

    if-ne v0, v1, :cond_6d

    aget-byte v0, p1, p2

    or-int/lit8 v0, v0, 0x20

    if-ne v0, v2, :cond_6d

    const/4 v0, 0x1

    goto :goto_6e

    .end local p2    # "off":I
    .restart local v0    # "off":I
    :cond_6c
    move p2, v0

    .end local v0    # "off":I
    .restart local p2    # "off":I
    :cond_6d
    const/4 v0, 0x0

    :goto_6e
    return v0
.end method

.method private static blacklist isMetaName([BII)Z
    .registers 7
    .param p0, "name"    # [B
    .param p1, "off"    # I
    .param p2, "len"    # I

    .line 2077
    const/16 v0, 0x9

    if-le p2, v0, :cond_62

    add-int v0, p1, p2

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    aget-byte v0, p0, v0

    const/16 v2, 0x2f

    if-eq v0, v2, :cond_62

    add-int/lit8 v0, p1, 0x1

    .end local p1    # "off":I
    .local v0, "off":I
    aget-byte p1, p0, p1

    or-int/lit8 p1, p1, 0x20

    const/16 v3, 0x6d

    if-ne p1, v3, :cond_61

    add-int/lit8 p1, v0, 0x1

    .end local v0    # "off":I
    .restart local p1    # "off":I
    aget-byte v0, p0, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v3, 0x65

    if-ne v0, v3, :cond_62

    add-int/lit8 v0, p1, 0x1

    .end local p1    # "off":I
    .restart local v0    # "off":I
    aget-byte p1, p0, p1

    or-int/lit8 p1, p1, 0x20

    const/16 v3, 0x74

    if-ne p1, v3, :cond_61

    add-int/lit8 p1, v0, 0x1

    .end local v0    # "off":I
    .restart local p1    # "off":I
    aget-byte v0, p0, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v3, 0x61

    if-ne v0, v3, :cond_62

    add-int/lit8 v0, p1, 0x1

    .end local p1    # "off":I
    .restart local v0    # "off":I
    aget-byte p1, p0, p1

    const/16 v3, 0x2d

    if-ne p1, v3, :cond_61

    add-int/lit8 p1, v0, 0x1

    .end local v0    # "off":I
    .restart local p1    # "off":I
    aget-byte v0, p0, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v3, 0x69

    if-ne v0, v3, :cond_62

    add-int/lit8 v0, p1, 0x1

    .end local p1    # "off":I
    .restart local v0    # "off":I
    aget-byte p1, p0, p1

    or-int/lit8 p1, p1, 0x20

    const/16 v3, 0x6e

    if-ne p1, v3, :cond_61

    add-int/lit8 p1, v0, 0x1

    .end local v0    # "off":I
    .restart local p1    # "off":I
    aget-byte v0, p0, v0

    or-int/lit8 v0, v0, 0x20

    const/16 v3, 0x66

    if-ne v0, v3, :cond_62

    aget-byte v0, p0, p1

    if-ne v0, v2, :cond_62

    goto :goto_63

    .end local p1    # "off":I
    .restart local v0    # "off":I
    :cond_61
    move p1, v0

    .end local v0    # "off":I
    .restart local p1    # "off":I
    :cond_62
    const/4 v1, 0x0

    :goto_63
    return v1
.end method

.method private blacklist isSignatureRelated([BII)Z
    .registers 10
    .param p1, "name"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 2116
    const/4 v0, 0x0

    .line 2119
    .local v0, "signatureRelated":Z
    add-int v1, p2, p3

    add-int/lit8 v1, v1, -0x3

    aget-byte v1, p1, v1

    const/16 v2, 0x73

    const/16 v3, 0x2e

    if-ne v1, v3, :cond_2d

    .line 2121
    add-int v1, p2, p3

    add-int/lit8 v1, v1, -0x2

    aget-byte v1, p1, v1

    or-int/lit8 v1, v1, 0x20

    .line 2122
    .local v1, "b1":I
    add-int v3, p2, p3

    add-int/lit8 v3, v3, -0x1

    aget-byte v3, p1, v3

    or-int/lit8 v3, v3, 0x20

    .line 2123
    .local v3, "b2":I
    const/16 v4, 0x65

    if-ne v1, v4, :cond_25

    const/16 v4, 0x63

    if-eq v3, v4, :cond_2b

    :cond_25
    if-ne v1, v2, :cond_2c

    const/16 v2, 0x66

    if-ne v3, v2, :cond_2c

    .line 2124
    :cond_2b
    const/4 v0, 0x1

    .line 2126
    .end local v1    # "b1":I
    .end local v3    # "b2":I
    :cond_2c
    goto :goto_5c

    :cond_2d
    add-int v1, p2, p3

    add-int/lit8 v1, v1, -0x4

    aget-byte v1, p1, v1

    if-ne v1, v3, :cond_2c

    .line 2128
    add-int v1, p2, p3

    add-int/lit8 v1, v1, -0x3

    aget-byte v1, p1, v1

    or-int/lit8 v1, v1, 0x20

    .line 2129
    .restart local v1    # "b1":I
    add-int v3, p2, p3

    add-int/lit8 v3, v3, -0x2

    aget-byte v3, p1, v3

    or-int/lit8 v3, v3, 0x20

    .line 2130
    .restart local v3    # "b2":I
    add-int v4, p2, p3

    add-int/lit8 v4, v4, -0x1

    aget-byte v4, p1, v4

    or-int/lit8 v4, v4, 0x20

    .line 2131
    .local v4, "b3":I
    const/16 v5, 0x72

    if-eq v1, v5, :cond_55

    const/16 v5, 0x64

    if-ne v1, v5, :cond_5c

    :cond_55
    if-ne v3, v2, :cond_5c

    const/16 v2, 0x61

    if-ne v4, v2, :cond_5c

    .line 2132
    const/4 v0, 0x1

    .line 2136
    .end local v1    # "b1":I
    .end local v3    # "b2":I
    .end local v4    # "b3":I
    :cond_5c
    :goto_5c
    nop

    .line 2141
    return v0
.end method

.method private static blacklist isZip64ExtBlockSizeValid(I)Z
    .registers 2
    .param p0, "blockSize"    # I

    .line 1495
    sparse-switch p0, :sswitch_data_8

    .line 1497
    const/4 v0, 0x0

    goto :goto_6

    .line 1496
    :sswitch_5
    const/4 v0, 0x1

    .line 1495
    :goto_6
    return v0

    nop

    :sswitch_data_8
    .sparse-switch
        0x8 -> :sswitch_5
        0x10 -> :sswitch_5
        0x18 -> :sswitch_5
        0x1c -> :sswitch_5
    .end sparse-switch
.end method

.method private blacklist nextEntryPos([BIII)I
    .registers 7
    .param p1, "cen"    # [B
    .param p2, "pos"    # I
    .param p3, "entryPos"    # I
    .param p4, "nlen"    # I

    .line 1993
    add-int v0, p3, p4

    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENCOM([BI)I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENEXT([BI)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private final blacklist readAt([BIIJ)I
    .registers 8
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .param p4, "pos"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1707
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    monitor-enter v0

    .line 1708
    :try_start_3
    iget-object v1, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, p4, p5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1709
    iget-object v1, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v1

    monitor-exit v0

    return v1

    .line 1710
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method private final blacklist readFullyAt([BIIJ)I
    .registers 10
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .param p4, "pos"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1691
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    monitor-enter v0

    .line 1692
    :try_start_3
    iget-object v1, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, p4, p5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1693
    move v1, p3

    .line 1694
    .local v1, "N":I
    :goto_9
    if-lez v1, :cond_1b

    .line 1695
    const/16 v2, 0x2000

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1696
    .local v2, "n":I
    iget-object v3, p0, Ljava/util/zip/ZipFile$Source;->zfile:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, p1, p2, v2}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 1697
    add-int/2addr p2, v2

    .line 1698
    sub-int/2addr v1, v2

    .line 1699
    .end local v2    # "n":I
    goto :goto_9

    .line 1701
    .end local v1    # "N":I
    :catchall_19
    move-exception v1

    goto :goto_1d

    .line 1700
    .restart local v1    # "N":I
    :cond_1b
    monitor-exit v0

    return p3

    .line 1701
    .end local v1    # "N":I
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw v1
.end method

.method static blacklist release(Ljava/util/zip/ZipFile$Source;)V
    .registers 4
    .param p0, "src"    # Ljava/util/zip/ZipFile$Source;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1614
    sget-object v0, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    monitor-enter v0

    .line 1615
    if-eqz p0, :cond_1a

    :try_start_5
    iget v1, p0, Ljava/util/zip/ZipFile$Source;->refs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ljava/util/zip/ZipFile$Source;->refs:I

    if-nez v1, :cond_1a

    .line 1616
    sget-object v1, Ljava/util/zip/ZipFile$Source;->files:Ljava/util/HashMap;

    iget-object v2, p0, Ljava/util/zip/ZipFile$Source;->key:Ljava/util/zip/ZipFile$Source$Key;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1617
    invoke-direct {p0}, Ljava/util/zip/ZipFile$Source;->close()V

    goto :goto_1a

    .line 1619
    :catchall_18
    move-exception v1

    goto :goto_1c

    :cond_1a
    :goto_1a
    monitor-exit v0

    .line 1620
    return-void

    .line 1619
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_18

    throw v1
.end method

.method private static blacklist zerror(Ljava/lang/String;)V
    .registers 2
    .param p0, "msg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/ZipException;
        }
    .end annotation

    .line 1997
    new-instance v0, Ljava/util/zip/ZipException;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist zipCoderForPos(I)Ljava/util/zip/ZipCoder;
    .registers 3
    .param p1, "pos"    # I

    .line 2050
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    invoke-virtual {v0}, Ljava/util/zip/ZipCoder;->isUTF8()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2051
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    return-object v0

    .line 2053
    :cond_b
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->cen:Ljava/nio/DirectByteBuffer;

    invoke-static {v0, p1}, Ljava/util/zip/ZipUtils;->CENFLG(Ljava/nio/DirectByteBuffer;I)I

    move-result v0

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_18

    .line 2054
    sget-object v0, Ljava/util/zip/ZipCoder;->UTF8:Ljava/util/zip/ZipCoder$UTF8ZipCoder;

    return-object v0

    .line 2056
    :cond_18
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    return-object v0
.end method

.method private blacklist zipCoderForPos([BI)Ljava/util/zip/ZipCoder;
    .registers 4
    .param p1, "cen"    # [B
    .param p2, "pos"    # I

    .line 2061
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    invoke-virtual {v0}, Ljava/util/zip/ZipCoder;->isUTF8()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2062
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    return-object v0

    .line 2064
    :cond_b
    invoke-static {p1, p2}, Ljava/util/zip/ZipUtils;->CENFLG([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_16

    .line 2065
    sget-object v0, Ljava/util/zip/ZipCoder;->UTF8:Ljava/util/zip/ZipCoder$UTF8ZipCoder;

    return-object v0

    .line 2067
    :cond_16
    iget-object v0, p0, Ljava/util/zip/ZipFile$Source;->zc:Ljava/util/zip/ZipCoder;

    return-object v0
.end method
