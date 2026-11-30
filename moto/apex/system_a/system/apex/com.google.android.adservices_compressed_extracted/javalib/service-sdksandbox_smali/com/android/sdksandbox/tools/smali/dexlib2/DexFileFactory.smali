.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory;
.super Ljava/lang/Object;
.source "DexFileFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$FilenameVdexProvider;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedOatVersionException;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;
    }
.end annotation


# direct methods
.method static bridge synthetic -$$Nest$smfullEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory;->fullEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smpartialEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory;->partialEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static fullEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 331
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x0

    .line 335
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2f

    if-ne v2, v3, :cond_15

    .line 336
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 339
    :cond_15
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_1f

    .line 340
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 343
    :cond_1f
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static loadDexEntry(Ljava/io/File;Ljava/lang/String;ZLcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    .registers 6

    .line 187
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 192
    :try_start_6
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;

    invoke-direct {v0, p0, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;-><init>(Ljava/io/File;Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;)V

    .line 193
    new-instance p3, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p3, v1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;-><init>(Ljava/lang/String;Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;)V

    invoke-virtual {p3, p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->findEntry(Ljava/lang/String;Z)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object p0
    :try_end_18
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException; {:try_start_6 .. :try_end_18} :catch_19

    return-object p0

    .line 198
    :catch_19
    new-instance p3, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p3, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 201
    :try_start_23
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$FilenameVdexProvider;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$FilenameVdexProvider;-><init>(Ljava/io/File;)V

    invoke-static {p3, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->fromInputStream(Ljava/io/InputStream;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    move-result-object v0
    :try_end_2c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException; {:try_start_23 .. :try_end_2c} :catch_2f
    .catchall {:try_start_23 .. :try_end_2c} :catchall_2d

    goto :goto_30

    :catchall_2d
    move-exception p0

    goto :goto_69

    :catch_2f
    const/4 v0, 0x0

    :goto_30
    if-eqz v0, :cond_72

    .line 207
    :try_start_32
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->isSupportedVersion()I

    move-result v1

    if-eqz v1, :cond_63

    .line 211
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getDexFiles()Ljava/util/List;

    move-result-object v1

    .line 213
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_53

    .line 217
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;-><init>(Ljava/lang/String;Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;)V

    invoke-virtual {v1, p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->findEntry(Ljava/lang/String;Z)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object p0
    :try_end_4f
    .catchall {:try_start_32 .. :try_end_4f} :catchall_2d

    .line 219
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    return-object p0

    .line 214
    :cond_53
    :try_start_53
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    const-string p2, "Oat file %s contains no dex files"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 208
    :cond_63
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedOatVersionException;

    invoke-direct {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedOatVersionException;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)V

    throw p0
    :try_end_69
    .catchall {:try_start_53 .. :try_end_69} :catchall_2d

    .line 198
    :goto_69
    :try_start_69
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_71

    :catchall_6d
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_71
    throw p0

    .line 219
    :cond_72
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 221
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "%s is not an apk or oat file."

    invoke-direct {p1, p2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 188
    :cond_85
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "Container file %s does not exist"

    invoke-direct {p1, p2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method private static partialEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 357
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 361
    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_10

    return v2

    .line 367
    :cond_10
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v0, v3

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 368
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x3a

    if-eq p1, v0, :cond_36

    const/16 v3, 0x2f

    if-eq p1, v3, :cond_36

    const/16 v4, 0x21

    if-eq p1, v4, :cond_36

    if-eq p0, v0, :cond_36

    if-eq p0, v3, :cond_36

    if-ne p0, v4, :cond_35

    goto :goto_36

    :cond_35
    return v2

    :cond_36
    :goto_36
    return v1
.end method
