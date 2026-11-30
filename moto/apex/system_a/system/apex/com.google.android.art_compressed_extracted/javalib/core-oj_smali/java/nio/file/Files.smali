.class public final Ljava/nio/file/Files;
.super Ljava/lang/Object;
.source "Files.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/nio/file/Files$AcceptAllFilter;,
        Ljava/nio/file/Files$FileTypeDetectors;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o BUFFER_SIZE:I = 0x2000

.field private static final blacklist DEFAULT_CREATE_OPTIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/nio/file/OpenOption;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;

.field private static final greylist-max-o MAX_BUFFER_SIZE:I = 0x7ffffff7


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 94
    nop

    .line 609
    sget-object v0, Ljava/nio/file/StandardOpenOption;->CREATE_NEW:Ljava/nio/file/StandardOpenOption;

    sget-object v1, Ljava/nio/file/StandardOpenOption;->WRITE:Ljava/nio/file/StandardOpenOption;

    .line 610
    invoke-static {v0, v1}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Ljava/nio/file/Files;->DEFAULT_CREATE_OPTIONS:Ljava/util/Set;

    .line 3141
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljava/nio/file/Files;->JLA:Ljava/lang/JavaLangAccess;

    return-void
.end method

.method private constructor greylist-max-o <init>()V
    .registers 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static greylist-max-o asUncheckedRunnable(Ljava/io/Closeable;)Ljava/lang/Runnable;
    .registers 2
    .param p0, "c"    # Ljava/io/Closeable;

    .line 109
    new-instance v0, Ljava/nio/file/Files$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Ljava/nio/file/Files$$ExternalSyntheticLambda0;-><init>(Ljava/io/Closeable;)V

    return-object v0
.end method

.method public static varargs whitelist test-api copy(Ljava/io/InputStream;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)J
    .registers 9
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "target"    # Ljava/nio/file/Path;
    .param p2, "options"    # [Ljava/nio/file/CopyOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3044
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3047
    const/4 v0, 0x0

    .line 3048
    .local v0, "replaceExisting":Z
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_34

    aget-object v4, p2, v3

    .line 3049
    .local v4, "opt":Ljava/nio/file/CopyOption;
    sget-object v5, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    if-ne v4, v5, :cond_13

    .line 3050
    const/4 v0, 0x1

    .line 3048
    .end local v4    # "opt":Ljava/nio/file/CopyOption;
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 3052
    .restart local v4    # "opt":Ljava/nio/file/CopyOption;
    :cond_13
    if-nez v4, :cond_1d

    .line 3053
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "options contains \'null\'"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3055
    :cond_1d
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " not supported"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3061
    .end local v4    # "opt":Ljava/nio/file/CopyOption;
    :cond_34
    const/4 v1, 0x0

    .line 3062
    .local v1, "se":Ljava/lang/SecurityException;
    if-eqz v0, :cond_3d

    .line 3064
    :try_start_37
    invoke-static {p1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_3a
    .catch Ljava/lang/SecurityException; {:try_start_37 .. :try_end_3a} :catch_3b

    .line 3067
    goto :goto_3d

    .line 3065
    :catch_3b
    move-exception v3

    .line 3066
    .local v3, "x":Ljava/lang/SecurityException;
    move-object v1, v3

    .line 3076
    .end local v3    # "x":Ljava/lang/SecurityException;
    :cond_3d
    :goto_3d
    const/4 v3, 0x2

    :try_start_3e
    new-array v3, v3, [Ljava/nio/file/OpenOption;

    sget-object v4, Ljava/nio/file/StandardOpenOption;->CREATE_NEW:Ljava/nio/file/StandardOpenOption;

    aput-object v4, v3, v2

    sget-object v2, Ljava/nio/file/StandardOpenOption;->WRITE:Ljava/nio/file/StandardOpenOption;

    const/4 v4, 0x1

    aput-object v2, v3, v4

    invoke-static {p1, v3}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v2
    :try_end_4d
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_3e .. :try_end_4d} :catch_65

    .line 3083
    .local v2, "ostream":Ljava/io/OutputStream;
    nop

    .line 3086
    move-object v3, v2

    .line 3087
    .local v3, "out":Ljava/io/OutputStream;
    :try_start_4f
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->transferTo(Ljava/io/OutputStream;)J

    move-result-wide v4
    :try_end_53
    .catchall {:try_start_4f .. :try_end_53} :catchall_59

    .line 3088
    if-eqz v3, :cond_58

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 3087
    :cond_58
    return-wide v4

    .line 3086
    :catchall_59
    move-exception v4

    if-eqz v3, :cond_64

    :try_start_5c
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_64

    :catchall_60
    move-exception v5

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_64
    :goto_64
    throw v4

    .line 3078
    .end local v2    # "ostream":Ljava/io/OutputStream;
    .end local v3    # "out":Ljava/io/OutputStream;
    :catch_65
    move-exception v2

    .line 3079
    .local v2, "x":Ljava/nio/file/FileAlreadyExistsException;
    if-eqz v1, :cond_69

    .line 3080
    throw v1

    .line 3082
    :cond_69
    throw v2
.end method

.method public static whitelist test-api copy(Ljava/nio/file/Path;Ljava/io/OutputStream;)J
    .registers 5
    .param p0, "source"    # Ljava/nio/file/Path;
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3126
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3128
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v0

    .line 3129
    .local v0, "in":Ljava/io/InputStream;
    :try_start_a
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->transferTo(Ljava/io/OutputStream;)J

    move-result-wide v1
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    .line 3130
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 3129
    return-wide v1

    .line 3128
    :catchall_12
    move-exception v1

    if-eqz v0, :cond_1d

    :try_start_15
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1d

    :catchall_19
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_1d
    throw v1
.end method

.method public static varargs whitelist test-api copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    .registers 5
    .param p0, "source"    # Ljava/nio/file/Path;
    .param p1, "target"    # Ljava/nio/file/Path;
    .param p2, "options"    # [Ljava/nio/file/CopyOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1292
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    .line 1293
    .local v0, "provider":Ljava/nio/file/spi/FileSystemProvider;
    invoke-static {p1}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v1

    if-ne v1, v0, :cond_e

    .line 1295
    invoke-virtual {v0, p0, p1, p2}, Ljava/nio/file/spi/FileSystemProvider;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)V

    goto :goto_11

    .line 1298
    :cond_e
    invoke-static {p0, p1, p2}, Ljava/nio/file/CopyMoveHelper;->copyToForeignTarget(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)V

    .line 1300
    :goto_11
    return-object p1
.end method

.method private static varargs blacklist createAndCheckIsDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)V
    .registers 4
    .param p0, "dir"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 797
    .local p1, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    :try_start_0
    invoke-static {p0, p1}, Ljava/nio/file/Files;->createDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_3
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_0 .. :try_end_3} :catch_4

    .line 801
    goto :goto_11

    .line 798
    :catch_4
    move-exception v0

    .line 799
    .local v0, "x":Ljava/nio/file/FileAlreadyExistsException;
    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 802
    .end local v0    # "x":Ljava/nio/file/FileAlreadyExistsException;
    :goto_11
    return-void

    .line 800
    .restart local v0    # "x":Ljava/nio/file/FileAlreadyExistsException;
    :cond_12
    throw v0
.end method

.method private static blacklist createBufferedReaderLinesStream(Ljava/io/BufferedReader;)Ljava/util/stream/Stream;
    .registers 4
    .param p0, "br"    # Ljava/io/BufferedReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4097
    :try_start_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->lines()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {p0}, Ljava/nio/file/Files;->asUncheckedRunnable(Ljava/io/Closeable;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/BaseStream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Stream;
    :try_end_e
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_e} :catch_f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_e} :catch_f

    return-object v0

    .line 4098
    :catch_f
    move-exception v0

    .line 4100
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_10
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_13} :catch_14

    .line 4106
    goto :goto_1a

    .line 4101
    :catch_14
    move-exception v1

    .line 4103
    .local v1, "ex":Ljava/io/IOException;
    :try_start_15
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    .line 4105
    goto :goto_1a

    .line 4104
    :catchall_19
    move-exception v2

    .line 4107
    .end local v1    # "ex":Ljava/io/IOException;
    :goto_1a
    throw v0
.end method

