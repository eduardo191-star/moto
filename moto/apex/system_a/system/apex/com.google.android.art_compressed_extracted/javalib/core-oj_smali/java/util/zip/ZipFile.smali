.class public Ljava/util/zip/ZipFile;
.super Ljava/lang/Object;
.source "ZipFile.java"

# interfaces
.implements Ljava/util/zip/ZipConstants;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/zip/ZipFile$CleanableResource;,
        Ljava/util/zip/ZipFile$Source;,
        Ljava/util/zip/ZipFile$ZipFileInputStream;,
        Ljava/util/zip/ZipFile$ZipFileInflaterInputStream;,
        Ljava/util/zip/ZipFile$ZipEntryIterator;,
        Ljava/util/zip/ZipFile$EntrySpliterator;,
        Ljava/util/zip/ZipFile$InflaterCleanupAction;
    }
.end annotation


# static fields
.field private static final greylist-max-o DEFLATED:I = 0x8

.field private static final blacklist DISABLE_ZIP64_EXTRA_VALIDATION:Z = true

.field public static final whitelist test-api OPEN_DELETE:I = 0x4

.field public static final whitelist test-api OPEN_READ:I = 0x1

.field private static final greylist-max-o STORED:I


# instance fields
.field private volatile greylist-max-o closeRequested:Z

.field private blacklist lastEntryName:Ljava/lang/String;

.field private blacklist lastEntryPos:I

.field private final greylist-max-o name:Ljava/lang/String;

.field private final blacklist res:Ljava/util/zip/ZipFile$CleanableResource;
    .annotation runtime Ljdk/internal/vm/annotation/Stable;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$E6H00l6z3Lr623CYOBOGhMpxBB8(Ljava/util/zip/ZipFile;I)Ljava/util/jar/JarEntry;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/zip/ZipFile;->lambda$jarStream$1(I)Ljava/util/jar/JarEntry;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$ZHaIYBAblJk1_wjJIK_woaEGYTE(Ljava/util/zip/ZipFile;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/zip/ZipFile;->getEntryName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$ezC-4OQ_M11WsQ9SZfXtPWcxf2w(Ljava/util/zip/ZipFile;I)Ljava/util/zip/ZipEntry;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/zip/ZipFile;->lambda$stream$0(I)Ljava/util/zip/ZipEntry;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetres(Ljava/util/zip/ZipFile;)Ljava/util/zip/ZipFile$CleanableResource;
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mensureOpen(Ljava/util/zip/ZipFile;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mensureOpenOrZipException(Ljava/util/zip/ZipFile;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpenOrZipException()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/util/zip/ZipEntry;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Ljava/util/zip/ZipFile;->getZipEntry(Ljava/lang/String;I)Ljava/util/zip/ZipEntry;

    move-result-object p0

    return-object p0
.end method

.method public constructor whitelist test-api <init>(Ljava/io/File;)V
    .registers 3
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/ZipException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;I)V

    .line 218
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/io/File;I)V
    .registers 4
    .param p1, "file"    # Ljava/io/File;
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, p2, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;ILjava/nio/charset/Charset;)V

    .line 204
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/io/File;ILjava/nio/charset/Charset;)V
    .registers 5
    .param p1, "file"    # Ljava/io/File;
    .param p2, "mode"    # I
    .param p3, "charset"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;ILjava/nio/charset/Charset;Z)V

    .line 256
    return-void
.end method

