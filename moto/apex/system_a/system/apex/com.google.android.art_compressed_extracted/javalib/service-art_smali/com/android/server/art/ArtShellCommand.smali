.class public final Lcom/android/server/art/ArtShellCommand;
.super Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;
.source "ArtShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ArtShellCommand$Injector;,
        Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;,
        Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;
    }
.end annotation


# static fields
.field private static final sCancellationSignalMap:Ljava/util/Map;


# instance fields
.field private final mInjector:Lcom/android/server/art/ArtShellCommand$Injector;


# direct methods
.method public static synthetic $r8$lambda$24LWntf6B5gZIqWdZy3IENo385E(Lcom/android/server/art/ArtShellCommand;Ljava/util/Map;Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/ArtShellCommand;->lambda$handleBatchDexopt$1(Ljava/util/Map;Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nn1fKVZ4whc6sj47paKeT-3xdc8(Lcom/android/server/art/ArtShellCommand;Lcom/android/server/art/PreRebootDexoptJob;Ljava/util/concurrent/CompletableFuture;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/ArtShellCommand;->lambda$handlePrDexoptJobRunning$2(Lcom/android/server/art/PreRebootDexoptJob;Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OB9NwymxfrqWwbTmSyAS1zg0mv8(Ljava/lang/String;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Z
    .registers 2

    .line 1200
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_6-dd99gCLtMtTXsveXI4Ph3_1g(Ljava/lang/String;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Z
    .registers 3

    .line 1205
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$kvIFRTQsqw5x17A6xCsc68VOvLY(Lcom/android/server/art/ArtShellCommand;Ljava/io/PrintWriter;ILjava/lang/String;Lcom/android/server/art/model/OperationProgress;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/art/ArtShellCommand;->lambda$handleBatchDexopt$0(Ljava/io/PrintWriter;ILjava/lang/String;Lcom/android/server/art/model/OperationProgress;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sxyEaqxSod6U8OW3JmJaWxl_uqo(Ljava/lang/String;Ljava/util/List;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/List;Lcom/android/server/art/model/BatchDexoptParams$Builder;Landroid/os/CancellationSignal;)V
    .registers 7

    .line 939
    invoke-virtual {p3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    .line 940
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_f

    .line 941
    invoke-virtual {p5, p1}, Lcom/android/server/art/model/BatchDexoptParams$Builder;->setPackages(Ljava/util/List;)Lcom/android/server/art/model/BatchDexoptParams$Builder;

    :cond_f
    return-void
.end method

.method public static synthetic $r8$lambda$ugCRItWAG-Im1VVlErFJF2zADsE(Ljava/lang/String;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Z
    .registers 2

    .line 1221
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetsCancellationSignalMap()Ljava/util/Map;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/ArtShellCommand;->sCancellationSignalMap:Ljava/util/Map;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/art/ArtShellCommand;->sCancellationSignalMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal;)V
    .registers 4

    .line 109
    new-instance v0, Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-direct {v0, p1, p2}, Lcom/android/server/art/ArtShellCommand$Injector;-><init>(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/ArtShellCommand;-><init>(Lcom/android/server/art/ArtShellCommand$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/ArtShellCommand$Injector;)V
    .registers 2

    .line 113
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 114
    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    return-void
.end method

.method private allowLogRedirection()Z
    .registers 1

    .line 1340
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    const/4 p0, 0x0

    return p0
.end method

.method private dexoptPackages(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Z)I
    .registers 14

    .line 1244
    new-instance v0, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;

    invoke-direct {v0, p1, p5}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;-><init>(Ljava/io/PrintWriter;Z)V

    .line 1245
    :try_start_5
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz p5, :cond_29

    .line 1247
    invoke-direct {p0}, Lcom/android/server/art/ArtShellCommand;->allowLogRedirection()Z

    move-result v4

    if-eqz v4, :cond_29

    .line 1248
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getErrFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->wrap(Ljava/io/FileDescriptor;)Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;

    move-result-object v4
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_27

    goto :goto_2a

    :catchall_27
    move-exception p0

    goto :goto_6e

    :cond_29
    const/4 v4, 0x0

    :goto_2a
    if-eqz v4, :cond_3f

    .line 1251
    :try_start_2c
    invoke-virtual {p4}, Lcom/android/server/art/model/DexoptParams;->toBuilder()Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v5

    invoke-virtual {v4}, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->getFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/art/model/DexoptParams$Builder;->setLoggingFd(Landroid/os/ParcelFileDescriptor;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v5

    goto :goto_40

    :catchall_3d
    move-exception p0

    goto :goto_5f

    :cond_3f
    move-object v5, p4

    .line 1253
    :goto_40
    iget-object v6, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v6}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v6

    .line 1254
    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->get()Landroid/os/CancellationSignal;

    move-result-object v7

    .line 1253
    invoke-virtual {v6, p2, v2, v5, v7}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult;

    move-result-object v2
    :try_end_4e
    .catchall {:try_start_2c .. :try_end_4e} :catchall_3d

    if-eqz v4, :cond_53

    .line 1255
    :try_start_50
    invoke-virtual {v4}, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->close()V

    .line 1256
    :cond_53
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_5b

    move v3, v5

    :cond_5b
    invoke-direct {p0, p1, v2, p5, v3}, Lcom/android/server/art/ArtShellCommand;->printDexoptResult(Ljava/io/PrintWriter;Lcom/android/server/art/model/DexoptResult;ZZ)V
    :try_end_5e
    .catchall {:try_start_50 .. :try_end_5e} :catchall_27

    goto :goto_9

    :goto_5f
    if-eqz v4, :cond_69

    .line 1247
    :try_start_61
    invoke-virtual {v4}, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    goto :goto_69

    :catchall_65
    move-exception p1

    :try_start_66
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_69
    :goto_69
    throw p0
    :try_end_6a
    .catchall {:try_start_66 .. :try_end_6a} :catchall_27

    .line 1258
    :cond_6a
    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->close()V

    return v3

    .line 1244
    :goto_6e
    :try_start_6e
    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_72

    goto :goto_76

    :catchall_72
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_76
    throw p0
.end method

.method private dexoptResultStatusToSimpleString(I)Ljava/lang/String;
    .registers 2

    const/16 p0, 0xa

    if-eq p1, p0, :cond_c

    const/16 p0, 0x14

    if-ne p1, p0, :cond_9

    goto :goto_c

    .line 1266
    :cond_9
    const-string p0, "Failure"

    return-object p0

    .line 1265
    :cond_c
    :goto_c
    const-string p0, "Success"

    return-object p0
.end method

.method private enforceRootOrShell()V
    .registers 2

    .line 1167
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getCallingUid()I

    move-result p0

    if-eqz p0, :cond_15

    const/16 v0, 0x7d0

    if-ne p0, v0, :cond_d

    goto :goto_15

    .line 1169
    :cond_d
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "ART service shell commands need root or shell access"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_15
    :goto_15
    return-void
.end method

.method private getProgressMessageForBatchDexoptPass(ILjava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_30

    const/4 p0, 0x1

    if-eq p1, p0, :cond_22

    const/4 p0, 0x2

    if-ne p1, p0, :cond_b

    .line 1334
    const-string p0, "Dexopting apps (supplementary pass)"

    return-object p0

    .line 1336
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown batch dexopt pass "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1331
    :cond_22
    const-string p0, "bg-dexopt"

    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const-string p0, "Dexopting apps (main pass)"

    return-object p0

    .line 1332
    :cond_2d
    const-string p0, "Dexopting apps"

    return-object p0

    .line 1329
    :cond_30
    const-string p0, "Downgrading apps"

    return-object p0
.end method

.method private getSplitName(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1193
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1197
    :cond_8
    invoke-static {p2, p3}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p0

    .line 1198
    invoke-static {p0}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p0

    .line 1199
    new-instance p2, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda6;

    invoke-direct {p2, p4}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;)V

    .line 1200
    invoke-static {p0, p2}, Lcom/android/server/art/PrimaryDexUtils;->findDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/function/Predicate;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    move-result-object p2

    if-eqz p2, :cond_1c

    return-object p4

    .line 1204
    :cond_1c
    new-instance p2, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda7;

    invoke-direct {p2, p4}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda7;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p2}, Lcom/android/server/art/PrimaryDexUtils;->findDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/function/Predicate;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    move-result-object p0

    if-eqz p0, :cond_31

    .line 1207
    const-string p2, "Warning: Specifying a split using a filename is deprecated. Please use a split name (or an empty string for the base APK) instead"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1209
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1212
    :cond_31
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Split \'%s\' not found"

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getSplitNameByFullPath(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1218
    invoke-static {p1, p2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p0

    .line 1219
    invoke-static {p0}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p0

    .line 1220
    new-instance p1, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda4;

    invoke-direct {p1, p3}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    .line 1221
    invoke-static {p0, p1}, Lcom/android/server/art/PrimaryDexUtils;->findDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/function/Predicate;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 1223
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1225
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Code path \'%s\' not found"

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private handleArtCommand(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 8

    .line 159
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_e6

    goto/16 :goto_6a

    :sswitch_13
    const-string v1, "on-ota-staged"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    goto :goto_6a

    :cond_1c
    const/4 v4, 0x7

    goto :goto_6a

    :sswitch_1e
    const-string v1, "dexopt-packages"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27

    goto :goto_6a

    :cond_27
    const/4 v4, 0x6

    goto :goto_6a

    :sswitch_29
    const-string v1, "clear-app-profiles"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    goto :goto_6a

    :cond_32
    const/4 v4, 0x5

    goto :goto_6a

    :sswitch_34
    const-string v1, "pr-dexopt-job"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3d

    goto :goto_6a

    :cond_3d
    const/4 v4, 0x4

    goto :goto_6a

    :sswitch_3f
    const-string v1, "cleanup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_48

    goto :goto_6a

    :cond_48
    const/4 v4, 0x3

    goto :goto_6a

    :sswitch_4a
    const-string v1, "dump"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    goto :goto_6a

    :cond_53
    const/4 v4, 0x2

    goto :goto_6a

    :sswitch_55
    const-string v1, "configure-batch-dexopt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5e

    goto :goto_6a

    :cond_5e
    move v4, v2

    goto :goto_6a

    :sswitch_60
    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_69

    goto :goto_6a

    :cond_69
    move v4, v3

    :goto_6a
    packed-switch v4, :pswitch_data_108

    .line 205
    const-string p0, "Error: Unknown \'art\' sub-command \'%s\'\n"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 206
    const-string p0, "See \'pm help\' for help"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v2

    .line 196
    :pswitch_7c
    invoke-direct {p0, p1}, Lcom/android/server/art/ArtShellCommand;->handleOnOtaStaged(Ljava/io/PrintWriter;)I

    move-result p0

    return p0

    .line 162
    :pswitch_81
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/ArtShellCommand;->handleBatchDexopt(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    return p0

    .line 191
    :pswitch_86
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/android/server/art/ArtManagerLocal;->clearAppProfiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)V

    .line 192
    const-string p0, "Profiles cleared"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 199
    :pswitch_99
    invoke-direct {p0, p1}, Lcom/android/server/art/ArtShellCommand;->handlePrDexoptJob(Ljava/io/PrintWriter;)I

    move-result p0

    return p0

    .line 188
    :pswitch_9e
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/ArtShellCommand;->handleCleanup(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    return p0

    .line 179
    :pswitch_a3
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b3

    .line 181
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/art/ArtManagerLocal;->dumpPackage(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)V

    goto :goto_bc

    .line 183
    :cond_b3
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/ArtManagerLocal;->dump(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V

    :goto_bc
    return v3

    .line 202
    :pswitch_bd
    invoke-direct {p0, p1}, Lcom/android/server/art/ArtShellCommand;->handleConfigureBatchDexopt(Ljava/io/PrintWriter;)I

    move-result p0

    return p0

    .line 165
    :pswitch_c2
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 167
    sget-object p2, Lcom/android/server/art/ArtShellCommand;->sCancellationSignalMap:Ljava/util/Map;

    monitor-enter p2

    const/4 v0, 0x0

    .line 168
    :try_start_ca
    invoke-interface {p2, p0, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/CancellationSignal;

    .line 169
    monitor-exit p2
    :try_end_d1
    .catchall {:try_start_ca .. :try_end_d1} :catchall_e2

    if-nez p0, :cond_d9

    .line 171
    const-string p0, "Job not found"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v2

    .line 174
    :cond_d9
    invoke-virtual {p0}, Landroid/os/CancellationSignal;->cancel()V

    .line 175
    const-string p0, "Job cancelled"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    :catchall_e2
    move-exception p0

    .line 169
    :try_start_e3
    monitor-exit p2
    :try_end_e4
    .catchall {:try_start_e3 .. :try_end_e4} :catchall_e2

    throw p0

    nop

    :sswitch_data_e6
    .sparse-switch
        -0x5185d186 -> :sswitch_60
        -0x3cacdb4a -> :sswitch_55
        0x2f39f4 -> :sswitch_4a
        0x331156a4 -> :sswitch_3f
        0x454a1a57 -> :sswitch_34
        0x5b595d96 -> :sswitch_29
        0x6bc61c5e -> :sswitch_1e
        0x73caada5 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_108
    .packed-switch 0x0
        :pswitch_c2
        :pswitch_bd
        :pswitch_a3
        :pswitch_9e
        :pswitch_99
        :pswitch_86
        :pswitch_81
        :pswitch_7c
    .end packed-switch
.end method

.method private handleBatchDexopt(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 11

    const/4 v0, 0x0

    move-object v3, v0

    .line 624
    :goto_2
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2e

    .line 625
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v2, "-r"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 630
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Error: Unknown option: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 627
    :cond_29
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2e
    if-nez v3, :cond_36

    .line 635
    const-string p0, "Error: \'-r REASON\' is required"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 638
    :cond_36
    sget-object v0, Lcom/android/server/art/ReasonMapping;->BATCH_DEXOPT_REASONS:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    .line 639
    const-string p0, "Error: Invalid batch dexopt reason \'%s\'. Valid values are: %s\n"

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return v1

    .line 647
    :cond_48
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 648
    sget-object v0, Lcom/android/server/art/model/ArtFlags;->BATCH_DEXOPT_PASSES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_53
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 649
    new-instance v5, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, p1, v4, v3}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/art/ArtShellCommand;Ljava/io/PrintWriter;ILjava/lang/String;)V

    invoke-interface {v6, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    .line 657
    :cond_6c
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v5

    .line 658
    :try_start_70
    new-instance v7, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;

    invoke-direct {v7, p1, v1}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;-><init>(Ljava/io/PrintWriter;Z)V
    :try_end_75
    .catchall {:try_start_70 .. :try_end_75} :catchall_94

    .line 659
    :try_start_75
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    .line 660
    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v1

    .line 661
    invoke-virtual {v7}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->get()Landroid/os/CancellationSignal;

    move-result-object v4

    move-object v2, p2

    .line 660
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    .line 663
    new-instance v0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2, p1, v3}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/art/ArtShellCommand;Ljava/util/Map;Ljava/io/PrintWriter;Ljava/lang/String;)V

    invoke-static {v5, v0}, Lcom/android/server/art/Utils;->executeAndWait(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    :try_end_8c
    .catchall {:try_start_75 .. :try_end_8c} :catchall_97

    .line 675
    :try_start_8c
    invoke-virtual {v7}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->close()V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_94

    .line 676
    invoke-interface {v5}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const/4 p0, 0x0

    return p0

    :catchall_94
    move-exception v0

    move-object p0, v0

    goto :goto_a3

    :catchall_97
    move-exception v0

    move-object p0, v0

    .line 658
    :try_start_99
    invoke-virtual {v7}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->close()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_9d

    goto :goto_a2

    :catchall_9d
    move-exception v0

    move-object p1, v0

    :try_start_9f
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a2
    throw p0
    :try_end_a3
    .catchall {:try_start_9f .. :try_end_a3} :catchall_94

    .line 676
    :goto_a3
    invoke-interface {v5}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 677
    throw p0
.end method

.method private handleBgDexoptJob(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 11

    .line 400
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_88

    .line 402
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 404
    :goto_c
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 405
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 407
    :cond_16
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_35

    .line 408
    const-string v0, "Warning: Running \'pm bg-dexopt-job\' with package names is deprecated. Please use \'pm compile -r bg-dexopt PACKAGE_NAME\' instead"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 410
    new-instance v0, Lcom/android/server/art/model/DexoptParams$Builder;

    const-string v1, "bg-dexopt"

    invoke-direct {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;)V

    .line 411
    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v6

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .line 410
    invoke-direct/range {v2 .. v7}, Lcom/android/server/art/ArtShellCommand;->dexoptPackages(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Z)I

    move-result p0

    return p0

    :cond_35
    move-object v2, p0

    move-object v3, p1

    .line 415
    iget-object p0, v2, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    .line 416
    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getRunningBackgroundDexoptJob()Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    if-eqz p0, :cond_4e

    .line 418
    const-string p1, "Another job already running. Waiting for it to finish... To cancel it, run \'pm bg-dexopt-job --cancel\'. in a separate shell."

    invoke-virtual {v3, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 420
    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V

    .line 421
    invoke-static {p0}, Lcom/android/server/art/Utils;->getFuture(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 423
    :cond_4e
    iget-object p0, v2, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    .line 424
    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->startBackgroundDexoptJobAndReturnFuture()Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    .line 425
    const-string p1, "Job running...  To cancel it, run \'pm bg-dexopt-job --cancel\'. in a separate shell."

    invoke-virtual {v3, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 427
    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V

    .line 428
    invoke-static {p0}, Lcom/android/server/art/Utils;->getFuture(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/BackgroundDexoptJob$Result;

    .line 429
    instance-of p1, p0, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    if-eqz p1, :cond_7e

    .line 430
    check-cast p0, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    .line 431
    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->isCancelled()Z

    move-result p0

    if-eqz p0, :cond_78

    .line 432
    const-string p0, "Job cancelled. See logs for details"

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_87

    .line 434
    :cond_78
    const-string p0, "Job finished. See logs for details"

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_87

    .line 436
    :cond_7e
    instance-of p0, p0, Lcom/android/server/art/BackgroundDexoptJob$FatalErrorResult;

    if-eqz p0, :cond_87

    .line 438
    const-string p0, "Job encountered a fatal error"

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_87
    :goto_87
    return v1

    :cond_88
    move-object v2, p0

    move-object v3, p1

    .line 442
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 p1, 0x1

    const/4 p2, -0x1

    sparse-switch p0, :sswitch_data_10c

    goto :goto_b7

    :sswitch_97
    const-string p0, "--enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a0

    goto :goto_b7

    :cond_a0
    const/4 p2, 0x2

    goto :goto_b7

    :sswitch_a2
    const-string p0, "--cancel"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ab

    goto :goto_b7

    :cond_ab
    move p2, p1

    goto :goto_b7

    :sswitch_ad
    const-string p0, "--disable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b6

    goto :goto_b7

    :cond_b6
    move p2, v1

    :goto_b7
    packed-switch p2, :pswitch_data_11a

    .line 469
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Error: Unknown option: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 448
    :pswitch_cf
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p0

    .line 450
    :try_start_d3
    iget-object p2, v2, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p2}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/art/ArtManagerLocal;->scheduleBackgroundDexoptJob()I
    :try_end_dc
    .catchall {:try_start_d3 .. :try_end_dc} :catchall_e5

    .line 452
    invoke-static {p0, p1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 454
    const-string p0, "Background dexopt job enabled"

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    :catchall_e5
    move-exception v0

    move-object p2, v0

    .line 452
    invoke-static {p0, p1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 453
    throw p2

    .line 444
    :pswitch_eb
    invoke-direct {v2, v3}, Lcom/android/server/art/ArtShellCommand;->handleCancelBgDexoptJob(Ljava/io/PrintWriter;)I

    move-result p0

    return p0

    .line 459
    :pswitch_f0
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p0

    .line 461
    :try_start_f4
    iget-object p2, v2, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p2}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/art/ArtManagerLocal;->unscheduleBackgroundDexoptJob()V
    :try_end_fd
    .catchall {:try_start_f4 .. :try_end_fd} :catchall_106

    .line 463
    invoke-static {p0, p1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 465
    const-string p0, "Background dexopt job disabled"

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    :catchall_106
    move-exception v0

    move-object p2, v0

    .line 463
    invoke-static {p0, p1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 464
    throw p2

    :sswitch_data_10c
    .sparse-switch
        -0x49c576b8 -> :sswitch_ad
        0x3d877c1a -> :sswitch_a2
        0x41a27323 -> :sswitch_97
    .end sparse-switch

    :pswitch_data_11a
    .packed-switch 0x0
        :pswitch_f0
        :pswitch_eb
        :pswitch_cf
    .end packed-switch
.end method

.method private handleCancelBgDexoptJob(Ljava/io/PrintWriter;)I
    .registers 2

    .line 475
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->cancelBackgroundDexoptJob()V

    .line 476
    const-string p0, "Background dexopt job cancelled"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private handleCancelPrDexoptJob(Ljava/io/PrintWriter;)I
    .registers 2

    .line 911
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/PreRebootDexoptJob;->cancelAny()V

    .line 912
    const-string p0, "Pre-reboot Dexopt job cancelled"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private handleCleanup(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 5

    .line 482
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/art/ArtManagerLocal;->cleanup(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)J

    move-result-wide v0

    .line 483
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "Freed %d bytes\n"

    invoke-virtual {p1, p2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    const/4 p0, 0x0

    return p0
.end method

.method private handleCompile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v4, 0x0

    move-object v6, v4

    move-object v7, v6

    move-object v8, v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 228
    :goto_15
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_196

    .line 229
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v18

    sparse-switch v18, :sswitch_data_272

    const/4 v5, -0x1

    const/16 v18, 0x1

    goto/16 :goto_105

    :sswitch_2a
    const/16 v18, 0x1

    const-string v5, "--check-prof"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_36

    goto/16 :goto_102

    :cond_36
    const/16 v5, 0xe

    goto/16 :goto_105

    :sswitch_3a
    const/16 v18, 0x1

    const-string v5, "--full"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_46

    goto/16 :goto_102

    :cond_46
    const/16 v5, 0xd

    goto/16 :goto_105

    :sswitch_4a
    const/16 v18, 0x1

    const-string v5, "--secondary-dex"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_56

    goto/16 :goto_102

    :cond_56
    const/16 v5, 0xc

    goto/16 :goto_105

    :sswitch_5a
    const/16 v18, 0x1

    const-string v5, "--force-merge-profile"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_66

    goto/16 :goto_102

    :cond_66
    const/16 v5, 0xb

    goto/16 :goto_105

    :sswitch_6a
    const/16 v18, 0x1

    const-string v5, "--primary-dex"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_76

    goto/16 :goto_102

    :cond_76
    const/16 v5, 0xa

    goto/16 :goto_105

    :sswitch_7a
    const/16 v18, 0x1

    const-string v5, "-v"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_86

    goto/16 :goto_102

    :cond_86
    const/16 v5, 0x9

    goto/16 :goto_105

    :sswitch_8a
    const/16 v18, 0x1

    const-string v5, "-r"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_96

    goto/16 :goto_102

    :cond_96
    const/16 v5, 0x8

    goto/16 :goto_105

    :sswitch_9a
    const/16 v18, 0x1

    const-string v5, "-p"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a6

    goto/16 :goto_102

    :cond_a6
    const/4 v5, 0x7

    goto/16 :goto_105

    :sswitch_a9
    const/16 v18, 0x1

    const-string v5, "-m"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b4

    goto :goto_102

    :cond_b4
    const/4 v5, 0x6

    goto :goto_105

    :sswitch_b6
    const/16 v18, 0x1

    const-string v5, "-f"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c1

    goto :goto_102

    :cond_c1
    const/4 v5, 0x5

    goto :goto_105

    :sswitch_c3
    const/16 v18, 0x1

    const-string v5, "-c"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ce

    goto :goto_102

    :cond_ce
    const/4 v5, 0x4

    goto :goto_105

    :sswitch_d0
    const/16 v18, 0x1

    const-string v5, "-a"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_db

    goto :goto_102

    :cond_db
    const/4 v5, 0x3

    goto :goto_105

    :sswitch_dd
    const/16 v18, 0x1

    const-string v5, "--include-dependencies"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e8

    goto :goto_102

    :cond_e8
    const/4 v5, 0x2

    goto :goto_105

    :sswitch_ea
    const/16 v18, 0x1

    const-string v5, "--split"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f5

    goto :goto_102

    :cond_f5
    move/from16 v5, v18

    goto :goto_105

    :sswitch_f8
    const/16 v18, 0x1

    const-string v5, "--reset"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_104

    :goto_102
    const/4 v5, -0x1

    goto :goto_105

    :cond_104
    const/4 v5, 0x0

    :goto_105
    packed-switch v5, :pswitch_data_2b0

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: Unknown option: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v18

    .line 284
    :pswitch_11d
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    .line 285
    const-string v3, "Warning: Ignoring obsolete flag \'--check-prof\'. It is unconditionally enabled now"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_15

    :pswitch_127
    const/4 v10, 0x7

    goto/16 :goto_15

    :pswitch_12a
    or-int/lit8 v10, v10, 0x2

    goto/16 :goto_15

    :pswitch_12e
    move/from16 v13, v18

    goto/16 :goto_15

    :pswitch_132
    or-int/lit8 v10, v10, 0x1

    goto/16 :goto_15

    .line 290
    :pswitch_136
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v3

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14d

    .line 291
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v3

    move/from16 v5, v18

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    move-object v8, v3

    :cond_14d
    const/16 v17, 0x1

    goto/16 :goto_15

    .line 234
    :pswitch_151
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    goto/16 :goto_15

    .line 241
    :pswitch_158
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/server/art/ArtShellCommand;->parsePriorityClass(Ljava/lang/String;)I

    move-result v11

    goto/16 :goto_15

    .line 237
    :pswitch_162
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    const/4 v14, 0x1

    goto/16 :goto_15

    :pswitch_16a
    const/4 v12, 0x1

    goto/16 :goto_15

    .line 266
    :pswitch_16d
    const-string v3, "Warning: Flag \'-c\' is deprecated and usually produces undesired results. Please use one of the following commands instead."

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 268
    const-string v3, "- To clear the local profiles only, use \'pm art clear-app-profiles PACKAGE_NAME\'. (The existing dexopt artifacts will be kept, even if they are derived from the profiles.)"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 272
    const-string v3, "- To clear the local profiles and also clear the dexopt artifacts that are derived from them, use \'pm compile --reset PACKAGE_NAME\'. (The package will be reset to the initial state as if it\'s newly installed, which means the package will be re-dexopted if necessary, and cloud profiles will be used if exist.)"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 277
    const-string v3, "- To re-dexopt the package with no profile, use \'pm compile -m verify -f PACKAGE_NAME\'. (The local profiles will be kept but not used during the dexopt. The dexopt artifacts are guaranteed to have no compiled code.)"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v16, 0x1

    goto/16 :goto_15

    :pswitch_185
    const/4 v9, 0x1

    goto/16 :goto_15

    :pswitch_188
    or-int/lit8 v10, v10, 0x4

    goto/16 :goto_15

    .line 260
    :pswitch_18c
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    move-object v7, v3

    goto/16 :goto_15

    :pswitch_193
    const/4 v15, 0x1

    goto/16 :goto_15

    :cond_196
    if-eqz v9, :cond_1a5

    .line 304
    invoke-interface {v2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-static {v3}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    goto :goto_1ad

    .line 305
    :cond_1a5
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 307
    :goto_1ad
    new-instance v5, Lcom/android/server/art/model/DexoptParams$Builder;

    move/from16 v19, v9

    const-string v9, "cmdline"

    invoke-direct {v5, v9}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;)V

    if-eqz v4, :cond_1d9

    .line 309
    const-string v9, "inactive"

    invoke-virtual {v4, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1c5

    .line 310
    const-string v9, "Warning: \'-r inactive\' produces undesired results."

    invoke-virtual {v1, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_1c5
    if-nez v6, :cond_1ce

    .line 313
    invoke-static {v4}, Lcom/android/server/art/ReasonMapping;->getCompilerFilterForReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/android/server/art/model/DexoptParams$Builder;->setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_1ce
    const/4 v9, -0x1

    if-ne v11, v9, :cond_1da

    .line 316
    invoke-static {v4}, Lcom/android/server/art/ReasonMapping;->getPriorityClassForReason(Ljava/lang/String;)B

    move-result v4

    invoke-virtual {v5, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setPriorityClass(I)Lcom/android/server/art/model/DexoptParams$Builder;

    goto :goto_1da

    :cond_1d9
    const/4 v9, -0x1

    :cond_1da
    :goto_1da
    if-eqz v6, :cond_1df

    .line 320
    invoke-virtual {v5, v6}, Lcom/android/server/art/model/DexoptParams$Builder;->setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_1df
    if-eq v11, v9, :cond_1e4

    .line 323
    invoke-virtual {v5, v11}, Lcom/android/server/art/model/DexoptParams$Builder;->setPriorityClass(I)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_1e4
    if-eqz v12, :cond_1eb

    const/16 v4, 0x10

    .line 326
    invoke-virtual {v5, v4, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_1eb
    if-eqz v13, :cond_1f2

    const/16 v4, 0x100

    .line 329
    invoke-virtual {v5, v4, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_1f2
    if-eqz v14, :cond_1f9

    const/16 v4, 0x200

    .line 333
    invoke-virtual {v5, v4, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_1f9
    if-eqz v7, :cond_225

    if-eqz v10, :cond_205

    .line 338
    const-string v0, "Error: \'--primary-dex\', \'--secondary-dex\', \'--include-dependencies\', or \'--full\' must not be set when \'--split\' is set."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v18, 0x1

    return v18

    :cond_205
    const/16 v18, 0x1

    if-eqz v19, :cond_20f

    .line 344
    const-string v0, "Error:  \'-a\' cannot be specified together with \'--split\'"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v18

    :cond_20f
    const/16 v4, 0x20

    .line 348
    invoke-virtual {v5, v4, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v4

    const/4 v6, 0x0

    .line 349
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-direct {v0, v1, v2, v9, v7}, Lcom/android/server/art/ArtShellCommand;->getSplitName(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/android/server/art/model/DexoptParams$Builder;->setSplitName(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    move/from16 v10, v18

    :cond_225
    if-eqz v10, :cond_22c

    const/4 v4, 0x7

    .line 352
    invoke-virtual {v5, v10, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    goto :goto_231

    :cond_22c
    const/4 v4, 0x7

    const/4 v6, 0x5

    .line 356
    invoke-virtual {v5, v6, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    :goto_231
    if-eqz v19, :cond_238

    const/4 v4, 0x4

    const/4 v6, 0x0

    .line 363
    invoke-virtual {v5, v6, v4}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_238
    if-eqz v8, :cond_23d

    .line 366
    invoke-virtual {v5, v8}, Lcom/android/server/art/model/DexoptParams$Builder;->setVerboseLogTags(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    :cond_23d
    if-eqz v15, :cond_246

    move/from16 v4, v17

    .line 370
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/server/art/ArtShellCommand;->resetPackages(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Z)I

    move-result v0

    return v0

    :cond_246
    move/from16 v4, v17

    if-eqz v16, :cond_264

    .line 375
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_24e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_264

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 376
    iget-object v8, v0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v8}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v8

    invoke-virtual {v8, v2, v7}, Lcom/android/server/art/ArtManagerLocal;->clearAppProfiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)V

    goto :goto_24e

    .line 379
    :cond_264
    invoke-virtual {v5}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v5

    move-object/from16 v20, v5

    move v5, v4

    move-object/from16 v4, v20

    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/ArtShellCommand;->dexoptPackages(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Z)I

    move-result v0

    return v0

    :sswitch_data_272
    .sparse-switch
        -0x60476451 -> :sswitch_f8
        -0x60346686 -> :sswitch_ea
        -0x5e006c32 -> :sswitch_dd
        0x5d4 -> :sswitch_d0
        0x5d6 -> :sswitch_c3
        0x5d9 -> :sswitch_b6
        0x5e0 -> :sswitch_a9
        0x5e3 -> :sswitch_9a
        0x5e5 -> :sswitch_8a
        0x5e9 -> :sswitch_7a
        0x137a6c2c -> :sswitch_6a
        0x477c3412 -> :sswitch_5a
        0x4baaae9e -> :sswitch_4a
        0x4f74582f -> :sswitch_3a
        0x64c6429e -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_2b0
    .packed-switch 0x0
        :pswitch_193
        :pswitch_18c
        :pswitch_188
        :pswitch_185
        :pswitch_16d
        :pswitch_16a
        :pswitch_162
        :pswitch_158
        :pswitch_151
        :pswitch_136
        :pswitch_132
        :pswitch_12e
        :pswitch_12a
        :pswitch_127
        :pswitch_11d
    .end packed-switch
.end method

.method private handleConfigureBatchDexopt(Ljava/io/PrintWriter;)I
    .registers 6

    .line 918
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 921
    :goto_6
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_42

    .line 922
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v3, "-r"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d

    const-string v3, "--package"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    .line 930
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error: Unknown option: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    .line 927
    :cond_35
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 924
    :cond_3d
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    .line 937
    :cond_42
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda1;-><init>()V

    new-instance v2, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v0}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {p0, p1, v2}, Lcom/android/server/art/ArtManagerLocal;->setBatchDexoptStartCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$BatchDexoptStartCallback;)V

    const/4 p0, 0x0

    return p0
.end method

.method private handleDeleteDexopt(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 5

    .line 489
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    .line 490
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 489
    invoke-virtual {v0, p2, p0}, Lcom/android/server/art/ArtManagerLocal;->deleteDexoptArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DeleteResult;

    move-result-object p0

    .line 491
    invoke-virtual {p0}, Lcom/android/server/art/model/DeleteResult;->getFreedBytes()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "Freed %d bytes\n"

    invoke-virtual {p1, p2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    const/4 p0, 0x0

    return p0
.end method

.method private handleDumpProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    .line 575
    :goto_2
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2b

    .line 576
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v1, "--dump-classes-and-methods"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_29

    .line 582
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Error: Unknown option: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    :cond_29
    move v1, v3

    goto :goto_2

    .line 587
    :cond_2b
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 589
    invoke-static {p2, v2}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v3

    .line 590
    invoke-static {v3}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v3

    .line 591
    new-instance v4, Lcom/android/server/art/Utils$Tracing;

    const-string v5, "dump profiles"

    invoke-direct {v4, v5}, Lcom/android/server/art/Utils$Tracing;-><init>(Ljava/lang/String;)V

    .line 596
    :try_start_3e
    const-string v5, "Waiting for app processes to flush profiles..."

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 597
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 598
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 599
    iget-object v7, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v7}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v7

    invoke-virtual {v7, p2, v2}, Lcom/android/server/art/ArtManagerLocal;->flushProfiles(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6b

    .line 600
    const-string v7, "App processes flushed profiles in %dms\n"

    .line 601
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v5

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 600
    invoke-virtual {p1, v7, v5}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_70

    :catchall_69
    move-exception p0

    goto :goto_ac

    .line 603
    :cond_6b
    const-string v5, "Timed out while waiting for app processes to flush profiles"

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 606
    :goto_70
    invoke-static {v3}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfo(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_78
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    .line 607
    invoke-virtual {v5}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/art/PrimaryDexUtils;->getProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 610
    const-string v7, "%s-%s.prof.txt"

    filled-new-array {v2, v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 611
    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 612
    iget-object v7, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v7}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v7

    .line 613
    invoke-virtual {v5}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object v5

    .line 612
    invoke-virtual {v7, p2, v2, v5, v1}, Lcom/android/server/art/ArtManagerLocal;->dumpAppProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;Z)Landroid/os/ParcelFileDescriptor;

    move-result-object v5

    .line 614
    invoke-direct {p0, p1, v5, v6}, Lcom/android/server/art/ArtShellCommand;->writeProfileFdContentsToFile(Ljava/io/PrintWriter;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V
    :try_end_a7
    .catchall {:try_start_3e .. :try_end_a7} :catchall_69

    goto :goto_78

    .line 616
    :cond_a8
    invoke-virtual {v4}, Lcom/android/server/art/Utils$Tracing;->close()V

    return v0

    .line 591
    :goto_ac
    :try_start_ac
    invoke-virtual {v4}, Lcom/android/server/art/Utils$Tracing;->close()V
    :try_end_af
    .catchall {:try_start_ac .. :try_end_af} :catchall_b0

    goto :goto_b4

    :catchall_b0
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b4
    throw p0
.end method

.method private handleForceDexopt(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 10

    .line 385
    const-string v0, "Warning: \'pm force-dex-opt\' is deprecated. Please use \'pm compile -f PACKAGE_NAME\' instead"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 387
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v0, Lcom/android/server/art/model/DexoptParams$Builder;

    const-string v1, "cmdline"

    invoke-direct {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x10

    .line 389
    invoke-virtual {v0, v1, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x7

    .line 390
    invoke-virtual {v0, v1, v2}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    .line 394
    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 387
    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/ArtShellCommand;->dexoptPackages(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Z)I

    move-result p0

    return p0
.end method

.method private handleOnOtaStaged(Ljava/io/PrintWriter;)I
    .registers 7

    .line 683
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_d

    .line 684
    const-string p0, "Error: Unsupported command \'on-ota-staged\'"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 688
    :cond_d
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getCallingUid()I

    move-result v0

    if-nez v0, :cond_81

    const/4 v0, 0x0

    move-object v2, v0

    .line 697
    :goto_17
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    const-string v4, "--start"

    if-eqz v3, :cond_4c

    .line 698
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4a

    const-string v2, "--slot"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_45

    .line 706
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error: Unknown option: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 700
    :cond_45
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    goto :goto_17

    :cond_4a
    move-object v0, v3

    goto :goto_17

    .line 711
    :cond_4c
    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    if-eqz v2, :cond_5a

    .line 713
    const-string p0, "Error: \'--slot\' cannot be specified together with \'--start\'"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 716
    :cond_5a
    invoke-direct {p0, p1}, Lcom/android/server/art/ArtShellCommand;->handleOnOtaStagedStart(Ljava/io/PrintWriter;)I

    move-result p0

    return p0

    :cond_5f
    if-nez v2, :cond_67

    .line 719
    const-string p0, "Error: \'--slot\' must be specified"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 723
    :cond_67
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob;->isAsyncForOta()Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 724
    invoke-direct {p0, p1, v2}, Lcom/android/server/art/ArtShellCommand;->handleSchedulePrDexoptJob(Ljava/io/PrintWriter;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 727
    :cond_7c
    invoke-direct {p0, p1, v2, v1}, Lcom/android/server/art/ArtShellCommand;->handleRunPrDexoptJob(Ljava/io/PrintWriter;Ljava/lang/String;Z)I

    move-result p0

    return p0

    .line 690
    :cond_81
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Only root can call \'on-ota-staged\'"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private handleOnOtaStagedStart(Ljava/io/PrintWriter;)I
    .registers 3

    .line 824
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object v0

    .line 829
    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob;->notifyUpdateEngineReady()Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    if-nez v0, :cond_17

    .line 831
    const-string p0, "No waiting job found"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    .line 835
    :cond_17
    invoke-direct {p0, p1, v0}, Lcom/android/server/art/ArtShellCommand;->handlePrDexoptJobRunning(Ljava/io/PrintWriter;Ljava/util/concurrent/CompletableFuture;)I

    move-result p0

    return p0
.end method

.method private handlePrDexoptJob(Ljava/io/PrintWriter;)I
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 733
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_11

    .line 734
    const-string v0, "Error: Unsupported command \'pr-dexopt-job\'"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    :cond_11
    const/4 v2, 0x0

    move-object v4, v2

    .line 742
    :goto_13
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v5

    const-string v6, "--version"

    const/4 v7, 0x4

    const-string v8, "--test"

    const/4 v9, 0x2

    const-string v10, "--cancel"

    const-string v11, "--run"

    const-string v12, "--schedule"

    const/4 v13, -0x1

    const/4 v14, 0x3

    const/4 v15, 0x0

    if-eqz v5, :cond_90

    .line 743
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v16

    sparse-switch v16, :sswitch_data_114

    :goto_32
    move v7, v13

    goto :goto_69

    :sswitch_34
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3b

    goto :goto_32

    :cond_3b
    const/4 v7, 0x5

    goto :goto_69

    :sswitch_3d
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_69

    goto :goto_32

    :sswitch_44
    const-string v6, "--slot"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4d

    goto :goto_32

    :cond_4d
    move v7, v14

    goto :goto_69

    :sswitch_4f
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_56

    goto :goto_32

    :cond_56
    move v7, v9

    goto :goto_69

    :sswitch_58
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5f

    goto :goto_32

    :cond_5f
    move v7, v3

    goto :goto_69

    :sswitch_61
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_68

    goto :goto_32

    :cond_68
    move v7, v15

    :cond_69
    :goto_69
    packed-switch v7, :pswitch_data_12e

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: Unknown option: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 745
    :pswitch_81
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    goto :goto_13

    :pswitch_86
    if-eqz v2, :cond_8e

    .line 753
    const-string v0, "Error: Only one mode can be specified"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    :cond_8e
    move-object v2, v5

    goto :goto_13

    :cond_90
    if-nez v2, :cond_98

    .line 765
    const-string v0, "Error: No mode specified"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    :cond_98
    if-eqz v4, :cond_ab

    .line 769
    iget-object v5, v0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v5}, Lcom/android/server/art/ArtShellCommand$Injector;->getCallingUid()I

    move-result v5

    if-nez v5, :cond_a3

    goto :goto_ab

    .line 770
    :cond_a3
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Only root can specify \'--slot\'"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 773
    :cond_ab
    :goto_ab
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_13e

    :goto_b5
    move v3, v13

    goto :goto_e1

    :sswitch_b7
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_be

    goto :goto_b5

    :cond_be
    move v3, v7

    goto :goto_e1

    :sswitch_c0
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c7

    goto :goto_b5

    :cond_c7
    move v3, v14

    goto :goto_e1

    :sswitch_c9
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d0

    goto :goto_b5

    :cond_d0
    move v3, v9

    goto :goto_e1

    :sswitch_d2
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e1

    goto :goto_b5

    :sswitch_d9
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e0

    goto :goto_b5

    :cond_e0
    move v3, v15

    :cond_e1
    :goto_e1
    packed-switch v3, :pswitch_data_154

    .line 791
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown mode: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 775
    :pswitch_fb
    invoke-virtual {v1, v14}, Ljava/io/PrintWriter;->println(I)V

    return v15

    .line 778
    :pswitch_ff
    invoke-direct/range {p0 .. p1}, Lcom/android/server/art/ArtShellCommand;->handleTestPrDexoptJob(Ljava/io/PrintWriter;)I

    move-result v0

    return v0

    .line 788
    :pswitch_104
    invoke-direct/range {p0 .. p1}, Lcom/android/server/art/ArtShellCommand;->handleCancelPrDexoptJob(Ljava/io/PrintWriter;)I

    move-result v0

    return v0

    .line 784
    :pswitch_109
    invoke-direct {v0, v1, v4, v15}, Lcom/android/server/art/ArtShellCommand;->handleRunPrDexoptJob(Ljava/io/PrintWriter;Ljava/lang/String;Z)I

    move-result v0

    return v0

    .line 786
    :pswitch_10e
    invoke-direct {v0, v1, v4}, Lcom/android/server/art/ArtShellCommand;->handleSchedulePrDexoptJob(Ljava/io/PrintWriter;Ljava/lang/String;)I

    move-result v0

    return v0

    nop

    :sswitch_data_114
    .sparse-switch
        -0x28a907c9 -> :sswitch_61
        0x29050eb -> :sswitch_58
        0x3d877c1a -> :sswitch_4f
        0x4f7a1f9e -> :sswitch_44
        0x4f7a7a32 -> :sswitch_3d
        0x67918338 -> :sswitch_34
    .end sparse-switch

    :pswitch_data_12e
    .packed-switch 0x0
        :pswitch_86
        :pswitch_86
        :pswitch_86
        :pswitch_81
        :pswitch_86
        :pswitch_86
    .end packed-switch

    :sswitch_data_13e
    .sparse-switch
        -0x28a907c9 -> :sswitch_d9
        0x29050eb -> :sswitch_d2
        0x3d877c1a -> :sswitch_c9
        0x4f7a7a32 -> :sswitch_c0
        0x67918338 -> :sswitch_b7
    .end sparse-switch

    :pswitch_data_154
    .packed-switch 0x0
        :pswitch_10e
        :pswitch_109
        :pswitch_104
        :pswitch_ff
        :pswitch_fb
    .end packed-switch
.end method

.method private handlePrDexoptJobRunning(Ljava/io/PrintWriter;Ljava/util/concurrent/CompletableFuture;)I
    .registers 7

    .line 841
    const-string v0, "Interrupted"

    iget-object v1, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object v1

    .line 847
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v1, p2}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/art/ArtShellCommand;Lcom/android/server/art/PreRebootDexoptJob;Ljava/util/concurrent/CompletableFuture;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 866
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 867
    const-string p0, "Job running...  To cancel it, press Ctrl+C or run \'pm art pr-dexopt-job --cancel\' in a separate shell."

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 869
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 872
    :try_start_21
    invoke-static {p2}, Lcom/android/server/art/Utils;->getFuture(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 873
    const-string p0, "Job finished. See logs for details"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_29} :catch_37
    .catchall {:try_start_21 .. :try_end_29} :catchall_35

    .line 878
    :goto_29
    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 880
    :try_start_2c
    invoke-virtual {v2}, Ljava/lang/Thread;->join()V
    :try_end_2f
    .catch Ljava/lang/InterruptedException; {:try_start_2c .. :try_end_2f} :catch_30

    goto :goto_41

    :catch_30
    move-exception p0

    .line 882
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_41

    :catchall_35
    move-exception p0

    goto :goto_43

    :catch_37
    move-exception p0

    .line 875
    :try_start_38
    const-string p2, "Job encountered a fatal error"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 876
    invoke-virtual {p0, p1}, Ljava/lang/RuntimeException;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_40
    .catchall {:try_start_38 .. :try_end_40} :catchall_35

    goto :goto_29

    :goto_41
    const/4 p0, 0x0

    return p0

    .line 878
    :goto_43
    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 880
    :try_start_46
    invoke-virtual {v2}, Ljava/lang/Thread;->join()V
    :try_end_49
    .catch Ljava/lang/InterruptedException; {:try_start_46 .. :try_end_49} :catch_4a

    goto :goto_4e

    :catch_4a
    move-exception p1

    .line 882
    invoke-static {v0, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 884
    :goto_4e
    throw p0
.end method

.method private handleRunPrDexoptJob(Ljava/io/PrintWriter;Ljava/lang/String;Z)I
    .registers 5

    .line 811
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object v0

    .line 813
    invoke-virtual {v0, p2, p3}, Lcom/android/server/art/PreRebootDexoptJob;->onUpdateReadyStartNow(Ljava/lang/String;Z)Ljava/util/concurrent/CompletableFuture;

    move-result-object p2

    if-nez p2, :cond_17

    .line 815
    const-string p0, "Job disabled by system property"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    .line 819
    :cond_17
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/ArtShellCommand;->handlePrDexoptJobRunning(Ljava/io/PrintWriter;Ljava/util/concurrent/CompletableFuture;)I

    move-result p0

    return p0
.end method

.method private handleSchedulePrDexoptJob(Ljava/io/PrintWriter;Ljava/lang/String;)I
    .registers 4

    .line 891
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    .line 892
    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/art/PreRebootDexoptJob;->onUpdateReadyImpl(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_39

    const/4 p2, 0x1

    if-eq p0, p2, :cond_33

    const/4 v0, 0x2

    if-ne p0, v0, :cond_1c

    .line 898
    const-string p0, "Pre-reboot Dexopt job disabled by system property"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p2

    .line 905
    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown result code: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 901
    :cond_33
    const-string p0, "Failed to schedule Pre-reboot Dexopt job"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p2

    .line 895
    :cond_39
    const-string p0, "Pre-reboot Dexopt job scheduled"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private handleSnapshotAppProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    if-eqz p4, :cond_d

    .line 562
    const-string v0, "-split_%s.apk"

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_d
    const-string v0, ""

    :goto_f
    filled-new-array {p3, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 561
    const-string v1, "%s%s.prof"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 563
    iget-object v1, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    .line 564
    invoke-virtual {v1}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v1

    invoke-virtual {v1, p2, p3, p4}, Lcom/android/server/art/ArtManagerLocal;->snapshotAppProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p2

    .line 565
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/art/ArtShellCommand;->writeProfileFdContentsToFile(Ljava/io/PrintWriter;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private handleSnapshotBootProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 4

    .line 553
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/server/art/ArtManagerLocal;->snapshotBootImageProfile(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)Landroid/os/ParcelFileDescriptor;

    move-result-object p2

    .line 554
    const-string v0, "android.prof"

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/art/ArtShellCommand;->writeProfileFdContentsToFile(Ljava/io/PrintWriter;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private handleSnapshotProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I
    .registers 9

    const/4 v0, 0x0

    move-object v1, v0

    .line 502
    :goto_2
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2e

    .line 503
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v1, "--split"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    .line 508
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Error: Unknown option: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 505
    :cond_29
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 513
    :cond_2e
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 515
    const-string v4, "--code-path"

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 516
    const-string v4, "Warning: Specifying a split using \'--code-path\' is deprecated. Please use \'--split SPLIT_NAME\' instead"

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 518
    const-string v4, "Tip: \'--split SPLIT_NAME\' must be passed before the package name"

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 519
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    goto :goto_4e

    :cond_4d
    move-object v4, v0

    :goto_4e
    if-eqz v1, :cond_58

    if-eqz v4, :cond_58

    .line 523
    const-string p0, "Error: \'--split\' and \'--code-path\' cannot be both specified"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 527
    :cond_58
    const-string v5, "android"

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_75

    if-eqz v1, :cond_68

    .line 529
    const-string p0, "Error: \'--split\' must not be specified for boot image profile"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    :cond_68
    if-eqz v4, :cond_70

    .line 533
    const-string p0, "Error: \'--code-path\' must not be specified for boot image profile"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 536
    :cond_70
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/ArtShellCommand;->handleSnapshotBootProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    return p0

    :cond_75
    if-eqz v1, :cond_7e

    .line 539
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7e

    goto :goto_7f

    :cond_7e
    move-object v0, v1

    :goto_7f
    if-eqz v4, :cond_85

    .line 543
    invoke-direct {p0, p2, v2, v4}, Lcom/android/server/art/ArtShellCommand;->getSplitNameByFullPath(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 546
    :cond_85
    invoke-direct {p0, p1, p2, v2, v0}, Lcom/android/server/art/ArtShellCommand;->handleSnapshotAppProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private handleTestPrDexoptJob(Ljava/io/PrintWriter;)I
    .registers 3

    .line 798
    :try_start_0
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/PreRebootDexoptJob;->test()V

    .line 799
    const-string p0, "Success"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_14

    const/4 p0, 0x0

    return p0

    :catch_14
    move-exception p0

    .line 802
    const-string v0, "Failure"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 803
    invoke-virtual {p0, p1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const/4 p0, 0x2

    return p0
.end method

.method private synthetic lambda$handleBatchDexopt$0(Ljava/io/PrintWriter;ILjava/lang/String;Lcom/android/server/art/model/OperationProgress;)V
    .registers 6

    .line 650
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 651
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/ArtShellCommand;->getProgressMessageForBatchDexoptPass(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 652
    invoke-virtual {p4}, Lcom/android/server/art/model/OperationProgress;->getPercentage()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p0, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 650
    const-string p2, "%s: %d%%"

    invoke-static {v0, p2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 653
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method private synthetic lambda$handleBatchDexopt$1(Ljava/util/Map;Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 9

    .line 664
    sget-object v0, Lcom/android/server/art/model/ArtFlags;->BATCH_DEXOPT_PASSES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 665
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 666
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Result of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 667
    invoke-direct {p0, v2, p3}, Lcom/android/server/art/ArtShellCommand;->getProgressMessageForBatchDexoptPass(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 668
    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 666
    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 671
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/model/DexoptResult;

    const/4 v2, 0x1

    .line 670
    invoke-direct {p0, p2, v1, v2, v2}, Lcom/android/server/art/ArtShellCommand;->printDexoptResult(Ljava/io/PrintWriter;Lcom/android/server/art/model/DexoptResult;ZZ)V

    goto :goto_6

    :cond_4a
    return-void
.end method

.method private synthetic lambda$handlePrDexoptJobRunning$2(Lcom/android/server/art/PreRebootDexoptJob;Ljava/util/concurrent/CompletableFuture;)V
    .registers 8

    .line 848
    const-string v0, "Unexpected exception"

    const/4 v1, 0x1

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getInFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_c
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_3 .. :try_end_c} :catch_43
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_c} :catch_2b
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_c} :catch_29

    const/16 p0, 0x80

    .line 849
    :try_start_e
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 850
    invoke-virtual {v2}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    .line 851
    :goto_16
    invoke-virtual {v3, p0}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v4

    if-ltz v4, :cond_22

    .line 852
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_16

    :catchall_20
    move-exception p0

    goto :goto_2d

    .line 855
    :cond_22
    invoke-virtual {p1, p2, v1}, Lcom/android/server/art/PreRebootDexoptJob;->cancelGiven(Ljava/util/concurrent/CompletableFuture;Z)V
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_20

    .line 856
    :try_start_25
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_28
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_25 .. :try_end_28} :catch_43
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_2b
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_28} :catch_29

    return-void

    :catch_29
    move-exception p0

    goto :goto_36

    :catch_2b
    move-exception p0

    goto :goto_3d

    .line 848
    :goto_2d
    :try_start_2d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_31

    goto :goto_35

    :catchall_31
    move-exception v2

    :try_start_32
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_35
    throw p0
    :try_end_36
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_32 .. :try_end_36} :catch_43
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_36} :catch_2b
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_36} :catch_29

    .line 862
    :goto_36
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 863
    invoke-virtual {p1, p2, v1}, Lcom/android/server/art/PreRebootDexoptJob;->cancelGiven(Ljava/util/concurrent/CompletableFuture;Z)V

    goto :goto_43

    .line 859
    :goto_3d
    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 860
    invoke-virtual {p1, p2, v1}, Lcom/android/server/art/PreRebootDexoptJob;->cancelGiven(Ljava/util/concurrent/CompletableFuture;Z)V

    :catch_43
    :goto_43
    return-void
.end method

.method private printDexoptResult(Ljava/io/PrintWriter;Lcom/android/server/art/model/DexoptResult;ZZ)V
    .registers 9

    .line 1271
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    if-eqz p3, :cond_3b

    .line 1273
    invoke-virtual {v1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "[%s]\n"

    invoke-virtual {p1, v3, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 1275
    invoke-virtual {v1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    .line 1276
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_2b

    :cond_3b
    if-eqz p4, :cond_8

    .line 1279
    invoke-virtual {v1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1280
    invoke-virtual {v1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getStatus()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/art/ArtShellCommand;->dexoptResultStatusToSimpleString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 1279
    const-string v2, "[%s] %s\n"

    invoke-virtual {p1, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_8

    :cond_53
    if-eqz p3, :cond_72

    .line 1285
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Final Status: "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1286
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptResult;->getFinalStatus()I

    move-result p2

    invoke-static {p2}, Lcom/android/server/art/model/DexoptResult;->dexoptResultStatusToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1285
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_7f

    :cond_72
    if-nez p4, :cond_7f

    .line 1289
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptResult;->getFinalStatus()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/android/server/art/ArtShellCommand;->dexoptResultStatusToSimpleString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1292
    :cond_7f
    :goto_7f
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method public static printHelp(Ljava/io/PrintWriter;)V
    .registers 4

    .line 957
    const-string v0, "compile [-r COMPILATION_REASON] [-m COMPILER_FILTER] [-p PRIORITY] [-f]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 958
    const-string v0, "    [--primary-dex] [--secondary-dex] [--include-dependencies] [--full]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 959
    const-string v0, "    [--split SPLIT_NAME] [--reset] [--force-merge-profile] [-v[:LOG_TAGS]]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 960
    const-string v0, "    [-a | PACKAGE_NAME]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 961
    const-string v0, "  Dexopt a package or all packages."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 962
    const-string v0, "  Options:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 963
    const-string v1, "    -a Dexopt all packages"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 964
    const-string v1, "    -r Set the compiler filter and the priority based on the given"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 965
    const-string v1, "       compilation reason."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 966
    const-string v1, "       Available options: \'first-boot\', \'boot-after-ota\',"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 967
    const-string v1, "       \'boot-after-mainline-update\', \'install\', \'bg-dexopt\', \'cmdline\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 968
    const-string v1, "    -m Set the target compiler filter. The filter actually used may be"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 969
    const-string v1, "       different, e.g. \'speed-profile\' without profiles present may result in"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 970
    const-string v1, "       \'verify\' being used instead. If not specified, this defaults to the"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 971
    const-string v1, "       value given by -r, or the system property \'pm.dexopt.cmdline\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 972
    const-string v1, "       Available options (in descending order): \'speed\', \'speed-profile\',"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 973
    const-string v1, "       \'verify\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 974
    const-string v1, "    -p Set the priority of the operation, which determines the resource usage"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 975
    const-string v1, "       and the process priority. If not specified, this defaults to"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 976
    const-string v1, "       the value given by -r, or \'PRIORITY_INTERACTIVE\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 977
    const-string v1, "       Available options (in descending order): \'PRIORITY_BOOT\',"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 978
    const-string v1, "       \'PRIORITY_INTERACTIVE_FAST\', \'PRIORITY_INTERACTIVE\',"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 979
    const-string v1, "       \'PRIORITY_BACKGROUND\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 980
    const-string v1, "    -f Force dexopt, also when the compiler filter being applied is not"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 981
    const-string v1, "       better than that of the current dexopt artifacts for a package."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 982
    const-string v1, "    --reset Reset the dexopt state of the package as if the package is newly"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 983
    const-string v1, "       installed, but without any compilation. Clears current profiles and"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 984
    const-string v1, "       reference profiles. External profiles (e.g., cloud profiles and"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 985
    const-string v1, "       embedded profiles) are kept for future dexopt, but not used this time."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 986
    const-string v1, "       For primary dex files, all dexopt optimizations except compilation"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 987
    const-string v1, "       (such as verification) are still performed, meaning dexopt artifacts"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 988
    const-string v1, "       are regenerated if necessary. In the current version, this is"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 989
    const-string v1, "       equivalent to dexopt with the compiler filter set to \'verify\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 990
    const-string v1, "       For secondary dex files, no dexopt optimizations are performed,"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 991
    const-string v1, "       meaning dexopt artifacts are deleted without regeneration, because"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 992
    const-string v1, "       secondary dex files are supposed to be unknown at install time."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 993
    const-string v1, "       When this flag is set, all the other flags are ignored."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 994
    const-string v1, "       One of the use cases of this command is for app developers to get a"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 995
    const-string v1, "       baseline for measuring performance improvements from compilation."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 996
    const-string v1, "    -v Verbose mode. This mode prints detailed results. If followed by"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 997
    const-string v1, "       \':LOG_TAGS\', it also sets the switches for advanced logging."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 998
    const-string v1, "       LOG_TAGS is a comma-separated list, where available options are in:"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 999
    const-string v1, "       https://cs.android.com/search?q=s:^art::LogVerbosity$%20f:^art/libartbase/base/logging.h"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1000
    const-string v1, "    --force-merge-profile Force merge profiles even if the difference between"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1001
    const-string v1, "       before and after the merge is not significant."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1002
    const-string v1, "  Scope options:"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1003
    const-string v1, "    --primary-dex Dexopt primary dex files only (all APKs that are installed"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1004
    const-string v1, "      as part of the package, including the base APK and all other split"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1005
    const-string v1, "      APKs)."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1006
    const-string v1, "    --secondary-dex Dexopt secondary dex files only (APKs/JARs that the app"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1007
    const-string v1, "      puts in its own data directory at runtime and loads with custom"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1008
    const-string v1, "      classloaders)."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1009
    const-string v1, "    --include-dependencies Include dependency packages (dependencies that are"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1010
    const-string v1, "      declared by the app with <uses-library> tags and transitive"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1011
    const-string v1, "      dependencies). This option can only be used together with"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1012
    const-string v1, "      \'--primary-dex\' or \'--secondary-dex\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1013
    const-string v1, "    --full Dexopt all above. (Recommended)"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1014
    const-string v1, "    --split SPLIT_NAME Only dexopt the given split. If SPLIT_NAME is an empty"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1015
    const-string v1, "      string, only dexopt the base APK."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1016
    const-string v1, "      Tip: To pass an empty string, use a pair of quotes (\"\")."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1017
    const-string v1, "      When this option is set, \'--primary-dex\', \'--secondary-dex\',"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1018
    const-string v1, "      \'--include-dependencies\', \'--full\', and \'-a\' must not be set."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1019
    const-string v1, "    Note: If none of the scope options above are set, the scope defaults to"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1020
    const-string v1, "    \'--primary-dex --include-dependencies\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1021
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1022
    const-string v1, "delete-dexopt PACKAGE_NAME"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1023
    const-string v1, "  Delete the dexopt artifacts of both primary dex files and secondary dex"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1024
    const-string v1, "  files of a package, including cloud dexopt artifacts (SDM files)."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1025
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1026
    const-string v1, "bg-dexopt-job [--cancel | --disable | --enable]"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1027
    const-string v1, "  Control the background dexopt job."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1028
    const-string v1, "  Without flags, it starts a background dexopt job immediately and waits for"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1029
    const-string v1, "    it to finish. If a job is already started either automatically by the"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1030
    const-string v1, "    system or through this command, it will wait for the running job to"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1031
    const-string v1, "    finish and then start a new one."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1032
    const-string v1, "  Different from \'pm compile -r bg-dexopt -a\', the behavior of this command"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1033
    const-string v1, "  is the same as a real background dexopt job. Specifically,"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1034
    const-string v1, "    - It only dexopts a subset of apps determined by either the system\'s"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1035
    const-string v1, "      default logic based on app usage data or the custom logic specified by"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1036
    const-string v1, "      the \'ArtManagerLocal.setBatchDexoptStartCallback\' Java API."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1037
    const-string v1, "    - It runs dexopt in parallel, where the concurrency setting is specified"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1038
    const-string v1, "      by the system property \'pm.dexopt.bg-dexopt.concurrency\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1039
    const-string v1, "    - If the storage is low, it also downgrades unused apps."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1040
    const-string v1, "    - It also cleans up obsolete files."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1041
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1042
    const-string v1, "    --cancel Cancel any currently running background dexopt job immediately."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1043
    const-string v1, "      This cancels jobs started either automatically by the system or through"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1044
    const-string v1, "      this command. This command is not blocking."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1045
    const-string v1, "    --disable: Disable the background dexopt job from being started by the"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1046
    const-string v1, "      job scheduler. If a job is already started by the job scheduler and is"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1047
    const-string v1, "      running, it will be cancelled immediately. Does not affect jobs started"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1048
    const-string v1, "      through this command or by the system in other ways."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1049
    const-string v1, "      This state will be lost when the system_server process exits."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1050
    const-string v1, "    --enable: Enable the background dexopt job to be started by the job"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1051
    const-string v1, "      scheduler again, if previously disabled by --disable."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1052
    const-string v1, "  When a list of package names is passed, this command does NOT start a real"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1053
    const-string v1, "  background dexopt job. Instead, it dexopts the given packages sequentially."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1054
    const-string v1, "  This usage is deprecated. Please use \'pm compile -r bg-dexopt PACKAGE_NAME\'"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1055
    const-string v1, "  instead."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1056
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1057
    const-string v1, "snapshot-profile [android | [--split SPLIT_NAME] PACKAGE_NAME]"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1058
    const-string v1, "  Snapshot the boot image profile or the app profile and save it to"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1059
    const-string v1, "  \'/data/misc/profman\'."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1060
    const-string v2, "  If \'android\' is passed, the command snapshots the boot image profile, and"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1061
    const-string v2, "  the output filename is \'android.prof\'."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1062
    const-string v2, "  If a package name is passed, the command snapshots the app profile."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1063
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1064
    const-string v0, "    --split SPLIT_NAME If specified, the command snapshots the profile of the"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1065
    const-string v0, "      given split, and the output filename is"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1066
    const-string v0, "      \'PACKAGE_NAME-split_SPLIT_NAME.apk.prof\'."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1067
    const-string v0, "      If not specified, the command snapshots the profile of the base APK,"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1068
    const-string v0, "      and the output filename is \'PACKAGE_NAME.prof\'"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1069
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1070
    const-string v0, "dump-profiles [--dump-classes-and-methods] PACKAGE_NAME"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1071
    const-string v0, "  Dump the profiles of the given app in text format and save the outputs to"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1072
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1073
    const-string v0, "  The profile of the base APK is dumped to \'PACKAGE_NAME-primary.prof.txt\'"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1074
    const-string v0, "  The profile of a split APK is dumped to"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1075
    const-string v0, "  \'PACKAGE_NAME-SPLIT_NAME.split.prof.txt\'"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1076
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1077
    const-string v0, "art SUB_COMMAND [ARGS]..."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1078
    const-string v0, "  Run ART Service commands"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1079
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1080
    const-string v0, "  Supported sub-commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1081
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1082
    const-string v0, "  cancel JOB_ID"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1083
    const-string v0, "    Cancel a job started by a shell command. This doesn\'t apply to background"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1084
    const-string v0, "    jobs."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1085
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1086
    const-string v0, "  clear-app-profiles PACKAGE_NAME"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1087
    const-string v0, "    Clear the profiles that are collected locally for the given package,"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1088
    const-string v0, "    including the profiles for primary and secondary dex files. More"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1089
    const-string v0, "    specifically, this command clears reference profiles and current"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1090
    const-string v0, "    profiles. External profiles (e.g., cloud profiles) will be kept."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1091
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1092
    const-string v0, "  cleanup"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1093
    const-string v0, "    Cleanup obsolete files, such as dexopt artifacts that are outdated or"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1094
    const-string v0, "    correspond to dex container files that no longer exist."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1095
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1096
    const-string v0, "  dump [PACKAGE_NAME]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1097
    const-string v0, "    Dump the dexopt state in text format to stdout."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1098
    const-string v0, "    If PACKAGE_NAME is empty, the command is for all packages. Otherwise, it"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1099
    const-string v0, "    is for the given package."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1100
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1101
    const-string v0, "  dexopt-packages -r REASON"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1102
    const-string v0, "    Run batch dexopt for the given reason."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1103
    const-string v0, "    Valid values for REASON: \'first-boot\', \'boot-after-ota\',"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1104
    const-string v1, "    \'boot-after-mainline-update\', \'bg-dexopt\'"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1105
    const-string v1, "    This command is different from \'pm compile -r REASON -a\'. For example, it"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1106
    const-string v1, "    only dexopts a subset of apps, and it runs dexopt in parallel. See the"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1107
    const-string v1, "    API documentation for \'ArtManagerLocal.dexoptPackages\' for details."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1108
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1109
    const-string v1, "  on-ota-staged [--slot SLOT | --start]"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1110
    const-string v1, "    Notify ART Service that an OTA update is staged. ART Service decides what"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1111
    const-string v1, "    to do with this notification:"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1112
    const-string v1, "    - If Pre-reboot Dexopt is disabled or unsupported, the command returns"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1113
    const-string v1, "      non-zero."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1114
    const-string v1, "    - If Pre-reboot Dexopt is enabled in synchronous mode, the command blocks"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1115
    const-string v1, "      until Pre-reboot Dexopt finishes, and returns zero no matter it"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1116
    const-string v1, "      succeeds or not."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1117
    const-string v1, "    - If Pre-reboot Dexopt is enabled in asynchronous mode, the command"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1118
    const-string v1, "      schedules an asynchronous job and returns 0 immediately. The job will"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1119
    const-string v1, "      then run by the job scheduler when the device is idle and charging."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1120
    const-string v1, "    Options:"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1121
    const-string v2, "      --slot SLOT The slot that contains the OTA update, \'_a\' or \'_b\'."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1122
    const-string v2, "      --start Notify the asynchronous job that the snapshot devices are"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1123
    const-string v2, "        ready. The command blocks until the job finishes, and returns zero no"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1124
    const-string v2, "        matter it succeeds or not."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1125
    const-string v2, "    Note: This command is only supposed to be used by the system. To manually"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1126
    const-string v2, "    control the Pre-reboot Dexopt job, use \'pr-dexopt-job\' instead."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1127
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1128
    const-string v2, "  pr-dexopt-job [--version | --run | --schedule | --cancel | --test]"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1129
    const-string v2, "      [--slot SLOT]"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1130
    const-string v2, "    Control the Pre-reboot Dexopt job. One of the mode options must be"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1131
    const-string v2, "    specified."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1132
    const-string v2, "    Mode Options:"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1133
    const-string v2, "      --version Show the version of the Pre-reboot Dexopt job."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1134
    const-string v2, "      --run Start a Pre-reboot Dexopt job immediately and waits for it to"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1135
    const-string v2, "        finish. This command preempts any pending or running job, previously"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1136
    const-string v2, "        scheduled or started automatically by the system or through any"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1137
    const-string v2, "        \'pr-dexopt-job\' command."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1138
    const-string v2, "      --schedule Schedule a Pre-reboot Dexopt job and return immediately. The"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1139
    const-string v2, "        job will then be automatically started by the job scheduler when the"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1140
    const-string v2, "        device is idle and charging. This command immediately preempts any"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1141
    const-string v2, "        pending or running job, previously scheduled or started automatically"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1142
    const-string v2, "        by the system or through any \'pr-dexopt-job\' command."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1143
    const-string v2, "      --cancel Cancel any pending or running job, previously scheduled or"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1144
    const-string v2, "        started automatically by the system or through any \'pr-dexopt-job\'"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1145
    const-string v2, "        command."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1146
    const-string v2, "      --test The behavior is undefined. Do not use it."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1147
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1148
    const-string v2, "      --slot SLOT The slot that contains the OTA update, \'_a\' or \'_b\'. If not"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1149
    const-string v2, "        specified, the job is for a Mainline update"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1150
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 1151
    const-string v2, "  configure-batch-dexopt -r REASON [--package PACKAGE_NAME]..."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1152
    const-string v2, "    Configure batch dexopt parameters to be applied when the given reason is"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1153
    const-string v2, "    used."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1154
    const-string v2, "    Once called, this command overwrites any configuration done through"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1155
    const-string v2, "    \'ArtManagerLocal.setBatchDexoptStartCallback\' or through this command for"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1156
    const-string v2, "    all reasons. In other words, configurations for other reasons are reset"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1157
    const-string v2, "    to the default."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1158
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1159
    const-string v0, "    \'boot-after-mainline-update\', \'bg-dexopt\', \'ab-ota\'"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1160
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1161
    const-string v0, "      --package PACKAGE_NAME The package name to dexopt. This flag can be"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1162
    const-string v0, "        passed multiple times, to specify multiple packages. If not"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1163
    const-string v0, "        specified, the default package list will be used."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private resetPackages(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Z)I
    .registers 11

    .line 1231
    new-instance v0, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;

    invoke-direct {v0, p1, p4}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;-><init>(Ljava/io/PrintWriter;Z)V

    .line 1232
    :try_start_5
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_32

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1233
    iget-object v4, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v4}, Lcom/android/server/art/ArtShellCommand$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v4

    .line 1234
    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->get()Landroid/os/CancellationSignal;

    move-result-object v5

    .line 1233
    invoke-virtual {v4, p2, v2, v5}, Lcom/android/server/art/ArtManagerLocal;->resetDexoptStatus(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult;

    move-result-object v2

    .line 1235
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_2c

    move v3, v5

    :cond_2c
    invoke-direct {p0, p1, v2, p4, v3}, Lcom/android/server/art/ArtShellCommand;->printDexoptResult(Ljava/io/PrintWriter;Lcom/android/server/art/model/DexoptResult;ZZ)V
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_30

    goto :goto_9

    :catchall_30
    move-exception p0

    goto :goto_36

    .line 1237
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->close()V

    return v3

    .line 1231
    :goto_36
    :try_start_36
    invoke-virtual {v0}, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_3e

    :catchall_3a
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3e
    throw p0
.end method

.method private writeProfileFdContentsToFile(Ljava/io/PrintWriter;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V
    .registers 8

    .line 1298
    const-string p0, "/data/misc/profman"

    :try_start_2
    invoke-static {p0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v0

    .line 1299
    iget v1, v0, Landroid/system/StructStat;->st_uid:I

    const/16 v2, 0x3e8

    if-ne v1, v2, :cond_6a

    iget v2, v0, Landroid/system/StructStat;->st_gid:I

    const/16 v3, 0x7d0

    if-ne v2, v3, :cond_6a

    iget v2, v0, Landroid/system/StructStat;->st_mode:I
    :try_end_14
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_14} :catch_8a

    and-int/lit8 v2, v2, 0x7

    if-nez v2, :cond_6a

    .line 1308
    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    .line 1309
    :try_start_20
    new-instance p3, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {p3, p2}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_25} :catch_4a
    .catch Landroid/system/ErrnoException; {:try_start_20 .. :try_end_25} :catch_4a

    .line 1310
    :try_start_25
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_4c

    .line 1315
    :try_start_2e
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    const/16 v1, 0x1a4

    invoke-static {v0, v1}, Landroid/system/Os;->fchmod(Ljava/io/FileDescriptor;I)V

    .line 1316
    invoke-static {p3, p2}, Llibcore/io/Streams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    .line 1317
    const-string v0, "Profile saved to \'%s\'\n"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;
    :try_end_43
    .catchall {:try_start_2e .. :try_end_43} :catchall_4e

    .line 1318
    :try_start_43
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_4c

    :try_start_46
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_49} :catch_4a
    .catch Landroid/system/ErrnoException; {:try_start_46 .. :try_end_49} :catch_4a

    return-void

    :catch_4a
    move-exception p1

    goto :goto_61

    :catchall_4c
    move-exception p1

    goto :goto_58

    :catchall_4e
    move-exception p1

    .line 1309
    :try_start_4f
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_53

    goto :goto_57

    :catchall_53
    move-exception p2

    :try_start_54
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_57
    throw p1
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_4c

    :goto_58
    :try_start_58
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_5c

    goto :goto_60

    :catchall_5c
    move-exception p2

    :try_start_5d
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_60
    throw p1
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_61} :catch_4a
    .catch Landroid/system/ErrnoException; {:try_start_5d .. :try_end_61} :catch_4a

    .line 1319
    :goto_61
    invoke-static {p0}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/nio/file/Path;)V

    .line 1320
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    .line 1301
    :cond_6a
    :try_start_6a
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "%s has wrong permissions: uid=%d, gid=%d, mode=%o"

    .line 1303
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iget v1, v0, Landroid/system/StructStat;->st_gid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, v0, Landroid/system/StructStat;->st_mode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, p3, v1, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1302
    invoke-static {p2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_8a
    .catch Landroid/system/ErrnoException; {:try_start_6a .. :try_end_8a} :catch_8a

    :catch_8a
    move-exception p0

    .line 1306
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unable to stat /data/misc/profman"

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 5

    .line 120
    invoke-direct {p0}, Lcom/android/server/art/ArtShellCommand;->enforceRootOrShell()V

    .line 121
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 122
    :try_start_7
    iget-object v1, p0, Lcom/android/server/art/ArtShellCommand;->mInjector:Lcom/android/server/art/ArtShellCommand$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtShellCommand$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v1
    :try_end_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_11} :catch_2e
    .catch Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException; {:try_start_7 .. :try_end_11} :catch_2e

    .line 123
    :try_start_11
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_f0

    goto/16 :goto_bb

    :sswitch_1a
    const-string p0, "reconcile-secondary-dex-files"

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_bb

    .line 127
    const-string p0, "Warning: \'pm reconcile-secondary-dex-files\' is deprecated. It is now doing nothing"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_27
    .catchall {:try_start_11 .. :try_end_27} :catchall_32

    const/4 p0, 0x0

    if-eqz v1, :cond_31

    .line 151
    :goto_2a
    :try_start_2a
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2a .. :try_end_2d} :catch_2e
    .catch Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException; {:try_start_2a .. :try_end_2d} :catch_2e

    return p0

    :catch_2e
    move-exception p0

    goto/16 :goto_d6

    :cond_31
    return p0

    :catchall_32
    move-exception p0

    goto/16 :goto_cb

    .line 123
    :sswitch_35
    :try_start_35
    const-string v2, "force-dex-opt"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 131
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;->handleForceDexopt(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    if-eqz v1, :cond_44

    goto :goto_2a

    :cond_44
    return p0

    .line 123
    :sswitch_45
    const-string v2, "compile"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 125
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;->handleCompile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    if-eqz v1, :cond_54

    goto :goto_2a

    :cond_54
    return p0

    .line 123
    :sswitch_55
    const-string v2, "snapshot-profile"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 143
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;->handleSnapshotProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    if-eqz v1, :cond_64

    goto :goto_2a

    :cond_64
    return p0

    .line 123
    :sswitch_65
    const-string v2, "art"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 145
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;->handleArtCommand(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    if-eqz v1, :cond_74

    goto :goto_2a

    :cond_74
    return p0

    .line 123
    :sswitch_75
    const-string v2, "bg-dexopt-job"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 133
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;->handleBgDexoptJob(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    if-eqz v1, :cond_84

    goto :goto_2a

    :cond_84
    return p0

    .line 123
    :sswitch_85
    const-string v2, "dump-profiles"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 141
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;->handleDumpProfile(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    if-eqz v1, :cond_94

    goto :goto_2a

    :cond_94
    return p0

    .line 123
    :sswitch_95
    const-string v2, "cancel-bg-dexopt-job"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 135
    const-string p1, "Warning: \'pm cancel-bg-dexopt-job\' is deprecated. It is now an alias of \'pm bg-dexopt-job --cancel\'"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 137
    invoke-direct {p0, v0}, Lcom/android/server/art/ArtShellCommand;->handleCancelBgDexoptJob(Ljava/io/PrintWriter;)I

    move-result p0

    if-eqz v1, :cond_a9

    goto :goto_2a

    :cond_a9
    return p0

    .line 123
    :sswitch_aa
    const-string v2, "delete-dexopt"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 139
    invoke-direct {p0, v0, v1}, Lcom/android/server/art/ArtShellCommand;->handleDeleteDexopt(Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)I

    move-result p0

    if-eqz v1, :cond_ba

    goto/16 :goto_2a

    :cond_ba
    return p0

    .line 148
    :cond_bb
    :goto_bb
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unexpected command \'%s\' forwarded to ART Service"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 149
    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_cb
    .catchall {:try_start_35 .. :try_end_cb} :catchall_32

    :goto_cb
    if-eqz v1, :cond_d5

    .line 122
    :try_start_cd
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_d0
    .catchall {:try_start_cd .. :try_end_d0} :catchall_d1

    goto :goto_d5

    :catchall_d1
    move-exception p1

    :try_start_d2
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d5
    :goto_d5
    throw p0
    :try_end_d6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d2 .. :try_end_d6} :catch_2e
    .catch Lcom/android/server/art/ArtManagerLocal$SnapshotProfileException; {:try_start_d2 .. :try_end_d6} :catch_2e

    .line 152
    :goto_d6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :sswitch_data_f0
    .sparse-switch
        -0x7288a262 -> :sswitch_aa
        -0x55e399df -> :sswitch_95
        -0x36d5185d -> :sswitch_85
        -0x1a825bcc -> :sswitch_75
        0x17a63 -> :sswitch_65
        0x1bde3ea0 -> :sswitch_55
        0x38a75a33 -> :sswitch_45
        0x4308171b -> :sswitch_35
        0x6a555f29 -> :sswitch_1a
    .end sparse-switch
.end method

.method parsePriorityClass(Ljava/lang/String;)I
    .registers 4

    .line 1175
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 v0, -0x1

    sparse-switch p0, :sswitch_data_5e

    goto :goto_37

    :sswitch_c
    const-string p0, "PRIORITY_INTERACTIVE_FAST"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_37

    :cond_15
    const/4 v0, 0x3

    goto :goto_37

    :sswitch_17
    const-string p0, "PRIORITY_BACKGROUND"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20

    goto :goto_37

    :cond_20
    const/4 v0, 0x2

    goto :goto_37

    :sswitch_22
    const-string p0, "PRIORITY_BOOT"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b

    goto :goto_37

    :cond_2b
    const/4 v0, 0x1

    goto :goto_37

    :sswitch_2d
    const-string p0, "PRIORITY_INTERACTIVE"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_36

    goto :goto_37

    :cond_36
    const/4 v0, 0x0

    :goto_37
    packed-switch v0, :pswitch_data_70

    .line 1185
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown priority "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_51
    const/16 p0, 0x50

    return p0

    :pswitch_54
    const/16 p0, 0x28

    return p0

    :pswitch_57
    const/16 p0, 0x64

    return p0

    :pswitch_5a
    const/16 p0, 0x3c

    return p0

    nop

    :sswitch_data_5e
    .sparse-switch
        -0x190c2b59 -> :sswitch_2d
        -0x12601753 -> :sswitch_22
        0x7147ea9 -> :sswitch_17
        0x5ea584f4 -> :sswitch_c
    .end sparse-switch

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
    .end packed-switch
.end method
