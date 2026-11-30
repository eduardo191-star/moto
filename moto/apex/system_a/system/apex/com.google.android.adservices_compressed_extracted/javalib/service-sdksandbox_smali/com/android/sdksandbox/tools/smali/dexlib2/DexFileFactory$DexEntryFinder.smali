.class public Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;
.super Ljava/lang/Object;
.source "DexFileFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "DexEntryFinder"
.end annotation


# instance fields
.field private final dexContainer:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;

.field private final filename:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;)V
    .registers 3

    .line 380
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 381
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    .line 382
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;

    return-void
.end method


# virtual methods
.method public findEntry(Ljava/lang/String;Z)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    .registers 10

    .line 388
    const-string v0, "Entry %s in %s is not a dex file"

    if-eqz p2, :cond_27

    .line 390
    :try_start_4
    iget-object p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {p2, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object p2

    if-eqz p2, :cond_d

    return-object p2

    .line 392
    :cond_d
    new-instance p2, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    const-string v1, "Could not find entry %s in %s."

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p2, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2
    :try_end_1b
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_4 .. :try_end_1b} :catch_1b

    .line 396
    :catch_1b
    new-instance p2, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p2, v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 401
    :cond_27
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 402
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 403
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 404
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 405
    iget-object v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;->getDexEntryNames()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_45
    :goto_45
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_77

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 406
    invoke-static {v5, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory;->-$$Nest$smfullEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_64

    .line 408
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    iget-object v6, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {v6, v5}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object v5

    .line 411
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_45

    .line 412
    :cond_64
    invoke-static {v5, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory;->-$$Nest$smpartialEntryMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_45

    .line 413
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    iget-object v6, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {v6, v5}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object v5

    .line 416
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_45

    .line 421
    :cond_77
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v4, v5, :cond_96

    .line 423
    :try_start_7f
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    :try_end_85
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_7f .. :try_end_85} :catch_86

    return-object p1

    .line 427
    :catch_86
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;

    .line 428
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 431
    :cond_96
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, ", "

    if-gt v0, v5, :cond_d7

    .line 440
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p2

    if-eqz p2, :cond_c9

    .line 444
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p2

    if-gt p2, v5, :cond_b1

    .line 450
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    return-object p0

    .line 445
    :cond_b1
    new-instance p2, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    .line 447
    invoke-static {v2, v1}, Lcom/android/sdksandbox/tools/smali/util/StringUtils;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p0, p1, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 445
    const-string p1, "Multiple dex entries in %s match %s: %s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-array p1, v6, [Ljava/lang/Object;

    invoke-direct {p2, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 441
    :cond_c9
    new-instance p2, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Could not find a dex entry in %s matching %s"

    invoke-direct {p2, p1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 434
    :cond_d7
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    .line 436
    invoke-static {p2, v1}, Lcom/android/sdksandbox/tools/smali/util/StringUtils;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 434
    const-string p1, "Multiple entries in %s match %s: %s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-array p1, v6, [Ljava/lang/Object;

    invoke-direct {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method