.method public constructor blacklist <init>(Ljava/io/File;ILjava/nio/charset/Charset;Z)V
    .registers 13
    .param p1, "file"    # Ljava/io/File;
    .param p2, "mode"    # I
    .param p3, "charset"    # Ljava/nio/charset/Charset;
    .param p4, "enableZipPathValidator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 270
    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_37

    and-int/lit8 v0, p2, -0x6

    if-nez v0, :cond_37

    .line 275
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 276
    .local v0, "name":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v5, v1

    .line 289
    .end local p1    # "file":Ljava/io/File;
    .local v5, "file":Ljava/io/File;
    const-string p1, "charset"

    invoke-static {p3, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 291
    iput-object v0, p0, Ljava/util/zip/ZipFile;->name:Ljava/lang/String;

    .line 297
    if-eqz p4, :cond_27

    invoke-static {}, Ldalvik/system/ZipPathValidator;->isClear()Z

    move-result p1

    if-nez p1, :cond_27

    const/4 p1, 0x1

    :goto_25
    move v7, p1

    goto :goto_29

    :cond_27
    const/4 p1, 0x0

    goto :goto_25

    .line 298
    .local v7, "isZipPathValidatorEnabled":Z
    :goto_29
    new-instance v2, Ljava/util/zip/ZipFile$CleanableResource;

    .line 299
    invoke-static {p3}, Ljava/util/zip/ZipCoder;->get(Ljava/nio/charset/Charset;)Ljava/util/zip/ZipCoder;

    move-result-object v4

    move-object v3, p0

    move v6, p2

    .end local p2    # "mode":I
    .local v6, "mode":I
    invoke-direct/range {v2 .. v7}, Ljava/util/zip/ZipFile$CleanableResource;-><init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipCoder;Ljava/io/File;IZ)V

    iput-object v2, v3, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    .line 304
    return-void

    .line 270
    .end local v0    # "name":Ljava/lang/String;
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "mode":I
    .end local v7    # "isZipPathValidatorEnabled":Z
    .restart local p1    # "file":Ljava/io/File;
    .restart local p2    # "mode":I
    :cond_37
    move-object v3, p0

    move v6, p2

    .line 272
    .end local p2    # "mode":I
    .restart local v6    # "mode":I
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Illegal mode: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public constructor blacklist <init>(Ljava/io/File;IZ)V
    .registers 5
    .param p1, "file"    # Ljava/io/File;
    .param p2, "mode"    # I
    .param p3, "enableZipPathValidator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, p2, v0, p3}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;ILjava/nio/charset/Charset;Z)V

    .line 262
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/io/File;Ljava/nio/charset/Charset;)V
    .registers 4
    .param p1, "file"    # Ljava/io/File;
    .param p2, "charset"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;ILjava/nio/charset/Charset;)V

    .line 354
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;I)V

    .line 173
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/nio/charset/Charset;)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "charset"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, p2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;ILjava/nio/charset/Charset;)V

    .line 333
    return-void
.end method

.method private greylist-max-o ensureOpen()V
    .registers 3

    .line 924
    iget-boolean v0, p0, Ljava/util/zip/ZipFile;->closeRequested:Z

    if-nez v0, :cond_13

    .line 927
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    if-eqz v0, :cond_b

    .line 930
    return-void

    .line 928
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The object is not initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 925
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "zip file closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o ensureOpenOrZipException()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 933
    iget-boolean v0, p0, Ljava/util/zip/ZipFile;->closeRequested:Z

    if-nez v0, :cond_5

    .line 936
    return-void

    .line 934
    :cond_5
    new-instance v0, Ljava/util/zip/ZipException;

    const-string v1, "ZipFile closed"

    invoke-direct {v0, v1}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist entryNameStream()Ljava/util/stream/Stream;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 672
    monitor-enter p0

    .line 673
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 674
    new-instance v0, Ljava/util/zip/ZipFile$EntrySpliterator;

    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgettotal(Ljava/util/zip/ZipFile$Source;)I

    move-result v1

    new-instance v2, Ljava/util/zip/ZipFile$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Ljava/util/zip/ZipFile$$ExternalSyntheticLambda2;-><init>(Ljava/util/zip/ZipFile;)V

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3, v1, v2}, Ljava/util/zip/ZipFile$EntrySpliterator;-><init>(Ljava/util/zip/ZipFile;IILjava/util/function/IntFunction;)V

    invoke-static {v0, v3}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 676
    :catchall_1d
    move-exception v0

    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method private blacklist getEntryName(I)Ljava/lang/String;
    .registers 6
    .param p1, "pos"    # I

    .line 655
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetcen(Ljava/util/zip/ZipFile$Source;)Ljava/nio/DirectByteBuffer;

    move-result-object v0

    .line 656
    .local v0, "cen":Ljava/nio/DirectByteBuffer;
    invoke-static {v0, p1}, Ljava/util/zip/ZipUtils;->CENNAM(Ljava/nio/DirectByteBuffer;I)I

    move-result v1

    .line 657
    .local v1, "nlen":I
    iget-object v2, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v2, v2, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v2, p1}, Ljava/util/zip/ZipFile$Source;->-$$Nest$mzipCoderForPos(Ljava/util/zip/ZipFile$Source;I)Ljava/util/zip/ZipCoder;

    move-result-object v2

    .line 658
    .local v2, "zc":Ljava/util/zip/ZipCoder;
    add-int/lit8 v3, p1, 0x2e

    invoke-virtual {v2, v0, v3, v1}, Ljava/util/zip/ZipCoder;->toString(Ljava/nio/DirectByteBuffer;II)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private blacklist getManifestNum()I
    .registers 2

    .line 1153
    monitor-enter p0

    .line 1154
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 1155
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetmanifestNum(Ljava/util/zip/ZipFile$Source;)I

    move-result v0

    monitor-exit p0

    return v0

    .line 1156
    :catchall_e
    move-exception v0

    monitor-exit p0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_e

    throw v0