.method public static varargs whitelist test-api createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 8
    .param p0, "dir"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 743
    .local p1, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    :try_start_0
    invoke-static {p0, p1}, Ljava/nio/file/Files;->createAndCheckIsDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)V
    :try_end_3
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_0 .. :try_end_3} :catch_55
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    .line 744
    return-object p0

    .line 748
    :catch_4
    move-exception v0

    .line 751
    const/4 v0, 0x0

    .line 753
    .local v0, "se":Ljava/lang/SecurityException;
    :try_start_6
    invoke-interface {p0}, Ljava/nio/file/Path;->toAbsolutePath()Ljava/nio/file/Path;

    move-result-object v1
    :try_end_a
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_a} :catch_c

    move-object p0, v1

    .line 757
    goto :goto_e

    .line 754
    :catch_c
    move-exception v1

    .line 756
    .local v1, "x":Ljava/lang/SecurityException;
    move-object v0, v1

    .line 759
    .end local v1    # "x":Ljava/lang/SecurityException;
    :goto_e
    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v1

    .line 760
    .local v1, "parent":Ljava/nio/file/Path;
    :goto_12
    if-eqz v1, :cond_25

    .line 762
    :try_start_14
    invoke-static {v1}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/nio/file/AccessMode;

    invoke-virtual {v2, v1, v3}, Ljava/nio/file/spi/FileSystemProvider;->checkAccess(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)V
    :try_end_1e
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_14 .. :try_end_1e} :catch_1f

    .line 763
    goto :goto_25

    .line 764
    :catch_1f
    move-exception v2

    .line 767
    invoke-interface {v1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v1

    goto :goto_12

    .line 769
    :cond_25
    :goto_25
    if-nez v1, :cond_37

    .line 771
    if-nez v0, :cond_36

    .line 772
    new-instance v2, Ljava/nio/file/FileSystemException;

    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "Unable to determine if root directory exists"

    invoke-direct {v2, v3, v4, v5}, Ljava/nio/file/FileSystemException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    .line 775
    :cond_36
    throw v0

    .line 780
    :cond_37
    move-object v2, v1

    .line 781
    .local v2, "child":Ljava/nio/file/Path;
    invoke-interface {v1, p0}, Ljava/nio/file/Path;->relativize(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v3

    invoke-interface {v3}, Ljava/nio/file/Path;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_40
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_54

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/file/Path;

    .line 782
    .local v4, "name":Ljava/nio/file/Path;
    invoke-interface {v2, v4}, Ljava/nio/file/Path;->resolve(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v2

    .line 783
    invoke-static {v2, p1}, Ljava/nio/file/Files;->createAndCheckIsDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)V

    .line 784
    .end local v4    # "name":Ljava/nio/file/Path;
    goto :goto_40

    .line 785
    :cond_54
    return-object p0

    .line 745
    .end local v0    # "se":Ljava/lang/SecurityException;
    .end local v1    # "parent":Ljava/nio/file/Path;
    .end local v2    # "child":Ljava/nio/file/Path;
    :catch_55
    move-exception v0

    .line 747
    .local v0, "x":Ljava/nio/file/FileAlreadyExistsException;
    throw v0
.end method

.method public static varargs whitelist test-api createDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 3
    .param p0, "dir"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 690
    .local p1, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/nio/file/spi/FileSystemProvider;->createDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)V

    .line 691
    return-object p0
.end method

.method public static varargs whitelist test-api createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 648
    .local p1, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    sget-object v0, Ljava/nio/file/Files;->DEFAULT_CREATE_OPTIONS:Ljava/util/Set;

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->newByteChannel(Ljava/nio/file/Path;Ljava/util/Set;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/channels/Channel;->close()V

    .line 649
    return-object p0
.end method

.method private static blacklist createFileChannelLinesStream(Ljava/nio/channels/FileChannel;Ljava/nio/charset/Charset;)Ljava/util/stream/Stream;
    .registers 7
    .param p0, "fc"    # Ljava/nio/channels/FileChannel;
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/channels/FileChannel;",
            "Ljava/nio/charset/Charset;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4073
    :try_start_0
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v0

    .line 4076
    .local v0, "length":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_29

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_29

    .line 4077
    new-instance v2, Ljava/nio/file/FileChannelLinesSpliterator;

    long-to-int v3, v0

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, v4, v3}, Ljava/nio/file/FileChannelLinesSpliterator;-><init>(Ljava/nio/channels/FileChannel;Ljava/nio/charset/Charset;II)V

    .line 4078
    .local v2, "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/lang/String;>;"
    invoke-static {v2, v4}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v3

    .line 4079
    invoke-static {p0}, Ljava/nio/file/Files;->asUncheckedRunnable(Ljava/io/Closeable;)Ljava/lang/Runnable;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/BaseStream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;

    move-result-object v3

    check-cast v3, Ljava/util/stream/Stream;
    :try_end_26
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_26} :catch_27
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_26} :catch_27
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_26} :catch_27

    .line 4078
    return-object v3

    .line 4081
    .end local v0    # "length":J
    .end local v2    # "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/lang/String;>;"
    :catch_27
    move-exception v0

    goto :goto_2c

    .line 4091
    :cond_29
    nop

    .line 4092
    const/4 v0, 0x0

    return-object v0

    .line 4081
    :goto_2c
    nop

    .line 4083
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_2d
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_31

    .line 4089
    goto :goto_37

    .line 4084
    :catch_31
    move-exception v1

    .line 4086
    .local v1, "ex":Ljava/io/IOException;
    :try_start_32
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    .line 4088
    goto :goto_37

    .line 4087
    :catchall_36
    move-exception v2

    .line 4090
    .end local v1    # "ex":Ljava/io/IOException;
    :goto_37
    throw v0
.end method

.method public static whitelist test-api createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;
    .registers 3
    .param p0, "link"    # Ljava/nio/file/Path;
    .param p1, "existing"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1102
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/nio/file/spi/FileSystemProvider;->createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 1103
    return-object p0
.end method

