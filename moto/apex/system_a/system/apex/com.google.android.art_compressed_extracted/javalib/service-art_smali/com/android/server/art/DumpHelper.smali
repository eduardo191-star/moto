.class public Lcom/android/server/art/DumpHelper;
.super Ljava/lang/Object;
.source "DumpHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/DumpHelper$Injector;
    }
.end annotation


# instance fields
.field private final mInjector:Lcom/android/server/art/DumpHelper$Injector;


# direct methods
.method public static synthetic $r8$lambda$7lmIwKS7yhij9O9b9XIcHdg8MmU(Lcom/android/server/art/DumpHelper;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/DumpHelper;->lambda$dumpSecondaryDex$4(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8u-iS8nPDpPV1fl91Fsu5b0b2Lc(Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Z
    .registers 2

    .line 210
    invoke-static {p1, p0}, Lcom/android/server/art/DexUseManagerLocal;->isLoaderOtherApp(Lcom/android/server/art/DexUseManagerLocal$DexLoader;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZtL7HMI3Rh-ixQXmrLUjZmec1iE(Lcom/android/server/art/DumpHelper;Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/DumpHelper;->lambda$dump$0(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fSNUMG2CFyxGpZgEbF3EmnTmB4U(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 115
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$ksmgo6lWuQVkfdvq5obcuBeTn1E(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Lcom/android/server/art/DexUseManagerLocal$DexLoader;
    .registers 1

    .line 0
    return-object p0
.end method

.method public static synthetic $r8$lambda$oqsaIpEYsStirTDSoItuv7PL8Uo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 0
    return-object p0
.end method

.method public static synthetic $r8$lambda$q9NixjT7VYLHnlpB8qJk_945NRo(Lcom/android/server/art/DumpHelper;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/DumpHelper;->lambda$dumpUsedByOtherApps$7(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xqk0lACiNy_7OtXoPa0WAF6r26Q(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 121
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public constructor <init>(Lcom/android/server/art/ArtManagerLocal;)V
    .registers 3

    .line 59
    new-instance v0, Lcom/android/server/art/DumpHelper$Injector;

    invoke-direct {v0, p1}, Lcom/android/server/art/DumpHelper$Injector;-><init>(Lcom/android/server/art/ArtManagerLocal;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/DumpHelper;-><init>(Lcom/android/server/art/DumpHelper$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/DumpHelper$Injector;)V
    .registers 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/android/server/art/DumpHelper;->mInjector:Lcom/android/server/art/DumpHelper$Injector;

    return-void
.end method

.method private dumpFileStatuses(Lcom/android/server/art/IndentingPrintWriter;Ljava/util/List;)V
    .registers 7

    .line 194
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    .line 195
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getAbi()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getCompilerFilter()Ljava/lang/String;

    move-result-object v1

    .line 197
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getCompilationReason()Ljava/lang/String;

    move-result-object v2

    .line 198
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->isPrimaryAbi()Z

    move-result v3

    if-eqz v3, :cond_29

    const-string v3, " [primary-abi]"

    goto :goto_2b

    :cond_29
    const-string v3, ""

    :goto_2b
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 196
    const-string v1, "%s: [status=%s] [reason=%s]%s\n"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 199
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->increaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 200
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getLocationDebugString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "[location is %s]\n"

    invoke-virtual {p1, v0, p2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 201
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->decreaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    goto :goto_4

    :cond_48
    return-void
.end method

.method private dumpPrimaryDex(Lcom/android/server/art/IndentingPrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Ljava/lang/String;)V
    .registers 8

    const/4 v0, 0x0

    .line 146
    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getDexContainerFile()Ljava/lang/String;

    move-result-object v0

    .line 147
    const-string v1, "path: %s\n"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 148
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->increaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 149
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/DumpHelper;->dumpFileStatuses(Lcom/android/server/art/IndentingPrintWriter;Ljava/util/List;)V

    .line 150
    iget-object p3, p0, Lcom/android/server/art/DumpHelper;->mInjector:Lcom/android/server/art/DumpHelper$Injector;

    .line 151
    invoke-virtual {p3}, Lcom/android/server/art/DumpHelper$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p3

    invoke-virtual {p3, p4, v0}, Lcom/android/server/art/DexUseManagerLocal;->getPrimaryDexLoaders(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p3

    .line 150
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/art/DumpHelper;->dumpUsedByOtherApps(Lcom/android/server/art/IndentingPrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/Set;Ljava/lang/String;)V

    .line 153
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->decreaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    return-void
.end method

.method private dumpSecondaryDex(Lcom/android/server/art/IndentingPrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)V
    .registers 10

    const/4 v0, 0x0

    .line 160
    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getDexContainerFile()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-virtual {p5}, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;->fileVisibility()I

    move-result v1

    .line 162
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_1c

    .line 164
    const-string v1, " (removed)"

    goto :goto_24

    :cond_1c
    const/4 v3, 0x1

    if-ne v1, v3, :cond_22

    .line 165
    const-string v1, " (public)"

    goto :goto_24

    .line 166
    :cond_22
    const-string v1, ""

    :goto_24
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 162
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 167
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->increaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 168
    invoke-direct {p0, p1, p3}, Lcom/android/server/art/DumpHelper;->dumpFileStatuses(Lcom/android/server/art/IndentingPrintWriter;Ljava/util/List;)V

    .line 169
    invoke-virtual {p5}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->displayClassLoaderContext()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v1, "class loader context: %s\n"

    invoke-virtual {p1, v1, p3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 171
    invoke-virtual {p5}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->loaders()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v1, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda6;-><init>()V

    new-instance v2, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p4, v0}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/art/DumpHelper;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda8;-><init>()V

    new-instance v3, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda9;-><init>()V

    invoke-static {v1, v2, v0, v3}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/TreeMap;

    .line 180
    invoke-virtual {p3}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_a9

    .line 181
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->increaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 182
    invoke-virtual {p3}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_88
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a6

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 184
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s: %s\n"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_88

    .line 186
    :cond_a6
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->decreaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 188
    :cond_a9
    invoke-virtual {p5}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->loaders()Ljava/util/Set;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/art/DumpHelper;->dumpUsedByOtherApps(Lcom/android/server/art/IndentingPrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/Set;Ljava/lang/String;)V

    .line 189
    invoke-virtual {p1}, Lcom/android/server/art/IndentingPrintWriter;->decreaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    return-void
.end method

.method private dumpUsedByOtherApps(Lcom/android/server/art/IndentingPrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/Set;Ljava/lang/String;)V
    .registers 6

    .line 209
    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda4;

    invoke-direct {v0, p4}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    .line 210
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p3

    .line 211
    invoke-interface {p3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p3

    .line 212
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_3b

    .line 214
    invoke-interface {p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    .line 215
    invoke-interface {p3}, Ljava/util/stream/Stream;->sorted()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance p4, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda5;

    invoke-direct {p4, p0, p2}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/art/DumpHelper;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V

    .line 216
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string p2, ", "

    .line 217
    invoke-static {p2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 213
    const-string p2, "used by other apps: [%s]\n"

    invoke-virtual {p1, p2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    :cond_3b
    return-void
.end method

.method private getLoaderState(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;
    .registers 4

    .line 224
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 225
    invoke-virtual {p2}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p1

    if-nez p1, :cond_1d

    .line 230
    const-string p1, " (removed)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 233
    :cond_1d
    invoke-static {p1}, Lcom/android/server/art/Utils;->getPrimaryAbi(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/art/Utils$Abi;

    move-result-object p1

    .line 234
    invoke-virtual {p1}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, " (isa=%s)"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$dump$0(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;)V
    .registers 4

    .line 74
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/DumpHelper;->dumpPackage(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;)V

    return-void
.end method

.method private synthetic lambda$dumpSecondaryDex$4(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;
    .registers 4

    .line 174
    iget-object p0, p0, Lcom/android/server/art/DumpHelper;->mInjector:Lcom/android/server/art/DumpHelper$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/DumpHelper$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/DexUseManagerLocal;->getSecondaryClassLoaderContext(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$dumpUsedByOtherApps$7(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;
    .registers 3

    .line 216
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/DumpHelper;->getLoaderState(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V
    .registers 5

    .line 70
    invoke-interface {p2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v0

    .line 71
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 72
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda13;-><init>()V

    .line 73
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/art/DumpHelper;Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V

    .line 74
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 75
    invoke-static {}, Lcom/android/server/art/ArtJni;->getGarbageCollector()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "\nCurrent GC: %s\n"

    invoke-virtual {p1, p2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void
.end method

.method public dumpPackage(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;)V
    .registers 11

    .line 85
    invoke-interface {p3}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v0

    if-nez v0, :cond_fc

    invoke-interface {p3}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    if-nez v0, :cond_e

    goto/16 :goto_fc

    .line 89
    :cond_e
    new-instance v2, Lcom/android/server/art/IndentingPrintWriter;

    invoke-direct {v2, p1}, Lcom/android/server/art/IndentingPrintWriter;-><init>(Ljava/io/Writer;)V

    .line 91
    invoke-interface {p3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 92
    const-string p1, "[%s]\n"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {v2, p1, p3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 94
    iget-object p1, p0, Lcom/android/server/art/DumpHelper;->mInjector:Lcom/android/server/art/DumpHelper$Injector;

    .line 95
    invoke-virtual {p1}, Lcom/android/server/art/DumpHelper$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p1

    .line 96
    invoke-virtual {p1, p2, v5}, Lcom/android/server/art/ArtManagerLocal;->getDexoptStatus(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus;

    move-result-object p1

    .line 97
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus;->getDexContainerFileDexoptStatuses()Ljava/util/List;

    move-result-object p1

    .line 98
    iget-object p3, p0, Lcom/android/server/art/DumpHelper;->mInjector:Lcom/android/server/art/DumpHelper$Injector;

    .line 99
    invoke-virtual {p3}, Lcom/android/server/art/DumpHelper$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 100
    invoke-virtual {p3, v5, v0, v1}, Lcom/android/server/art/DexUseManagerLocal;->getCheckedSecondaryDexInfo(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object p3

    .line 103
    invoke-interface {p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda0;-><init>()V

    .line 105
    invoke-static {}, Ljava/util/function/Function;->identity()Ljava/util/function/Function;

    move-result-object v1

    .line 104
    invoke-static {v0, v1}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map;

    .line 108
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 111
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 112
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5f
    :goto_5f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    .line 113
    invoke-virtual {v3}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->isPrimaryDex()Z

    move-result v4

    if-eqz v4, :cond_84

    .line 115
    invoke-virtual {v3}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getDexContainerFile()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v4, v6}, Ljava/util/LinkedHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 116
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 117
    :cond_84
    invoke-virtual {v3}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getDexContainerFile()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 121
    invoke-virtual {v3}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getDexContainerFile()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v1, v4, v6}, Ljava/util/TreeMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 122
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 126
    :cond_a1
    invoke-virtual {v2}, Lcom/android/server/art/IndentingPrintWriter;->increaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 127
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_ac
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 128
    invoke-direct {p0, v2, p2, v0, v5}, Lcom/android/server/art/DumpHelper;->dumpPrimaryDex(Lcom/android/server/art/IndentingPrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_ac

    .line 130
    :cond_bc
    invoke-virtual {v1}, Ljava/util/TreeMap;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_f9

    .line 131
    const-string p1, "known secondary dex files:"

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v2}, Lcom/android/server/art/IndentingPrintWriter;->increaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 134
    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 135
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/util/List;

    .line 136
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    move-object v1, p0

    move-object v3, p2

    .line 135
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/DumpHelper;->dumpSecondaryDex(Lcom/android/server/art/IndentingPrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)V

    goto :goto_d2

    .line 138
    :cond_f6
    invoke-virtual {v2}, Lcom/android/server/art/IndentingPrintWriter;->decreaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    .line 140
    :cond_f9
    invoke-virtual {v2}, Lcom/android/server/art/IndentingPrintWriter;->decreaseIndent()Lcom/android/server/art/IndentingPrintWriter;

    :cond_fc
    :goto_fc
    return-void
.end method
