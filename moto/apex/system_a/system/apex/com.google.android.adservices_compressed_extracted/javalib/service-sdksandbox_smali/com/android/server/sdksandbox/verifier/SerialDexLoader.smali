.class public Lcom/android/server/sdksandbox/verifier/SerialDexLoader;
.super Ljava/lang/Object;
.source "SerialDexLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;,
        Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;
    }
.end annotation


# instance fields
.field private mDexSymbols:Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;

.field private mHandler:Landroid/os/Handler;

.field private mParser:Lcom/android/server/sdksandbox/verifier/DexParser;


# direct methods
.method public static synthetic $r8$lambda$SZOZCD4jOkhHiZ9Ny9IqbGKHEtc(Ljava/util/List;Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;)Z
    .registers 2

    .line 112
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->getEntryFilename()Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$oyU9-Hge21VXFfgK49fXqfoJUNw(Lcom/android/server/sdksandbox/verifier/SerialDexLoader;Ljava/io/File;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->lambda$queueApkToLoad$1(Ljava/io/File;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/sdksandbox/verifier/DexParser;Landroid/os/Handler;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mParser:Lcom/android/server/sdksandbox/verifier/DexParser;

    .line 51
    iput-object p2, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mHandler:Landroid/os/Handler;

    .line 52
    new-instance p1, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;

    invoke-direct {p1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mDexSymbols:Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;

    return-void
.end method

.method private getInstalledPackageFile(Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 146
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/high16 p2, 0x4400000

    .line 147
    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 152
    new-instance p1, Ljava/io/File;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_13} :catch_14

    return-object p1

    :catch_14
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$queueApkToLoad$1(Ljava/io/File;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;Ljava/lang/String;Landroid/content/Context;)V
    .registers 6

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mParser:Lcom/android/server/sdksandbox/verifier/DexParser;

    invoke-interface {v0, p1}, Lcom/android/server/sdksandbox/verifier/DexParser;->getDexFilePaths(Ljava/io/File;)Ljava/util/List;

    move-result-object p1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_62

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 83
    :try_start_b
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->verifyDexEntries(Ljava/util/List;Ljava/util/List;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;)Z

    move-result p1

    .line 84
    invoke-interface {p2, p1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;->onVerificationCompleteForPackage(Z)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_12} :catch_13

    return-void

    .line 89
    :catch_13
    invoke-direct {p0, p3, p4}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->getInstalledPackageFile(Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_33

    .line 91
    new-instance p0, Ljava/lang/Exception;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "apk files not found for "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, p0}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;->onVerificationErrorForPackage(Ljava/lang/Exception;)V

    return-void

    .line 100
    :cond_33
    :try_start_33
    iget-object p3, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mParser:Lcom/android/server/sdksandbox/verifier/DexParser;

    invoke-interface {p3, p1}, Lcom/android/server/sdksandbox/verifier/DexParser;->getDexFilePaths(Ljava/io/File;)Ljava/util/List;

    move-result-object p1
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_39} :catch_5d

    .line 108
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda1;

    invoke-direct {p3, v0}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    .line 109
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 113
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 117
    :try_start_50
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->verifyDexEntries(Ljava/util/List;Ljava/util/List;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;)Z

    move-result p0

    .line 119
    invoke-interface {p2, p0}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;->onVerificationCompleteForPackage(Z)V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_57} :catch_58

    return-void

    :catch_58
    move-exception p0

    .line 122
    invoke-interface {p2, p0}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;->onVerificationErrorForPackage(Ljava/lang/Exception;)V

    return-void

    :catch_5d
    move-exception p0

    .line 102
    invoke-interface {p2, p0}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;->onVerificationErrorForPackage(Ljava/lang/Exception;)V

    return-void

    :catch_62
    move-exception p0

    .line 74
    invoke-interface {p2, p0}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;->onVerificationErrorForPackage(Ljava/lang/Exception;)V

    return-void
.end method

.method private verifyDexEntries(Ljava/util/List;Ljava/util/List;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;)Z
    .registers 9

    .line 133
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;

    .line 134
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mParser:Lcom/android/server/sdksandbox/verifier/DexParser;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->getApkFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->getDexEntry()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mDexSymbols:Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;

    invoke-interface {v1, v2, v3, v4}, Lcom/android/server/sdksandbox/verifier/DexParser;->loadDexSymbols(Ljava/io/File;Ljava/lang/String;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;)V

    .line 135
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mDexSymbols:Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;

    invoke-interface {p3, v1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;->verify(Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;)Z

    move-result v1

    if-nez v1, :cond_29

    const/4 p0, 0x0

    return p0

    .line 138
    :cond_29
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->getEntryFilename()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_31
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public queueApkToLoad(Ljava/io/File;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;)V
    .registers 12

    .line 68
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    move-object v4, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/sdksandbox/verifier/SerialDexLoader;Ljava/io/File;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