.end method

.method private blacklist getMetaInfVersions()[I
    .registers 2

    .line 1188
    monitor-enter p0

    .line 1189
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 1190
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetmetaVersions(Ljava/util/zip/ZipFile$Source;)[I

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 1191
    :catchall_e
    move-exception v0

    monitor-exit p0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_e

    throw v0
.end method

.method private blacklist getZipEntry(Ljava/lang/String;I)Ljava/util/zip/ZipEntry;
    .registers 13
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "pos"    # I

    .line 704
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetcen(Ljava/util/zip/ZipFile$Source;)Ljava/nio/DirectByteBuffer;

    move-result-object v0

    .line 705
    .local v0, "cen":Ljava/nio/DirectByteBuffer;
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENNAM(Ljava/nio/DirectByteBuffer;I)I

    move-result v1

    .line 706
    .local v1, "nlen":I
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENEXT(Ljava/nio/DirectByteBuffer;I)I

    move-result v2

    .line 707
    .local v2, "elen":I
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENCOM(Ljava/nio/DirectByteBuffer;I)I

    move-result v3

    .line 709
    .local v3, "clen":I
    iget-object v4, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v4, v4, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v4, p2}, Ljava/util/zip/ZipFile$Source;->-$$Nest$mzipCoderForPos(Ljava/util/zip/ZipFile$Source;I)Ljava/util/zip/ZipCoder;

    move-result-object v4

    .line 710
    .local v4, "zc":Ljava/util/zip/ZipCoder;
    if-eqz p1, :cond_4b

    .line 712
    if-lez v1, :cond_51

    .line 713
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    nop

    if-nez v5, :cond_51

    add-int/lit8 v5, p2, 0x2e

    add-int/2addr v5, v1

    .line 714
    invoke-virtual {v4, v0, v5}, Ljava/util/zip/ZipCoder;->hasTrailingSlash(Ljava/nio/DirectByteBuffer;I)Z

    move-result v5

    nop

    if-eqz v5, :cond_51

    .line 715
    const-string v5, "/"

    invoke-virtual {p1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_51

    .line 717
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x2f

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_51

    .line 721
    :cond_4b
    add-int/lit8 v5, p2, 0x2e

    invoke-virtual {v4, v0, v5, v1}, Ljava/util/zip/ZipCoder;->toString(Ljava/nio/DirectByteBuffer;II)Ljava/lang/String;

    move-result-object p1

    .line 724
    :cond_51
    :goto_51
    instance-of v5, p0, Ljava/util/jar/JarFile;

    if-eqz v5, :cond_5d

    .line 727
    move-object v5, p0

    check-cast v5, Ljava/util/jar/JarFile;

    invoke-virtual {v5, p1}, Ljava/util/jar/JarFile;->entryFor(Ljava/lang/String;)Ljava/util/jar/JarEntry;

    move-result-object v5

    .local v5, "e":Ljava/util/zip/ZipEntry;
    goto :goto_62

    .line 729
    .end local v5    # "e":Ljava/util/zip/ZipEntry;
    :cond_5d
    new-instance v5, Ljava/util/zip/ZipEntry;

    invoke-direct {v5, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 731
    .restart local v5    # "e":Ljava/util/zip/ZipEntry;
    :goto_62
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENFLG(Ljava/nio/DirectByteBuffer;I)I

    move-result v6

    iput v6, v5, Ljava/util/zip/ZipEntry;->flag:I

    .line 732
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENTIM(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v6

    iput-wide v6, v5, Ljava/util/zip/ZipEntry;->xdostime:J

    .line 733
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENCRC(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v6

    iput-wide v6, v5, Ljava/util/zip/ZipEntry;->crc:J

    .line 734
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENLEN(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v6

    iput-wide v6, v5, Ljava/util/zip/ZipEntry;->size:J

    .line 735
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENSIZ(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v6

    iput-wide v6, v5, Ljava/util/zip/ZipEntry;->csize:J

    .line 736
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENHOW(Ljava/nio/DirectByteBuffer;I)I

    move-result v6

    iput v6, v5, Ljava/util/zip/ZipEntry;->method:I

    .line 737
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENVEM_FA(Ljava/nio/DirectByteBuffer;I)I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_97

    .line 739
    invoke-static {v0, p2}, Ljava/util/zip/ZipUtils;->CENATX_PERMS(Ljava/nio/DirectByteBuffer;I)I

    move-result v6

    const v7, 0xffff

    and-int/2addr v6, v7

    iput v6, v5, Ljava/util/zip/ZipEntry;->extraAttributes:I

    .line 742
    :cond_97
    if-eqz v2, :cond_a6

    .line 743
    add-int/lit8 v6, p2, 0x2e

    add-int/2addr v6, v1

    .line 746
    .local v6, "start":I
    new-array v7, v2, [B

    .line 747
    .local v7, "bytes":[B
    const/4 v8, 0x0

    invoke-virtual {v0, v6, v7, v8, v2}, Ljava/nio/DirectByteBuffer;->get(I[BII)Ljava/nio/ByteBuffer;

    .line 748
    const/4 v9, 0x1

    invoke-virtual {v5, v7, v9, v8}, Ljava/util/zip/ZipEntry;->setExtra0([BZZ)V

    .line 751
    .end local v6    # "start":I
    .end local v7    # "bytes":[B
    :cond_a6
    if-eqz v3, :cond_b2

    .line 752
    add-int/lit8 v6, p2, 0x2e

    add-int/2addr v6, v1

    add-int/2addr v6, v2

    .line 753
    .restart local v6    # "start":I
    invoke-virtual {v4, v0, v6, v3}, Ljava/util/zip/ZipCoder;->toString(Ljava/nio/DirectByteBuffer;II)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Ljava/util/zip/ZipEntry;->comment:Ljava/lang/String;

    .line 755
    .end local v6    # "start":I
    :cond_b2
    iget-object v6, v5, Ljava/util/zip/ZipEntry;->name:Ljava/lang/String;

    iput-object v6, p0, Ljava/util/zip/ZipFile;->lastEntryName:Ljava/lang/String;

    .line 756
    iput p2, p0, Ljava/util/zip/ZipFile;->lastEntryPos:I

    .line 757
    return-object v5
.end method

.method private blacklist jarEntries()Ljava/util/Enumeration;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/util/jar/JarEntry;",
            ">;"
        }
    .end annotation

    .line 599
    monitor-enter p0

    .line 600
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 601
    new-instance v0, Ljava/util/zip/ZipFile$ZipEntryIterator;

    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgettotal(Ljava/util/zip/ZipFile$Source;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Ljava/util/zip/ZipFile$ZipEntryIterator;-><init>(Ljava/util/zip/ZipFile;I)V

    monitor-exit p0

    return-object v0

    .line 602
    :catchall_13
    move-exception v0

    monitor-exit p0
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_13

    throw v0
.end method

.method private blacklist jarStream()Ljava/util/stream/Stream;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/util/jar/JarEntry;",
            ">;"
        }
    .end annotation

    .line 690
    monitor-enter p0

    .line 691
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 692
    new-instance v0, Ljava/util/zip/ZipFile$EntrySpliterator;

    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgettotal(Ljava/util/zip/ZipFile$Source;)I

    move-result v1

    new-instance v2, Ljava/util/zip/ZipFile$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Ljava/util/zip/ZipFile$$ExternalSyntheticLambda1;-><init>(Ljava/util/zip/ZipFile;)V

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3, v1, v2}, Ljava/util/zip/ZipFile$EntrySpliterator;-><init>(Ljava/util/zip/ZipFile;IILjava/util/function/IntFunction;)V

    invoke-static {v0, v3}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 694
    :catchall_1d
    move-exception v0

    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method private synthetic blacklist lambda$jarStream$1(I)Ljava/util/jar/JarEntry;
    .registers 3
    .param p1, "pos"    # I

    .line 693
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Ljava/util/zip/ZipFile;->getZipEntry(Ljava/lang/String;I)Ljava/util/zip/ZipEntry;

    move-result-object v0

    check-cast v0, Ljava/util/jar/JarEntry;

    return-object v0
.end method

.method private synthetic blacklist lambda$stream$0(I)Ljava/util/zip/ZipEntry;
    .registers 3
    .param p1, "pos"    # I

    .line 648
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Ljava/util/zip/ZipFile;->getZipEntry(Ljava/lang/String;I)Ljava/util/zip/ZipEntry;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 905
    iget-boolean v0, p0, Ljava/util/zip/ZipFile;->closeRequested:Z

    if-eqz v0, :cond_5

    .line 906
    return-void

    .line 908
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/zip/ZipFile;->closeRequested:Z

    .line 910
    monitor-enter p0

    .line 915
    :try_start_9
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->close()V

    .line 916
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    invoke-virtual {v0}, Ljava/util/zip/ZipFile$CleanableResource;->clean()V
    :try_end_15
    .catch Ljava/io/UncheckedIOException; {:try_start_9 .. :try_end_15} :catch_1a
    .catchall {:try_start_9 .. :try_end_15} :catchall_18

    .line 919
    nop

    .line 920
    :try_start_16
    monitor-exit p0

    .line 921
    return-void

    .line 920
    :catchall_18
    move-exception v0

    goto :goto_21

    .line 917
    :catch_1a
    move-exception v0

    nop

    .line 918
    .local v0, "ioe":Ljava/io/UncheckedIOException;
    invoke-virtual {v0}, Ljava/io/UncheckedIOException;->getCause()Ljava/io/IOException;

    move-result-object v1

    .end local p0    # "this":Ljava/util/zip/ZipFile;
    throw v1

    .line 920
    .end local v0    # "ioe":Ljava/io/UncheckedIOException;
    .restart local p0    # "this":Ljava/util/zip/ZipFile;
    :goto_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_16 .. :try_end_22} :catchall_18

    throw v0
.end method

.method public whitelist test-api entries()Ljava/util/Enumeration;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "+",
            "Ljava/util/zip/ZipEntry;",
            ">;"
        }
    .end annotation

    .line 592
    monitor-enter p0

    .line 593
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 594
    new-instance v0, Ljava/util/zip/ZipFile$ZipEntryIterator;

    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgettotal(Ljava/util/zip/ZipFile$Source;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Ljava/util/zip/ZipFile$ZipEntryIterator;-><init>(Ljava/util/zip/ZipFile;I)V

    monitor-exit p0

    return-object v0

    .line 595
    :catchall_13
    move-exception v0

    monitor-exit p0
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_13

    throw v0
.end method

.method public whitelist test-api getComment()Ljava/lang/String;
    .registers 3

    .line 366
    monitor-enter p0

    .line 367
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 368
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetcomment(Ljava/util/zip/ZipFile$Source;)[B

    move-result-object v0

    if-nez v0, :cond_13

    .line 369
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 372
    :catchall_11
    move-exception v0

    goto :goto_29

    .line 371
    :cond_13
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetzc(Ljava/util/zip/ZipFile$Source;)Ljava/util/zip/ZipCoder;

    move-result-object v0

    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetcomment(Ljava/util/zip/ZipFile$Source;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/zip/ZipCoder;->toString([B)Ljava/lang/String;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 372
    :goto_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_11

    throw v0
.end method

.method public whitelist test-api getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;
    .registers 5
    .param p1, "name"    # Ljava/lang/String;

    .line 384
    const-string v0, "name"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 385
    const/4 v0, 0x0

    .line 386
    .local v0, "entry":Ljava/util/zip/ZipEntry;
    monitor-enter p0

    .line 387
    :try_start_7
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 388
    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    const/4 v2, 0x1

    invoke-static {v1, p1, v2}, Ljava/util/zip/ZipFile$Source;->-$$Nest$mgetEntryPos(Ljava/util/zip/ZipFile$Source;Ljava/lang/String;Z)I

    move-result v1

    .line 389
    .local v1, "pos":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1e

    .line 390
    invoke-direct {p0, p1, v1}, Ljava/util/zip/ZipFile;->getZipEntry(Ljava/lang/String;I)Ljava/util/zip/ZipEntry;

    move-result-object v2

    move-object v0, v2

    goto :goto_1e

    .line 392
    .end local v1    # "pos":I
    :catchall_1c
    move-exception v1

    goto :goto_20

    :cond_1e
    :goto_1e
    monitor-exit p0

    .line 393
    return-object v0

    .line 392
    :goto_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_1c

    throw v1
.end method

.method public whitelist test-api getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;
    .registers 11
    .param p1, "entry"    # Ljava/util/zip/ZipEntry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    const-string v0, "entry"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 414
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    .line 415
    .local v0, "zsrc":Ljava/util/zip/ZipFile$Source;
    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->istreams:Ljava/util/Set;

    .line 416
    .local v1, "istreams":Ljava/util/Set;, "Ljava/util/Set<Ljava/io/InputStream;>;"
    monitor-enter p0

    .line 417
    :try_start_e
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 418
    iget-object v2, p0, Ljava/util/zip/ZipFile;->lastEntryName:Ljava/lang/String;

    iget-object v3, p1, Ljava/util/zip/ZipEntry;->name:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 419
    iget v2, p0, Ljava/util/zip/ZipFile;->lastEntryPos:I

    .local v2, "pos":I
    goto :goto_27

    .line 454
    .end local v2    # "pos":I
    :catchall_1e
    move-exception v2

    goto :goto_82

    .line 421
    :cond_20
    iget-object v2, p1, Ljava/util/zip/ZipEntry;->name:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Ljava/util/zip/ZipFile$Source;->-$$Nest$mgetEntryPos(Ljava/util/zip/ZipFile$Source;Ljava/lang/String;Z)I

    move-result v2

    .line 423
    .restart local v2    # "pos":I
    :goto_27
    const/4 v3, -0x1

    if-ne v2, v3, :cond_2d

    .line 424
    monitor-exit p0

    const/4 v3, 0x0

    return-object v3

    .line 426
    :cond_2d
    new-instance v3, Ljava/util/zip/ZipFile$ZipFileInputStream;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetcen(Ljava/util/zip/ZipFile$Source;)Ljava/nio/DirectByteBuffer;

    move-result-object v4

    invoke-direct {v3, p0, v4, v2}, Ljava/util/zip/ZipFile$ZipFileInputStream;-><init>(Ljava/util/zip/ZipFile;Ljava/nio/DirectByteBuffer;I)V

    .line 427
    .local v3, "in":Ljava/util/zip/ZipFile$ZipFileInputStream;
    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetcen(Ljava/util/zip/ZipFile$Source;)Ljava/nio/DirectByteBuffer;

    move-result-object v4

    invoke-static {v4, v2}, Ljava/util/zip/ZipUtils;->CENHOW(Ljava/nio/DirectByteBuffer;I)I

    move-result v4

    sparse-switch v4, :sswitch_data_84

    .line 452
    new-instance v4, Ljava/util/zip/ZipException;

    const-string v5, "invalid compression method"

    invoke-direct {v4, v5}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    .end local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .end local v1    # "istreams":Ljava/util/Set;, "Ljava/util/Set<Ljava/io/InputStream;>;"
    .end local p0    # "this":Ljava/util/zip/ZipFile;
    .end local p1    # "entry":Ljava/util/zip/ZipEntry;
    throw v4

    .line 436
    .restart local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .restart local v1    # "istreams":Ljava/util/Set;, "Ljava/util/Set<Ljava/io/InputStream;>;"
    .restart local p0    # "this":Ljava/util/zip/ZipFile;
    .restart local p1    # "entry":Ljava/util/zip/ZipEntry;
    :sswitch_49
    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetcen(Ljava/util/zip/ZipFile$Source;)Ljava/nio/DirectByteBuffer;

    move-result-object v4

    invoke-static {v4, v2}, Ljava/util/zip/ZipUtils;->CENLEN(Ljava/nio/DirectByteBuffer;I)J

    move-result-wide v4

    const-wide/16 v6, 0x2

    add-long/2addr v4, v6

    .line 437
    .local v4, "size":J
    const-wide/32 v6, 0x10000

    cmp-long v6, v4, v6

    if-lez v6, :cond_5e

    .line 441
    const-wide/32 v4, 0x10000

    .line 443
    :cond_5e
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-gtz v6, :cond_66

    .line 444
    const-wide/16 v4, 0x1000

    .line 446
    :cond_66
    new-instance v6, Ljava/util/zip/ZipFile$ZipFileInflaterInputStream;

    iget-object v7, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    long-to-int v8, v4

    invoke-direct {v6, p0, v3, v7, v8}, Ljava/util/zip/ZipFile$ZipFileInflaterInputStream;-><init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipFile$ZipFileInputStream;Ljava/util/zip/ZipFile$CleanableResource;I)V

    .line 447
    .local v6, "is":Ljava/io/InputStream;
    monitor-enter v1
    :try_end_6f
    .catchall {:try_start_e .. :try_end_6f} :catchall_1e

    .line 448
    :try_start_6f
    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 449
    monitor-exit v1
    :try_end_73
    .catchall {:try_start_6f .. :try_end_73} :catchall_75

    .line 450
    :try_start_73
    monitor-exit p0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_1e

    return-object v6

    .line 449
    :catchall_75
    move-exception v7

    :try_start_76
    monitor-exit v1
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_75

    .end local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .end local v1    # "istreams":Ljava/util/Set;, "Ljava/util/Set<Ljava/io/InputStream;>;"
    .end local p0    # "this":Ljava/util/zip/ZipFile;
    .end local p1    # "entry":Ljava/util/zip/ZipEntry;
    :try_start_77
    throw v7

    .line 429
    .end local v4    # "size":J
    .end local v6    # "is":Ljava/io/InputStream;
    .restart local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .restart local v1    # "istreams":Ljava/util/Set;, "Ljava/util/Set<Ljava/io/InputStream;>;"
    .restart local p0    # "this":Ljava/util/zip/ZipFile;
    .restart local p1    # "entry":Ljava/util/zip/ZipEntry;
    :sswitch_78
    monitor-enter v1
    :try_end_79
    .catchall {:try_start_77 .. :try_end_79} :catchall_1e

    .line 430
    :try_start_79
    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 431
    monitor-exit v1
    :try_end_7d
    .catchall {:try_start_79 .. :try_end_7d} :catchall_7f

    .line 432
    :try_start_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_1e

    return-object v3

    .line 431
    :catchall_7f
    move-exception v4

    :try_start_80
    monitor-exit v1
    :try_end_81
    .catchall {:try_start_80 .. :try_end_81} :catchall_7f

    .end local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .end local v1    # "istreams":Ljava/util/Set;, "Ljava/util/Set<Ljava/io/InputStream;>;"
    .end local p0    # "this":Ljava/util/zip/ZipFile;
    .end local p1    # "entry":Ljava/util/zip/ZipEntry;
    :try_start_81
    throw v4

    .line 454
    .end local v2    # "pos":I
    .end local v3    # "in":Ljava/util/zip/ZipFile$ZipFileInputStream;
    .restart local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .restart local v1    # "istreams":Ljava/util/Set;, "Ljava/util/Set<Ljava/io/InputStream;>;"
    .restart local p0    # "this":Ljava/util/zip/ZipFile;
    .restart local p1    # "entry":Ljava/util/zip/ZipEntry;
    :goto_82
    monitor-exit p0
    :try_end_83
    .catchall {:try_start_81 .. :try_end_83} :catchall_1e

    throw v2

    :sswitch_data_84
    .sparse-switch
        0x0 -> :sswitch_78
        0x8 -> :sswitch_49
    .end sparse-switch
.end method

.method protected blacklist getManifestAndSignatureRelatedFiles()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1126
    monitor-enter p0

    .line 1127
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 1128
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    .line 1129
    .local v0, "zsrc":Ljava/util/zip/ZipFile$Source;
    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetsignatureMetaNames(Ljava/util/zip/ZipFile$Source;)[I

    move-result-object v1

    .line 1130
    .local v1, "metanames":[I
    const/4 v2, 0x0

    .line 1131
    .local v2, "files":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetmanifestPos(Ljava/util/zip/ZipFile$Source;)I

    move-result v3

    if-ltz v3, :cond_27

    .line 1132
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v3

    .line 1133
    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetmanifestPos(Ljava/util/zip/ZipFile$Source;)I

    move-result v3

    invoke-direct {p0, v3}, Ljava/util/zip/ZipFile;->getEntryName(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    .line 1144
    .end local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .end local v1    # "metanames":[I
    .end local v2    # "files":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_25
    move-exception v0

    goto :goto_4b

    .line 1135
    .restart local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .restart local v1    # "metanames":[I
    .restart local v2    # "files":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_27
    :goto_27
    if-eqz v1, :cond_41

    .line 1136
    if-nez v2, :cond_31

    .line 1137
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v3

    .line 1139
    :cond_31
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_32
    array-length v4, v1

    if-ge v3, v4, :cond_41

    .line 1140
    aget v4, v1, v3

    invoke-direct {p0, v4}, Ljava/util/zip/ZipFile;->getEntryName(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1139
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    .line 1143
    .end local v3    # "i":I
    :cond_41
    if-nez v2, :cond_48

    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v3

    goto :goto_49

    :cond_48
    move-object v3, v2

    :goto_49
    monitor-exit p0

    return-object v3

    .line 1144
    .end local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .end local v1    # "metanames":[I
    .end local v2    # "files":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_1 .. :try_end_4c} :catchall_25

    throw v0
.end method

.method protected blacklist getManifestName(Z)Ljava/lang/String;
    .registers 5
    .param p1, "onlyIfSignatureRelatedFiles"    # Z

    .line 1169
    monitor-enter p0

    .line 1170
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 1171
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    .line 1172
    .local v0, "zsrc":Ljava/util/zip/ZipFile$Source;
    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetmanifestPos(Ljava/util/zip/ZipFile$Source;)I

    move-result v1

    .line 1173
    .local v1, "pos":I
    if-ltz v1, :cond_1f

    if-eqz p1, :cond_16

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetsignatureMetaNames(Ljava/util/zip/ZipFile$Source;)[I

    move-result-object v2

    if-eqz v2, :cond_1f

    :cond_16
    goto :goto_19

    .line 1176
    .end local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .end local v1    # "pos":I
    :catchall_17
    move-exception v0

    goto :goto_22

    .line 1174
    .restart local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .restart local v1    # "pos":I
    :goto_19
    invoke-direct {p0, v1}, Ljava/util/zip/ZipFile;->getEntryName(I)Ljava/lang/String;

    move-result-object v2

    monitor-exit p0

    return-object v2

    .line 1176
    .end local v0    # "zsrc":Ljava/util/zip/ZipFile$Source;
    .end local v1    # "pos":I
    :cond_1f
    monitor-exit p0

    .line 1177
    const/4 v0, 0x0

    return-object v0

    .line 1176
    :goto_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_17

    throw v0
.end method

.method public whitelist test-api getName()Ljava/lang/String;
    .registers 2

    .line 534
    iget-object v0, p0, Ljava/util/zip/ZipFile;->name:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 767
    monitor-enter p0

    .line 768
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 769
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgettotal(Ljava/util/zip/ZipFile$Source;)I

    move-result v0

    monitor-exit p0

    return v0

    .line 770
    :catchall_e
    move-exception v0

    monitor-exit p0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_e

    throw v0
.end method

.method public greylist-max-o startsWithLocHeader()Z
    .registers 2

    .line 1115
    iget-object v0, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v0, v0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v0}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgetstartsWithLoc(Ljava/util/zip/ZipFile$Source;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api stream()Ljava/util/stream/Stream;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "+",
            "Ljava/util/zip/ZipEntry;",
            ">;"
        }
    .end annotation

    .line 645
    monitor-enter p0

    .line 646
    :try_start_1
    invoke-direct {p0}, Ljava/util/zip/ZipFile;->ensureOpen()V

    .line 647
    new-instance v0, Ljava/util/zip/ZipFile$EntrySpliterator;

    iget-object v1, p0, Ljava/util/zip/ZipFile;->res:Ljava/util/zip/ZipFile$CleanableResource;

    iget-object v1, v1, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v1}, Ljava/util/zip/ZipFile$Source;->-$$Nest$fgettotal(Ljava/util/zip/ZipFile$Source;)I

    move-result v1

    new-instance v2, Ljava/util/zip/ZipFile$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Ljava/util/zip/ZipFile$$ExternalSyntheticLambda0;-><init>(Ljava/util/zip/ZipFile;)V

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3, v1, v2}, Ljava/util/zip/ZipFile$EntrySpliterator;-><init>(Ljava/util/zip/ZipFile;IILjava/util/function/IntFunction;)V

    invoke-static {v0, v3}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    monitor-exit p0

    return-object v0

    .line 649
    :catchall_1d
    move-exception v0

    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_1d

    throw v0
.end method