.method public static varargs whitelist test-api createSymbolicLink(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "link"    # Ljava/nio/file/Path;
    .param p1, "target"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1059
    .local p2, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Ljava/nio/file/spi/FileSystemProvider;->createSymbolicLink(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)V

    .line 1060
    return-object p0
.end method

.method public static varargs whitelist test-api createTempDirectory(Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 3
    .param p0, "prefix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1007
    .local p1, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Ljava/nio/file/TempFileHelper;->createTempDirectory(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api createTempDirectory(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "dir"    # Ljava/nio/file/Path;
    .param p1, "prefix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/String;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 966
    .local p2, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/nio/file/Path;

    invoke-static {v0, p1, p2}, Ljava/nio/file/TempFileHelper;->createTempDirectory(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api createTempFile(Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "prefix"    # Ljava/lang/String;
    .param p1, "suffix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 913
    .local p2, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2}, Ljava/nio/file/TempFileHelper;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    .registers 5
    .param p0, "dir"    # Ljava/nio/file/Path;
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "suffix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 868
    .local p3, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/nio/file/Path;

    invoke-static {v0, p1, p2, p3}, Ljava/nio/file/TempFileHelper;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api delete(Ljava/nio/file/Path;)V
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1142
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/file/spi/FileSystemProvider;->delete(Ljava/nio/file/Path;)V

    .line 1143
    return-void
.end method

.method public static whitelist test-api deleteIfExists(Ljava/nio/file/Path;)Z
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1181
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/file/spi/FileSystemProvider;->deleteIfExists(Ljava/nio/file/Path;)Z

    move-result v0

    return v0
.end method

.method public static varargs whitelist test-api exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z
    .registers 5
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/LinkOption;

    .line 2437
    array-length v0, p1

    if-nez v0, :cond_13

    .line 2438
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    .line 2439
    .local v0, "provider":Ljava/nio/file/spi/FileSystemProvider;
    instance-of v1, v0, Lsun/nio/fs/AbstractFileSystemProvider;

    if-eqz v1, :cond_13

    .line 2440
    move-object v1, v0

    check-cast v1, Lsun/nio/fs/AbstractFileSystemProvider;

    invoke-virtual {v1, p0}, Lsun/nio/fs/AbstractFileSystemProvider;->exists(Ljava/nio/file/Path;)Z

    move-result v1

    return v1

    .line 2444
    .end local v0    # "provider":Ljava/nio/file/spi/FileSystemProvider;
    :cond_13
    const/4 v0, 0x0

    :try_start_14
    invoke-static {p1}, Ljava/nio/file/Files;->followLinks([Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 2445
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v1

    new-array v2, v0, [Ljava/nio/file/AccessMode;

    invoke-virtual {v1, p0, v2}, Ljava/nio/file/spi/FileSystemProvider;->checkAccess(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)V

    goto :goto_31

    .line 2453
    :catch_24
    move-exception v1

    goto :goto_33

    .line 2448
    :cond_26
    const-class v1, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {p0, v1, v2}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_31} :catch_24

    .line 2452
    :goto_31
    const/4 v0, 0x1

    return v0

    .line 2453
    :goto_33
    nop

    .line 2455
    .local v1, "x":Ljava/io/IOException;
    return v0
.end method

.method public static varargs whitelist test-api find(Ljava/nio/file/Path;ILjava/util/function/BiPredicate;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;
    .registers 8
    .param p0, "start"    # Ljava/nio/file/Path;
    .param p1, "maxDepth"    # I
    .param p3, "options"    # [Ljava/nio/file/FileVisitOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "I",
            "Ljava/util/function/BiPredicate<",
            "Ljava/nio/file/Path;",
            "Ljava/nio/file/attribute/BasicFileAttributes;",
            ">;[",
            "Ljava/nio/file/FileVisitOption;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3961
    .local p2, "matcher":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/nio/file/Path;Ljava/nio/file/attribute/BasicFileAttributes;>;"
    new-instance v0, Ljava/nio/file/FileTreeIterator;

    invoke-direct {v0, p0, p1, p3}, Ljava/nio/file/FileTreeIterator;-><init>(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)V

    .line 3963
    .local v0, "iterator":Ljava/nio/file/FileTreeIterator;
    nop

    .line 3964
    const/4 v1, 0x1

    :try_start_7
    invoke-static {v0, v1}, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;

    move-result-object v1

    .line 3965
    .local v1, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/nio/file/FileTreeWalker$Event;>;"
    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v2

    .line 3966
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Ljava/nio/file/Files$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Ljava/nio/file/Files$$ExternalSyntheticLambda1;-><init>(Ljava/nio/file/FileTreeIterator;)V

    invoke-interface {v2, v3}, Ljava/util/stream/BaseStream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;

    move-result-object v2

    check-cast v2, Ljava/util/stream/Stream;

    new-instance v3, Ljava/nio/file/Files$$ExternalSyntheticLambda2;

    invoke-direct {v3, p2}, Ljava/nio/file/Files$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/BiPredicate;)V

    .line 3967
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Ljava/nio/file/Files$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Ljava/nio/file/Files$$ExternalSyntheticLambda3;-><init>()V

    .line 3968
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2
    :try_end_30
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_30} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_30} :catch_31

    .line 3965
    return-object v2

    .line 3969
    .end local v1    # "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/nio/file/FileTreeWalker$Event;>;"
    :catch_31
    move-exception v1

    .line 3970
    .local v1, "e":Ljava/lang/Throwable;
    invoke-virtual {v0}, Ljava/nio/file/FileTreeIterator;->close()V

    .line 3971
    throw v1
.end method

.method private static varargs blacklist followLinks([Ljava/nio/file/LinkOption;)Z
    .registers 6
    .param p0, "options"    # [Ljava/nio/file/LinkOption;

    .line 2395
    const/4 v0, 0x1

    .line 2396
    .local v0, "followLinks":Z
    array-length v1, p0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v1, :cond_20

    aget-object v3, p0, v2

    .line 2397
    .local v3, "opt":Ljava/nio/file/LinkOption;
    sget-object v4, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    if-ne v3, v4, :cond_10

    .line 2398
    const/4 v0, 0x0

    .line 2399
    nop

    .line 2396
    .end local v3    # "opt":Ljava/nio/file/LinkOption;
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 2401
    .restart local v3    # "opt":Ljava/nio/file/LinkOption;
    :cond_10
    if-nez v3, :cond_18

    .line 2402
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 2403
    :cond_18
    new-instance v1, Ljava/lang/AssertionError;

    const-string v2, "Should not get here"

    invoke-direct {v1, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1

    .line 2405
    .end local v3    # "opt":Ljava/nio/file/LinkOption;
    :cond_20
    return v0
.end method

.method public static varargs whitelist test-api getAttribute(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/lang/Object;
    .registers 7
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "attribute"    # Ljava/lang/String;
    .param p2, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1894
    const/16 v0, 0x2a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_34

    const/16 v0, 0x2c

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_34

    .line 1896
    invoke-static {p0, p1, p2}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/util/Map;

    move-result-object v0

    .line 1897
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    nop

    .line 1899
    const/16 v1, 0x3a

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 1900
    .local v1, "pos":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_20

    .line 1901
    move-object v2, p1

    .local v2, "name":Ljava/lang/String;
    goto :goto_2f

    .line 1903
    .end local v2    # "name":Ljava/lang/String;
    :cond_20
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v1, v2, :cond_29

    const-string v2, ""

    goto :goto_2f

    :cond_29
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 1905
    .restart local v2    # "name":Ljava/lang/String;
    :goto_2f
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 1895
    .end local v0    # "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v1    # "pos":I
    .end local v2    # "name":Ljava/lang/String;
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static varargs whitelist test-api getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p2, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V::",
            "Ljava/nio/file/attribute/FileAttributeView;",
            ">(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/Class<",
            "TV;>;[",
            "Ljava/nio/file/LinkOption;",
            ")TV;"
        }
    .end annotation

    .line 1701
    .local p1, "type":Ljava/lang/Class;, "Ljava/lang/Class<TV;>;"
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Ljava/nio/file/spi/FileSystemProvider;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api getFileStore(Ljava/nio/file/Path;)Ljava/nio/file/FileStore;
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1488
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/file/spi/FileSystemProvider;->getFileStore(Ljava/nio/file/Path;)Ljava/nio/file/FileStore;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2315
    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api getOwner(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/UserPrincipal;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2111
    nop

    .line 2112
    const-class v0, Ljava/nio/file/attribute/FileOwnerAttributeView;

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/FileOwnerAttributeView;

    .line 2113
    .local v0, "view":Ljava/nio/file/attribute/FileOwnerAttributeView;
    if-eqz v0, :cond_10

    .line 2115
    invoke-interface {v0}, Ljava/nio/file/attribute/FileOwnerAttributeView;->getOwner()Ljava/nio/file/attribute/UserPrincipal;

    move-result-object v1

    return-object v1

    .line 2114
    :cond_10
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v1
.end method

.method public static varargs whitelist test-api getPosixFilePermissions(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/util/Set;
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/LinkOption;",
            ")",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2038
    const-class v0, Ljava/nio/file/attribute/PosixFileAttributes;

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/PosixFileAttributes;

    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->permissions()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private static varargs blacklist isAccessible(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)Z
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "modes"    # [Ljava/nio/file/AccessMode;

    .line 2515
    :try_start_0
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/nio/file/spi/FileSystemProvider;->checkAccess(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_9

    .line 2516
    const/4 v0, 0x1

    return v0

    .line 2517
    :catch_9
    move-exception v0

    .line 2518
    .local v0, "x":Ljava/io/IOException;
    const/4 v1, 0x0

    return v1
.end method

.method public static varargs whitelist test-api isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/LinkOption;

    .line 2228
    array-length v0, p1

    if-nez v0, :cond_13

    .line 2229
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    .line 2230
    .local v0, "provider":Ljava/nio/file/spi/FileSystemProvider;
    instance-of v1, v0, Lsun/nio/fs/AbstractFileSystemProvider;

    if-eqz v1, :cond_13

    .line 2231
    move-object v1, v0

    check-cast v1, Lsun/nio/fs/AbstractFileSystemProvider;

    invoke-virtual {v1, p0}, Lsun/nio/fs/AbstractFileSystemProvider;->isDirectory(Ljava/nio/file/Path;)Z

    move-result v1

    return v1

    .line 2235
    .end local v0    # "provider":Ljava/nio/file/spi/FileSystemProvider;
    :cond_13
    :try_start_13
    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v0
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1d} :catch_1e

    return v0

    .line 2236
    :catch_1e
    move-exception v0

    .line 2237
    .local v0, "ioe":Ljava/io/IOException;
    const/4 v1, 0x0

    return v1
.end method

.method public static whitelist test-api isExecutable(Ljava/nio/file/Path;)Z
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;

    .line 2616
    sget-object v0, Ljava/nio/file/AccessMode;->EXECUTE:Ljava/nio/file/AccessMode;

    filled-new-array {v0}, [Ljava/nio/file/AccessMode;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isAccessible(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)Z

    move-result v0

    return v0
.end method

.method public static whitelist test-api isHidden(Ljava/nio/file/Path;)Z
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1558
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/file/spi/FileSystemProvider;->isHidden(Ljava/nio/file/Path;)Z

    move-result v0

    return v0
.end method

.method public static whitelist test-api isReadable(Ljava/nio/file/Path;)Z
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;

    .line 2550
    sget-object v0, Ljava/nio/file/AccessMode;->READ:Ljava/nio/file/AccessMode;

    filled-new-array {v0}, [Ljava/nio/file/AccessMode;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isAccessible(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)Z

    move-result v0

    return v0
.end method

.method public static varargs whitelist test-api isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/LinkOption;

    .line 2271
    array-length v0, p1

    if-nez v0, :cond_13

    .line 2272
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    .line 2273
    .local v0, "provider":Ljava/nio/file/spi/FileSystemProvider;
    instance-of v1, v0, Lsun/nio/fs/AbstractFileSystemProvider;

    if-eqz v1, :cond_13

    .line 2274
    move-object v1, v0

    check-cast v1, Lsun/nio/fs/AbstractFileSystemProvider;

    invoke-virtual {v1, p0}, Lsun/nio/fs/AbstractFileSystemProvider;->isRegularFile(Ljava/nio/file/Path;)Z

    move-result v1

    return v1

    .line 2278
    .end local v0    # "provider":Ljava/nio/file/spi/FileSystemProvider;
    :cond_13
    :try_start_13
    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v0
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1d} :catch_1e

    return v0

    .line 2279
    :catch_1e
    move-exception v0

    .line 2280
    .local v0, "ioe":Ljava/io/IOException;
    const/4 v1, 0x0

    return v1
.end method

.method public static whitelist test-api isSameFile(Ljava/nio/file/Path;Ljava/nio/file/Path;)Z
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "path2"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1531
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/nio/file/spi/FileSystemProvider;->isSameFile(Ljava/nio/file/Path;Ljava/nio/file/Path;)Z

    move-result v0

    return v0
.end method

.method public static whitelist test-api isSymbolicLink(Ljava/nio/file/Path;)Z
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;

    .line 2190
    :try_start_0
    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    .line 2192
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result v0
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_10} :catch_11

    .line 2190
    return v0

    .line 2193
    :catch_11
    move-exception v0

    .line 2194
    .local v0, "ioe":Ljava/io/IOException;
    const/4 v1, 0x0

    return v1
.end method

.method public static whitelist test-api isWritable(Ljava/nio/file/Path;)Z
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;

    .line 2581
    sget-object v0, Ljava/nio/file/AccessMode;->WRITE:Ljava/nio/file/AccessMode;

    filled-new-array {v0}, [Ljava/nio/file/AccessMode;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isAccessible(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$asUncheckedRunnable$0(Ljava/io/Closeable;)V
    .registers 3
    .param p0, "c"    # Ljava/io/Closeable;

    .line 111
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_5

    .line 114
    nop

    .line 115
    return-void

    .line 112
    :catch_5
    move-exception v0

    .line 113
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method static synthetic blacklist lambda$find$2(Ljava/util/function/BiPredicate;Ljava/nio/file/FileTreeWalker$Event;)Z
    .registers 4
    .param p0, "matcher"    # Ljava/util/function/BiPredicate;
    .param p1, "entry"    # Ljava/nio/file/FileTreeWalker$Event;

    .line 3967
    invoke-virtual {p1}, Ljava/nio/file/FileTreeWalker$Event;->file()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/file/FileTreeWalker$Event;->attributes()Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$find$3(Ljava/nio/file/FileTreeWalker$Event;)Ljava/nio/file/Path;
    .registers 2
    .param p0, "entry"    # Ljava/nio/file/FileTreeWalker$Event;

    .line 3968
    invoke-virtual {p0}, Ljava/nio/file/FileTreeWalker$Event;->file()Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$walk$1(Ljava/nio/file/FileTreeWalker$Event;)Ljava/nio/file/Path;
    .registers 2
    .param p0, "entry"    # Ljava/nio/file/FileTreeWalker$Event;

    .line 3850
    invoke-virtual {p0}, Ljava/nio/file/FileTreeWalker$Event;->file()Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api lines(Ljava/nio/file/Path;)Ljava/util/stream/Stream;
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4151
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->lines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api lines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/stream/Stream;
    .registers 5
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/nio/charset/Charset;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4055
    invoke-interface {p0}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v0

    invoke-static {}, Ljava/nio/file/FileSystems;->getDefault()Ljava/nio/file/FileSystem;

    move-result-object v1

    nop

    if-ne v0, v1, :cond_2d

    sget-object v0, Ljava/nio/file/FileChannelLinesSpliterator;->SUPPORTED_CHARSET_NAMES:Ljava/util/Set;

    .line 4056
    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 4057
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    sget-object v1, Ljava/nio/file/StandardOpenOption;->READ:Ljava/nio/file/StandardOpenOption;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p0, v0}, Ljava/nio/channels/FileChannel;->open(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 4059
    .local v0, "fc":Ljava/nio/channels/FileChannel;
    invoke-static {v0, p1}, Ljava/nio/file/Files;->createFileChannelLinesStream(Ljava/nio/channels/FileChannel;Ljava/nio/charset/Charset;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 4060
    .local v1, "fcls":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/lang/String;>;"
    if-eqz v1, :cond_2a

    .line 4061
    return-object v1

    .line 4063
    :cond_2a
    invoke-virtual {v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    .line 4066
    .end local v0    # "fc":Ljava/nio/channels/FileChannel;
    .end local v1    # "fcls":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/lang/String;>;"
    :cond_2d
    invoke-static {p0, p1}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->createBufferedReaderLinesStream(Ljava/io/BufferedReader;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;
    .registers 7
    .param p0, "dir"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3718
    invoke-static {p0}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v0

    .line 3720
    .local v0, "ds":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    :try_start_4
    invoke-interface {v0}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 3723
    .local v1, "delegate":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/nio/file/Path;>;"
    new-instance v2, Ljava/nio/file/Files$2;

    invoke-direct {v2, v1}, Ljava/nio/file/Files$2;-><init>(Ljava/util/Iterator;)V

    .line 3742
    .local v2, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/nio/file/Path;>;"
    nop

    .line 3743
    const/4 v3, 0x1

    invoke-static {v2, v3}, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;

    move-result-object v3

    .line 3744
    .local v3, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/nio/file/Path;>;"
    const/4 v4, 0x0

    invoke-static {v3, v4}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v4

    .line 3745
    invoke-static {v0}, Ljava/nio/file/Files;->asUncheckedRunnable(Ljava/io/Closeable;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/BaseStream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;

    move-result-object v4

    check-cast v4, Ljava/util/stream/Stream;
    :try_end_22
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_22} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_22} :catch_23

    .line 3744
    return-object v4

    .line 3746
    .end local v1    # "delegate":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/nio/file/Path;>;"
    .end local v2    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/nio/file/Path;>;"
    .end local v3    # "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/nio/file/Path;>;"
    :catch_23
    move-exception v1

    .line 3748
    .local v1, "e":Ljava/lang/Throwable;
    :try_start_24
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_28

    .line 3753
    goto :goto_2f

    .line 3749
    :catch_28
    move-exception v2

    .line 3751
    .local v2, "ex":Ljava/io/IOException;
    :try_start_29
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    .line 3752
    :goto_2c
    goto :goto_2f

    :catchall_2d
    move-exception v3

    goto :goto_2c

    .line 3754
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_2f
    throw v1
.end method

.method public static varargs whitelist test-api move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    .registers 5
    .param p0, "source"    # Ljava/nio/file/Path;
    .param p1, "target"    # Ljava/nio/file/Path;
    .param p2, "options"    # [Ljava/nio/file/CopyOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1419
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    .line 1420
    .local v0, "provider":Ljava/nio/file/spi/FileSystemProvider;
    invoke-static {p1}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v1

    if-ne v1, v0, :cond_e

    .line 1422
    invoke-virtual {v0, p0, p1, p2}, Ljava/nio/file/spi/FileSystemProvider;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)V

    goto :goto_11

    .line 1425
    :cond_e
    invoke-static {p0, p1, p2}, Ljava/nio/file/CopyMoveHelper;->moveToForeignTarget(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)V

    .line 1427
    :goto_11
    return-object p1
.end method

.method public static whitelist test-api newBufferedReader(Ljava/nio/file/Path;)Ljava/io/BufferedReader;
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2878
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;
    .registers 5
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2843
    invoke-virtual {p1}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    .line 2844
    .local v0, "decoder":Ljava/nio/charset/CharsetDecoder;
    new-instance v1, Ljava/io/InputStreamReader;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v2}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/CharsetDecoder;)V

    .line 2845
    .local v1, "reader":Ljava/io/Reader;
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v2
.end method

.method public static varargs whitelist test-api newBufferedWriter(Ljava/nio/file/Path;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/io/BufferedWriter;
    .registers 6
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .param p2, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2926
    invoke-virtual {p1}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 2927
    .local v0, "encoder":Ljava/nio/charset/CharsetEncoder;
    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-static {p0, p2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/CharsetEncoder;)V

    .line 2928
    .local v1, "writer":Ljava/io/Writer;
    new-instance v2, Ljava/io/BufferedWriter;

    invoke-direct {v2, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    return-object v2
.end method

.method public static varargs whitelist test-api newBufferedWriter(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/BufferedWriter;
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2972
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->newBufferedWriter(Ljava/nio/file/Path;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/io/BufferedWriter;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api newByteChannel(Ljava/nio/file/Path;Ljava/util/Set;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/channels/SeekableByteChannel;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/util/Set<",
            "+",
            "Ljava/nio/file/OpenOption;",
            ">;[",
            "Ljava/nio/file/attribute/FileAttribute<",
            "*>;)",
            "Ljava/nio/channels/SeekableByteChannel;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    .local p1, "options":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/OpenOption;>;"
    .local p2, "attrs":[Ljava/nio/file/attribute/FileAttribute;, "[Ljava/nio/file/attribute/FileAttribute<*>;"
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Ljava/nio/file/spi/FileSystemProvider;->newByteChannel(Ljava/nio/file/Path;Ljava/util/Set;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api newByteChannel(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/SeekableByteChannel;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 416
    array-length v0, p1

    if-nez v0, :cond_8

    .line 417
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    .local v0, "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/OpenOption;>;"
    goto :goto_10

    .line 419
    .end local v0    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/OpenOption;>;"
    :cond_8
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 420
    .restart local v0    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/OpenOption;>;"
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 422
    :goto_10
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->newByteChannel(Ljava/nio/file/Path;Ljava/util/Set;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v1

    return-object v1
.end method

.method public static whitelist test-api newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;
    .registers 3
    .param p0, "dir"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            ")",
            "Ljava/nio/file/DirectoryStream<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    sget-object v1, Ljava/nio/file/Files$AcceptAllFilter;->FILTER:Ljava/nio/file/Files$AcceptAllFilter;

    invoke-virtual {v0, p0, v1}, Ljava/nio/file/spi/FileSystemProvider;->newDirectoryStream(Ljava/nio/file/Path;Ljava/nio/file/DirectoryStream$Filter;)Ljava/nio/file/DirectoryStream;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api newDirectoryStream(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/DirectoryStream;
    .registers 6
    .param p0, "dir"    # Ljava/nio/file/Path;
    .param p1, "glob"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/String;",
            ")",
            "Ljava/nio/file/DirectoryStream<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 528
    const-string v0, "*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 529
    invoke-static {p0}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v0

    return-object v0

    .line 532
    :cond_d
    invoke-interface {p0}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v0

    .line 533
    .local v0, "fs":Ljava/nio/file/FileSystem;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "glob:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/file/FileSystem;->getPathMatcher(Ljava/lang/String;)Ljava/nio/file/PathMatcher;

    move-result-object v1

    .line 534
    .local v1, "matcher":Ljava/nio/file/PathMatcher;
    new-instance v2, Ljava/nio/file/Files$1;

    invoke-direct {v2, v1}, Ljava/nio/file/Files$1;-><init>(Ljava/nio/file/PathMatcher;)V

    .line 540
    .local v2, "filter":Ljava/nio/file/DirectoryStream$Filter;, "Ljava/nio/file/DirectoryStream$Filter<Ljava/nio/file/Path;>;"
    invoke-virtual {v0}, Ljava/nio/file/FileSystem;->provider()Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v3

    invoke-virtual {v3, p0, v2}, Ljava/nio/file/spi/FileSystemProvider;->newDirectoryStream(Ljava/nio/file/Path;Ljava/nio/file/DirectoryStream$Filter;)Ljava/nio/file/DirectoryStream;

    move-result-object v3

    return-object v3
.end method

.method public static whitelist test-api newDirectoryStream(Ljava/nio/file/Path;Ljava/nio/file/DirectoryStream$Filter;)Ljava/nio/file/DirectoryStream;
    .registers 3
    .param p0, "dir"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/nio/file/DirectoryStream$Filter<",
            "-",
            "Ljava/nio/file/Path;",
            ">;)",
            "Ljava/nio/file/DirectoryStream<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 604
    .local p1, "filter":Ljava/nio/file/DirectoryStream$Filter;, "Ljava/nio/file/DirectoryStream$Filter<-Ljava/nio/file/Path;>;"
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/nio/file/spi/FileSystemProvider;->newDirectoryStream(Ljava/nio/file/Path;Ljava/nio/file/DirectoryStream$Filter;)Ljava/nio/file/DirectoryStream;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/nio/file/spi/FileSystemProvider;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/nio/file/spi/FileSystemProvider;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z
    .registers 5
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/LinkOption;

    .line 2493
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1}, Ljava/nio/file/Files;->followLinks([Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 2494
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v1

    new-array v2, v0, [Ljava/nio/file/AccessMode;

    invoke-virtual {v1, p0, v2}, Ljava/nio/file/spi/FileSystemProvider;->checkAccess(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)V

    goto :goto_20

    .line 2505
    :catch_11
    move-exception v1

    goto :goto_21

    .line 2502
    :catch_13
    move-exception v0

    goto :goto_23

    .line 2497
    :cond_15
    const-class v1, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {p0, v1, v2}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;
    :try_end_20
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_1 .. :try_end_20} :catch_13
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_20} :catch_11

    .line 2501
    :goto_20
    return v0

    .line 2505
    :goto_21
    nop

    .line 2506
    .local v1, "x":Ljava/io/IOException;
    return v0

    .line 2502
    .end local v1    # "x":Ljava/io/IOException;
    :goto_23
    nop

    .line 2504
    .local v0, "x":Ljava/nio/file/NoSuchFileException;
    const/4 v1, 0x1

    return v1
.end method

.method public static whitelist test-api probeContentType(Ljava/nio/file/Path;)Ljava/lang/String;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1643
    sget-object v0, Ljava/nio/file/Files$FileTypeDetectors;->installedDetectors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/file/spi/FileTypeDetector;

    .line 1644
    .local v1, "detector":Ljava/nio/file/spi/FileTypeDetector;
    invoke-virtual {v1, p0}, Ljava/nio/file/spi/FileTypeDetector;->probeContentType(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object v2

    .line 1645
    .local v2, "result":Ljava/lang/String;
    if-eqz v2, :cond_19

    .line 1646
    return-object v2

    .line 1645
    :cond_19
    nop

    .line 1647
    .end local v1    # "detector":Ljava/nio/file/spi/FileTypeDetector;
    .end local v2    # "result":Ljava/lang/String;
    goto :goto_6

    .line 1650
    :cond_1b
    sget-object v0, Ljava/nio/file/Files$FileTypeDetectors;->defaultFileTypeDetector:Ljava/nio/file/spi/FileTypeDetector;

    invoke-virtual {v0, p0}, Ljava/nio/file/spi/FileTypeDetector;->probeContentType(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static greylist-max-o provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;

    .line 101
    invoke-interface {p0}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/file/FileSystem;->provider()Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    return-object v0
.end method

.method private static greylist-max-o read(Ljava/io/InputStream;I)[B
    .registers 8
    .param p0, "source"    # Ljava/io/InputStream;
    .param p1, "initialSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3160
    move v0, p1

    .line 3161
    .local v0, "capacity":I
    new-array v1, v0, [B

    .line 3162
    .local v1, "buf":[B
    const/4 v2, 0x0

    .line 3167
    .local v2, "nread":I
    :goto_4
    sub-int v3, v0, v2

    invoke-virtual {p0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_f

    .line 3168
    add-int/2addr v2, v4

    goto :goto_4

    .line 3172
    :cond_f
    nop

    nop

    if-ltz v4, :cond_43

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    move v4, v3

    if-gez v3, :cond_1b

    .line 3173
    goto :goto_43

    .line 3176
    :cond_1b
    const v3, 0x7ffffff7

    sub-int v5, v3, v0

    if-gt v0, v5, :cond_2b

    .line 3177
    shl-int/lit8 v3, v0, 0x1

    const/16 v5, 0x2000

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_30

    .line 3179
    :cond_2b
    if-eq v0, v3, :cond_3b

    .line 3181
    const v0, 0x7ffffff7

    .line 3183
    :goto_30
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    .line 3184
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "nread":I
    .local v3, "nread":I
    int-to-byte v5, v4

    aput-byte v5, v1, v2

    move v2, v3

    goto :goto_4

    .line 3180
    .end local v3    # "nread":I
    .restart local v2    # "nread":I
    :cond_3b
    new-instance v3, Ljava/lang/OutOfMemoryError;

    const-string v5, "Required array size too large"

    invoke-direct {v3, v5}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3186
    :cond_43
    :goto_43
    if-ne v0, v2, :cond_47

    move-object v3, v1

    goto :goto_4b

    :cond_47
    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    :goto_4b
    return-object v3
.end method

.method public static whitelist test-api readAllBytes(Ljava/nio/file/Path;)[B
    .registers 7
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3214
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->newByteChannel(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/SeekableByteChannel;

    move-result-object v0

    .line 3215
    .local v0, "sbc":Ljava/nio/channels/SeekableByteChannel;
    :try_start_7
    invoke-static {v0}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_2e

    .line 3216
    .local v1, "in":Ljava/io/InputStream;
    :try_start_b
    instance-of v2, v0, Lsun/nio/ch/FileChannelImpl;

    if-eqz v2, :cond_18

    .line 3217
    move-object v2, v0

    check-cast v2, Lsun/nio/ch/FileChannelImpl;

    invoke-virtual {v2}, Lsun/nio/ch/FileChannelImpl;->setUninterruptible()V

    goto :goto_18

    .line 3214
    :catchall_16
    move-exception v2

    goto :goto_3c

    .line 3218
    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/nio/channels/SeekableByteChannel;->size()J

    move-result-wide v2

    .line 3219
    .local v2, "size":J
    const-wide/32 v4, 0x7ffffff7

    cmp-long v4, v2, v4

    if-gtz v4, :cond_34

    .line 3221
    long-to-int v4, v2

    invoke-static {v1, v4}, Ljava/nio/file/Files;->read(Ljava/io/InputStream;I)[B

    move-result-object v4
    :try_end_28
    .catchall {:try_start_b .. :try_end_28} :catchall_16

    .line 3222
    if-eqz v1, :cond_30

    :try_start_2a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_30

    .line 3214
    .end local v1    # "in":Ljava/io/InputStream;
    .end local v2    # "size":J
    :catchall_2e
    move-exception v1

    goto :goto_47

    .line 3222
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local v2    # "size":J
    :cond_30
    :goto_30
    invoke-interface {v0}, Ljava/nio/channels/Channel;->close()V

    .line 3221
    return-object v4

    .line 3220
    :cond_34
    :try_start_34
    new-instance v4, Ljava/lang/OutOfMemoryError;

    const-string v5, "Required array size too large"

    invoke-direct {v4, v5}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    .end local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .end local v1    # "in":Ljava/io/InputStream;
    .end local p0    # "path":Ljava/nio/file/Path;
    throw v4
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_16

    .line 3214
    .end local v2    # "size":J
    .restart local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p0    # "path":Ljava/nio/file/Path;
    :goto_3c
    if-eqz v1, :cond_46

    :try_start_3e
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v3

    :try_start_43
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .end local p0    # "path":Ljava/nio/file/Path;
    :cond_46
    :goto_46
    throw v2
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_2e

    .end local v1    # "in":Ljava/io/InputStream;
    .restart local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .restart local p0    # "path":Ljava/nio/file/Path;
    :goto_47
    if-eqz v0, :cond_51

    :try_start_49
    invoke-interface {v0}, Ljava/nio/channels/Channel;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    goto :goto_51

    :catchall_4d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_51
    :goto_51
    throw v1
.end method

.method public static whitelist test-api readAllLines(Ljava/nio/file/Path;)Ljava/util/List;
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3383
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api readAllLines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List;
    .registers 5
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/nio/charset/Charset;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3341
    invoke-static {p0, p1}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object v0

    .line 3342
    .local v0, "reader":Ljava/io/BufferedReader;
    :try_start_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3344
    .local v1, "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_9
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_1a

    .line 3345
    .local v2, "line":Ljava/lang/String;
    if-nez v2, :cond_15

    .line 3346
    nop

    .line 3349
    .end local v2    # "line":Ljava/lang/String;
    nop

    .line 3350
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 3349
    return-object v1

    .line 3347
    .restart local v2    # "line":Ljava/lang/String;
    :cond_15
    :try_start_15
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_1a

    .line 3348
    nop

    .end local v2    # "line":Ljava/lang/String;
    goto :goto_9

    .line 3341
    .end local v1    # "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_1a
    move-exception v1

    if-eqz v0, :cond_25

    :try_start_1d
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    goto :goto_25

    :catchall_21
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_25
    :goto_25
    throw v1
.end method

.method public static varargs whitelist test-api readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p2, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Ljava/nio/file/attribute/BasicFileAttributes;",
            ">(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/Class<",
            "TA;>;[",
            "Ljava/nio/file/LinkOption;",
            ")TA;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1764
    .local p1, "type":Ljava/lang/Class;, "Ljava/lang/Class<TA;>;"
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Ljava/nio/file/spi/FileSystemProvider;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api readAttributes(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/util/Map;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "attributes"    # Ljava/lang/String;
    .param p2, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/String;",
            "[",
            "Ljava/nio/file/LinkOption;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1997
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Ljava/nio/file/spi/FileSystemProvider;->readAttributes(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api readString(Ljava/nio/file/Path;)Ljava/lang/String;
    .registers 2
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3253
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->readString(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api readString(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "cs"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3291
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3292
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3294
    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    .line 3298
    .local v0, "ba":[B
    sget-object v1, Ljava/nio/file/Files;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v1, v0, p1}, Ljava/lang/JavaLangAccess;->newStringNoRepl([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static whitelist test-api readSymbolicLink(Ljava/nio/file/Path;)Ljava/nio/file/Path;
    .registers 2
    .param p0, "link"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1459
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/file/spi/FileSystemProvider;->readSymbolicLink(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api setAttribute(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/Object;[Ljava/nio/file/LinkOption;)Ljava/nio/file/Path;
    .registers 5
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "attribute"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "options"    # [Ljava/nio/file/LinkOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1832
    invoke-static {p0}, Ljava/nio/file/Files;->provider(Ljava/nio/file/Path;)Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Ljava/nio/file/spi/FileSystemProvider;->setAttribute(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/Object;[Ljava/nio/file/LinkOption;)V

    .line 1833
    return-object p0
.end method

.method public static whitelist test-api setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "time"    # Ljava/nio/file/attribute/FileTime;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2357
    if-eqz p1, :cond_11

    .line 2358
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    const-class v1, Ljava/nio/file/attribute/BasicFileAttributeView;

    invoke-static {p0, v1, v0}, Ljava/nio/file/Files;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/BasicFileAttributeView;

    .line 2359
    const/4 v1, 0x0

    invoke-interface {v0, p1, v1, v1}, Ljava/nio/file/attribute/BasicFileAttributeView;->setTimes(Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;)V

    .line 2361
    :cond_11
    return-object p0
.end method

.method public static whitelist test-api setOwner(Ljava/nio/file/Path;Ljava/nio/file/attribute/UserPrincipal;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "owner"    # Ljava/nio/file/attribute/UserPrincipal;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2160
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    .line 2161
    const-class v1, Ljava/nio/file/attribute/FileOwnerAttributeView;

    invoke-static {p0, v1, v0}, Ljava/nio/file/Files;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/FileOwnerAttributeView;

    .line 2162
    .local v0, "view":Ljava/nio/file/attribute/FileOwnerAttributeView;
    if-eqz v0, :cond_11

    .line 2164
    invoke-interface {v0, p1}, Ljava/nio/file/attribute/FileOwnerAttributeView;->setOwner(Ljava/nio/file/attribute/UserPrincipal;)V

    .line 2165
    return-object p0

    .line 2163
    :cond_11
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v1
.end method

.method public static whitelist test-api setPosixFilePermissions(Ljava/nio/file/Path;Ljava/util/Set;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2076
    .local p1, "perms":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/attribute/PosixFilePermission;>;"
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    .line 2077
    const-class v1, Ljava/nio/file/attribute/PosixFileAttributeView;

    invoke-static {p0, v1, v0}, Ljava/nio/file/Files;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/PosixFileAttributeView;

    .line 2078
    .local v0, "view":Ljava/nio/file/attribute/PosixFileAttributeView;
    if-eqz v0, :cond_11

    .line 2080
    invoke-interface {v0, p1}, Ljava/nio/file/attribute/PosixFileAttributeView;->setPermissions(Ljava/util/Set;)V

    .line 2081
    return-object p0

    .line 2079
    :cond_11
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v1
.end method

.method public static whitelist test-api size(Ljava/nio/file/Path;)J
    .registers 3
    .param p0, "path"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2386
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    const-class v1, Ljava/nio/file/attribute/BasicFileAttributes;

    invoke-static {p0, v1, v0}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v0

    return-wide v0
.end method

.method public static varargs whitelist test-api walk(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;
    .registers 7
    .param p0, "start"    # Ljava/nio/file/Path;
    .param p1, "maxDepth"    # I
    .param p2, "options"    # [Ljava/nio/file/FileVisitOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "I[",
            "Ljava/nio/file/FileVisitOption;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3844
    new-instance v0, Ljava/nio/file/FileTreeIterator;

    invoke-direct {v0, p0, p1, p2}, Ljava/nio/file/FileTreeIterator;-><init>(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)V

    .line 3846
    .local v0, "iterator":Ljava/nio/file/FileTreeIterator;
    nop

    .line 3847
    const/4 v1, 0x1

    :try_start_7
    invoke-static {v0, v1}, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;

    move-result-object v1

    .line 3848
    .local v1, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/nio/file/FileTreeWalker$Event;>;"
    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v2

    .line 3849
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Ljava/nio/file/Files$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Ljava/nio/file/Files$$ExternalSyntheticLambda1;-><init>(Ljava/nio/file/FileTreeIterator;)V

    invoke-interface {v2, v3}, Ljava/util/stream/BaseStream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;

    move-result-object v2

    check-cast v2, Ljava/util/stream/Stream;

    new-instance v3, Ljava/nio/file/Files$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Ljava/nio/file/Files$$ExternalSyntheticLambda4;-><init>()V

    .line 3850
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2
    :try_end_27
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_27} :catch_28
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_27} :catch_28

    .line 3848
    return-object v2

    .line 3851
    .end local v1    # "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<Ljava/nio/file/FileTreeWalker$Event;>;"
    :catch_28
    move-exception v1

    .line 3852
    .local v1, "e":Ljava/lang/Throwable;
    invoke-virtual {v0}, Ljava/nio/file/FileTreeIterator;->close()V

    .line 3853
    throw v1
.end method

.method public static varargs whitelist test-api walk(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;
    .registers 3
    .param p0, "start"    # Ljava/nio/file/Path;
    .param p1, "options"    # [Ljava/nio/file/FileVisitOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/FileVisitOption;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3898
    const v0, 0x7fffffff

    invoke-static {p0, v0, p1}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api walkFileTree(Ljava/nio/file/Path;Ljava/nio/file/FileVisitor;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "start"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/nio/file/FileVisitor<",
            "-",
            "Ljava/nio/file/Path;",
            ">;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2802
    .local p1, "visitor":Ljava/nio/file/FileVisitor;, "Ljava/nio/file/FileVisitor<-Ljava/nio/file/Path;>;"
    nop

    .line 2803
    const-class v0, Ljava/nio/file/FileVisitOption;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 2802
    const v1, 0x7fffffff

    invoke-static {p0, v0, v1, p1}, Ljava/nio/file/Files;->walkFileTree(Ljava/nio/file/Path;Ljava/util/Set;ILjava/nio/file/FileVisitor;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api walkFileTree(Ljava/nio/file/Path;Ljava/util/Set;ILjava/nio/file/FileVisitor;)Ljava/nio/file/Path;
    .registers 9
    .param p0, "start"    # Ljava/nio/file/Path;
    .param p2, "maxDepth"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/util/Set<",
            "Ljava/nio/file/FileVisitOption;",
            ">;I",
            "Ljava/nio/file/FileVisitor<",
            "-",
            "Ljava/nio/file/Path;",
            ">;)",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2721
    .local p1, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/FileVisitOption;>;"
    .local p3, "visitor":Ljava/nio/file/FileVisitor;, "Ljava/nio/file/FileVisitor<-Ljava/nio/file/Path;>;"
    new-instance v0, Ljava/nio/file/FileTreeWalker;

    invoke-direct {v0, p1, p2}, Ljava/nio/file/FileTreeWalker;-><init>(Ljava/util/Collection;I)V

    .line 2722
    .local v0, "walker":Ljava/nio/file/FileTreeWalker;
    :try_start_5
    invoke-virtual {v0, p0}, Ljava/nio/file/FileTreeWalker;->walk(Ljava/nio/file/Path;)Ljava/nio/file/FileTreeWalker$Event;

    move-result-object v1

    .line 2725
    .local v1, "ev":Ljava/nio/file/FileTreeWalker$Event;
    :cond_9
    sget-object v2, Ljava/nio/file/Files$3;->$SwitchMap$java$nio$file$FileTreeWalker$EventType:[I

    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->type()Ljava/nio/file/FileTreeWalker$EventType;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_96

    .line 2756
    new-instance v2, Ljava/lang/AssertionError;

    const-string v3, "Should not get here"

    invoke-direct {v2, v3}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .end local v0    # "walker":Ljava/nio/file/FileTreeWalker;
    .end local p0    # "start":Ljava/nio/file/Path;
    .end local p1    # "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/FileVisitOption;>;"
    .end local p2    # "maxDepth":I
    .end local p3    # "visitor":Ljava/nio/file/FileVisitor;, "Ljava/nio/file/FileVisitor<-Ljava/nio/file/Path;>;"
    throw v2

    .line 2721
    .end local v1    # "ev":Ljava/nio/file/FileTreeWalker$Event;
    .restart local v0    # "walker":Ljava/nio/file/FileTreeWalker;
    .restart local p0    # "start":Ljava/nio/file/Path;
    .restart local p1    # "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/FileVisitOption;>;"
    .restart local p2    # "maxDepth":I
    .restart local p3    # "visitor":Ljava/nio/file/FileVisitor;, "Ljava/nio/file/FileVisitor<-Ljava/nio/file/Path;>;"
    :catchall_20
    move-exception v1

    goto/16 :goto_8d

    .line 2748
    .restart local v1    # "ev":Ljava/nio/file/FileTreeWalker$Event;
    :pswitch_23
    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->file()Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->ioeException()Ljava/io/IOException;

    move-result-object v3

    invoke-interface {p3, v2, v3}, Ljava/nio/file/FileVisitor;->postVisitDirectory(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;

    move-result-object v2

    .line 2751
    .local v2, "result":Ljava/nio/file/FileVisitResult;
    sget-object v3, Ljava/nio/file/FileVisitResult;->SKIP_SIBLINGS:Ljava/nio/file/FileVisitResult;

    if-ne v2, v3, :cond_6d

    .line 2752
    sget-object v3, Ljava/nio/file/FileVisitResult;->CONTINUE:Ljava/nio/file/FileVisitResult;

    move-object v2, v3

    goto :goto_6d

    .line 2737
    .end local v2    # "result":Ljava/nio/file/FileVisitResult;
    :pswitch_37
    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->file()Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->attributes()Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v3

    invoke-interface {p3, v2, v3}, Ljava/nio/file/FileVisitor;->preVisitDirectory(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;

    move-result-object v2

    .line 2742
    .restart local v2    # "result":Ljava/nio/file/FileVisitResult;
    sget-object v3, Ljava/nio/file/FileVisitResult;->SKIP_SUBTREE:Ljava/nio/file/FileVisitResult;

    if-eq v2, v3, :cond_4b

    sget-object v3, Ljava/nio/file/FileVisitResult;->SKIP_SIBLINGS:Ljava/nio/file/FileVisitResult;

    if-ne v2, v3, :cond_6d

    .line 2744
    :cond_4b
    invoke-virtual {v0}, Ljava/nio/file/FileTreeWalker;->pop()V

    goto :goto_6d

    .line 2727
    .end local v2    # "result":Ljava/nio/file/FileVisitResult;
    :pswitch_4f
    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->ioeException()Ljava/io/IOException;

    move-result-object v2

    .line 2728
    .local v2, "ioe":Ljava/io/IOException;
    if-nez v2, :cond_64

    .line 2729
    nop

    .line 2730
    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->file()Ljava/nio/file/Path;

    move-result-object v3

    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->attributes()Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v4

    invoke-interface {p3, v3, v4}, Ljava/nio/file/FileVisitor;->visitFile(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;

    move-result-object v3

    move-object v2, v3

    .local v3, "result":Ljava/nio/file/FileVisitResult;
    goto :goto_6d

    .line 2732
    .end local v3    # "result":Ljava/nio/file/FileVisitResult;
    :cond_64
    invoke-virtual {v1}, Ljava/nio/file/FileTreeWalker$Event;->file()Ljava/nio/file/Path;

    move-result-object v3

    invoke-interface {p3, v3, v2}, Ljava/nio/file/FileVisitor;->visitFileFailed(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;

    move-result-object v3

    .line 2734
    .restart local v3    # "result":Ljava/nio/file/FileVisitResult;
    move-object v2, v3

    .line 2759
    .end local v3    # "result":Ljava/nio/file/FileVisitResult;
    .local v2, "result":Ljava/nio/file/FileVisitResult;
    :cond_6d
    :goto_6d
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Ljava/nio/file/FileVisitResult;->CONTINUE:Ljava/nio/file/FileVisitResult;

    if-eq v2, v3, :cond_80

    .line 2760
    sget-object v3, Ljava/nio/file/FileVisitResult;->TERMINATE:Ljava/nio/file/FileVisitResult;

    if-ne v2, v3, :cond_79

    .line 2761
    goto :goto_89

    .line 2762
    :cond_79
    sget-object v3, Ljava/nio/file/FileVisitResult;->SKIP_SIBLINGS:Ljava/nio/file/FileVisitResult;

    if-ne v2, v3, :cond_80

    .line 2763
    invoke-virtual {v0}, Ljava/nio/file/FileTreeWalker;->skipRemainingSiblings()V

    .line 2766
    :cond_80
    invoke-virtual {v0}, Ljava/nio/file/FileTreeWalker;->next()Ljava/nio/file/FileTreeWalker$Event;

    move-result-object v3
    :try_end_84
    .catchall {:try_start_5 .. :try_end_84} :catchall_20

    move-object v1, v3

    .line 2767
    .end local v2    # "result":Ljava/nio/file/FileVisitResult;
    nop

    nop

    if-nez v1, :cond_9

    .line 2768
    .end local v1    # "ev":Ljava/nio/file/FileTreeWalker$Event;
    :goto_89
    invoke-virtual {v0}, Ljava/nio/file/FileTreeWalker;->close()V

    .line 2770
    .end local v0    # "walker":Ljava/nio/file/FileTreeWalker;
    return-object p0

    .line 2721
    .restart local v0    # "walker":Ljava/nio/file/FileTreeWalker;
    :goto_8d
    :try_start_8d
    invoke-virtual {v0}, Ljava/nio/file/FileTreeWalker;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_91

    goto :goto_95

    :catchall_91
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_95
    throw v1

    :pswitch_data_96
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_37
        :pswitch_23
    .end packed-switch
.end method

.method public static varargs whitelist test-api write(Ljava/nio/file/Path;Ljava/lang/Iterable;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    .registers 9
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p2, "cs"    # Ljava/nio/charset/Charset;
    .param p3, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;",
            "Ljava/nio/charset/Charset;",
            "[",
            "Ljava/nio/file/OpenOption;",
            ")",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3501
    .local p1, "lines":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3502
    invoke-virtual {p2}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 3503
    .local v0, "encoder":Ljava/nio/charset/CharsetEncoder;
    invoke-static {p0, p3}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v1

    .line 3504
    .local v1, "out":Ljava/io/OutputStream;
    :try_start_b
    new-instance v2, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-direct {v3, v1, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/CharsetEncoder;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_37

    .line 3505
    .local v2, "writer":Ljava/io/BufferedWriter;
    :try_start_15
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    .line 3506
    .local v4, "line":Ljava/lang/CharSequence;
    invoke-virtual {v2, v4}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 3507
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->newLine()V
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_2c

    .line 3508
    .end local v4    # "line":Ljava/lang/CharSequence;
    goto :goto_19

    .line 3503
    :catchall_2c
    move-exception v3

    goto :goto_39

    .line 3509
    :cond_2e
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_37

    .end local v2    # "writer":Ljava/io/BufferedWriter;
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 3510
    .end local v1    # "out":Ljava/io/OutputStream;
    :cond_36
    return-object p0

    .line 3503
    .restart local v1    # "out":Ljava/io/OutputStream;
    :catchall_37
    move-exception v2

    goto :goto_42

    .restart local v2    # "writer":Ljava/io/BufferedWriter;
    :goto_39
    :try_start_39
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v4

    :try_start_3e
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "encoder":Ljava/nio/charset/CharsetEncoder;
    .end local v1    # "out":Ljava/io/OutputStream;
    .end local p0    # "path":Ljava/nio/file/Path;
    .end local p1    # "lines":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;"
    .end local p2    # "cs":Ljava/nio/charset/Charset;
    .end local p3    # "options":[Ljava/nio/file/OpenOption;
    :goto_41
    throw v3
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_37

    .end local v2    # "writer":Ljava/io/BufferedWriter;
    .restart local v0    # "encoder":Ljava/nio/charset/CharsetEncoder;
    .restart local v1    # "out":Ljava/io/OutputStream;
    .restart local p0    # "path":Ljava/nio/file/Path;
    .restart local p1    # "lines":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;"
    .restart local p2    # "cs":Ljava/nio/charset/Charset;
    .restart local p3    # "options":[Ljava/nio/file/OpenOption;
    :goto_42
    if-eqz v1, :cond_4c

    :try_start_44
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4c

    :catchall_48
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4c
    :goto_4c
    throw v2
.end method

.method public static varargs whitelist test-api write(Ljava/nio/file/Path;Ljava/lang/Iterable;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p2, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;[",
            "Ljava/nio/file/OpenOption;",
            ")",
            "Ljava/nio/file/Path;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3556
    .local p1, "lines":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;"
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, p1, v0, p2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;Ljava/lang/Iterable;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    .registers 8
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "bytes"    # [B
    .param p2, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3436
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3438
    invoke-static {p0, p2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v0

    .line 3439
    .local v0, "out":Ljava/io/OutputStream;
    :try_start_7
    array-length v1, p1

    .line 3440
    .local v1, "len":I
    move v2, v1

    .line 3441
    .local v2, "rem":I
    :goto_9
    if-lez v2, :cond_1a

    .line 3442
    const/16 v3, 0x2000

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 3443
    .local v3, "n":I
    sub-int v4, v1, v2

    invoke-virtual {v0, p1, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_18

    .line 3444
    sub-int/2addr v2, v3

    .line 3445
    .end local v3    # "n":I
    goto :goto_9

    .line 3438
    .end local v1    # "len":I
    .end local v2    # "rem":I
    :catchall_18
    move-exception v1

    goto :goto_21

    .line 3441
    .restart local v1    # "len":I
    .restart local v2    # "rem":I
    :cond_1a
    nop

    .line 3446
    .end local v1    # "len":I
    .end local v2    # "rem":I
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 3447
    .end local v0    # "out":Ljava/io/OutputStream;
    :cond_20
    return-object p0

    .line 3438
    .restart local v0    # "out":Ljava/io/OutputStream;
    :goto_21
    if-eqz v0, :cond_2b

    :try_start_23
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2b

    :catchall_27
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b
    :goto_2b
    throw v1
.end method

.method public static varargs whitelist test-api writeString(Ljava/nio/file/Path;Ljava/lang/CharSequence;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    .registers 6
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "csq"    # Ljava/lang/CharSequence;
    .param p2, "cs"    # Ljava/nio/charset/Charset;
    .param p3, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3651
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3652
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3653
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3655
    sget-object v0, Ljava/nio/file/Files;->JLA:Ljava/lang/JavaLangAccess;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Ljava/lang/JavaLangAccess;->getBytesNoRepl(Ljava/lang/String;Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 3660
    .local v0, "bytes":[B
    invoke-static {p0, v0, p3}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 3662
    return-object p0
.end method

.method public static varargs whitelist test-api writeString(Ljava/nio/file/Path;Ljava/lang/CharSequence;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    .registers 4
    .param p0, "path"    # Ljava/nio/file/Path;
    .param p1, "csq"    # Ljava/lang/CharSequence;
    .param p2, "options"    # [Ljava/nio/file/OpenOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3598
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, p1, v0, p2}, Ljava/nio/file/Files;->writeString(Ljava/nio/file/Path;Ljava/lang/CharSequence;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method
