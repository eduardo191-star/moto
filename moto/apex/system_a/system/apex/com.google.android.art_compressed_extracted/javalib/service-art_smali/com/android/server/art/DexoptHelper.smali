.class public Lcom/android/server/art/DexoptHelper;
.super Ljava/lang/Object;
.source "DexoptHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/DexoptHelper$Injector;
    }
.end annotation


# instance fields
.field private final mInjector:Lcom/android/server/art/DexoptHelper$Injector;


# direct methods
.method public static synthetic $r8$lambda$8Xd7YiKjOnXgwSqWHKuXF92XXD8(Ljava/lang/Throwable;)Ljava/lang/Void;
    .registers 2

    .line 159
    const-string v0, "Failed to update progress"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BER-YBEc6eqhQVEjluIl2MsQdyY(Lcom/android/server/pm/pkg/PackageState;Ljava/util/List;Ljava/lang/Integer;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .registers 3

    .line 211
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 210
    invoke-static {p0, p1, p2}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->create(Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bKvSfw1LZlyL0KqCeLpSkolcRJM(Lcom/android/server/pm/pkg/PackageState;)Landroid/os/CancellationSignal;
    .registers 1

    .line 119
    new-instance p0, Landroid/os/CancellationSignal;

    invoke-direct {p0}, Landroid/os/CancellationSignal;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$dqRWedUmZ3-pt6Ky7GH3y8QM8Lc(Lcom/android/server/art/DexoptHelper;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/model/DexoptParams;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/art/DexoptHelper;->lambda$dexopt$2(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/model/DexoptParams;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fTVFfK12YpESd09wQMY68Xl8rqo(Ljava/util/List;)V
    .registers 2

    .line 121
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/CancellationSignal;

    .line 122
    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    goto :goto_4

    :cond_14
    return-void
.end method

.method public static synthetic $r8$lambda$h_z8Olfc-t88oDZmILSNt7pUDEM(Ljava/util/function/Consumer;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)V
    .registers 4

    .line 157
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    .line 156
    invoke-static {p1, p2, p3}, Lcom/android/server/art/model/OperationProgress;->create(IILcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Lcom/android/server/art/model/OperationProgress;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hmM5GTxpUW6EU9rnkjwVxrVrilw(Ljava/util/Set;Ljava/util/Queue;Lcom/android/server/pm/pkg/SharedLibrary;)V
    .registers 4

    .line 265
    invoke-interface {p2}, Lcom/android/server/pm/pkg/SharedLibrary;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-interface {p2}, Lcom/android/server/pm/pkg/SharedLibrary;->isNative()Z

    move-result v0

    if-nez v0, :cond_20

    .line 266
    invoke-interface {p2}, Lcom/android/server/pm/pkg/SharedLibrary;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 267
    invoke-interface {p2}, Lcom/android/server/pm/pkg/SharedLibrary;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 268
    invoke-interface {p1, p2}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    :cond_20
    return-void
.end method

.method public static synthetic $r8$lambda$pA4c56WMc9jKqkx3RSGlOcy6oLo(Ljava/util/function/Consumer;Ljava/util/List;)V
    .registers 4

    .line 151
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 150
    invoke-static {v1, p1, v0}, Lcom/android/server/art/model/OperationProgress;->create(IILcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Lcom/android/server/art/model/OperationProgress;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$x0cf6WjnmWOF55eKFiZfkbgryCY(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/art/model/DexoptResult;)V
    .registers 2

    .line 182
    invoke-virtual {p0}, Lcom/android/server/art/model/Config$Callback;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;

    invoke-interface {p0, p1}, Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;->onDexoptDone(Lcom/android/server/art/model/DexoptResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$z8K_On7458BjKphPIUkqcDDJhGg(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/art/model/DexoptResult;)V
    .registers 2

    .line 187
    invoke-virtual {p0}, Lcom/android/server/art/model/Config$Callback;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;

    invoke-interface {p0, p1}, Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;->onDexoptDone(Lcom/android/server/art/model/DexoptResult;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;)V
    .registers 5

    .line 74
    new-instance v0, Lcom/android/server/art/DexoptHelper$Injector;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/art/DexoptHelper$Injector;-><init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/DexoptHelper;-><init>(Lcom/android/server/art/DexoptHelper$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/DexoptHelper$Injector;)V
    .registers 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lcom/android/server/art/DexoptHelper;->mInjector:Lcom/android/server/art/DexoptHelper$Injector;

    return-void
.end method

.method private canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;)Z
    .registers 2

    .line 251
    iget-object p0, p0, Lcom/android/server/art/DexoptHelper;->mInjector:Lcom/android/server/art/DexoptHelper$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/DexoptHelper$Injector;->getAppHibernationManager()Landroid/apphibernation/AppHibernationManager;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/art/Utils;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z

    move-result p0

    return p0
.end method

.method private dexoptPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .registers 17

    const/16 v0, 0x28

    .line 220
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 208
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 209
    new-instance v2, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda11;

    invoke-direct {v2, p2, v1}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/pm/pkg/PackageState;Ljava/util/List;)V

    .line 213
    invoke-direct {p0, p2}, Lcom/android/server/art/DexoptHelper;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1e

    .line 214
    invoke-interface {v2, v4}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    return-object p0

    .line 217
    :cond_1e
    :try_start_1e
    new-instance v3, Lcom/android/server/art/Utils$Tracing;

    const-string v5, "dexopt"

    invoke-direct {v3, v5}, Lcom/android/server/art/Utils$Tracing;-><init>(Ljava/lang/String;)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_25} :catch_3d

    .line 218
    :try_start_25
    invoke-virtual {p4}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v5

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_56

    .line 219
    invoke-virtual/range {p5 .. p5}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v5

    if-eqz v5, :cond_43

    .line 220
    invoke-interface {v2, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    :try_end_39
    .catchall {:try_start_25 .. :try_end_39} :catchall_40

    .line 239
    :goto_39
    :try_start_39
    invoke-virtual {v3}, Lcom/android/server/art/Utils$Tracing;->close()V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_3c} :catch_3d

    return-object p0

    :catch_3d
    move-exception v0

    move-object p0, v0

    goto :goto_94

    :catchall_40
    move-exception v0

    move-object p0, v0

    goto :goto_8a

    .line 223
    :cond_43
    :try_start_43
    iget-object v5, p0, Lcom/android/server/art/DexoptHelper;->mInjector:Lcom/android/server/art/DexoptHelper$Injector;

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    move-object/from16 v10, p5

    .line 224
    invoke-virtual/range {v5 .. v10}, Lcom/android/server/art/DexoptHelper$Injector;->getPrimaryDexopter(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/PrimaryDexopter;

    move-result-object p1

    .line 226
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter;->dexopt()Ljava/util/List;

    move-result-object p1

    .line 223
    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 229
    :cond_56
    invoke-virtual {p4}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result p1

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_80

    .line 230
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p1

    if-lez p1, :cond_80

    .line 231
    invoke-virtual/range {p5 .. p5}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result p1

    if-eqz p1, :cond_71

    .line 232
    invoke-interface {v2, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    goto :goto_39

    .line 235
    :cond_71
    iget-object p0, p0, Lcom/android/server/art/DexoptHelper;->mInjector:Lcom/android/server/art/DexoptHelper$Injector;

    move-object/from16 v10, p5

    .line 236
    invoke-virtual {p0, p2, p3, p4, v10}, Lcom/android/server/art/DexoptHelper$Injector;->getSecondaryDexopter(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/SecondaryDexopter;

    move-result-object p0

    .line 237
    invoke-virtual {p0}, Lcom/android/server/art/Dexopter;->dexopt()Ljava/util/List;

    move-result-object p0

    .line 235
    invoke-interface {v1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_80
    .catchall {:try_start_43 .. :try_end_80} :catchall_40

    .line 239
    :cond_80
    :try_start_80
    invoke-virtual {v3}, Lcom/android/server/art/Utils$Tracing;->close()V
    :try_end_83
    .catch Landroid/os/RemoteException; {:try_start_80 .. :try_end_83} :catch_3d

    .line 244
    invoke-interface {v2, v4}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    return-object p0

    .line 217
    :goto_8a
    :try_start_8a
    invoke-virtual {v3}, Lcom/android/server/art/Utils$Tracing;->close()V
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_8e

    goto :goto_93

    :catchall_8e
    move-exception v0

    move-object p1, v0

    :try_start_90
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_93
    throw p0
    :try_end_94
    .catch Landroid/os/RemoteException; {:try_start_90 .. :try_end_94} :catch_3d

    .line 240
    :goto_94
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    const/16 p0, 0x1e

    .line 241
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v2, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    return-object p0
.end method

.method private getPackageStates(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Z)Ljava/util/List;
    .registers 9

    .line 258
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 259
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 260
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 262
    new-instance v3, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda10;

    invoke-direct {v3, v1, v2}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda10;-><init>(Ljava/util/Set;Ljava/util/Queue;)V

    .line 272
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_18
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 273
    invoke-static {p1, v1}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v4

    .line 274
    invoke-static {v4}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    .line 275
    invoke-virtual {v0, v1, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_18

    .line 276
    invoke-direct {p0, v4}, Lcom/android/server/art/DexoptHelper;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 277
    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageState;->getSharedLibraryDependencies()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/pkg/SharedLibrary;

    .line 278
    invoke-interface {v3, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_3e

    .line 284
    :cond_4e
    invoke-interface {v2}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/pm/pkg/SharedLibrary;

    if-eqz p2, :cond_7f

    .line 285
    invoke-interface {p2}, Lcom/android/server/pm/pkg/SharedLibrary;->getPackageName()Ljava/lang/String;

    move-result-object p3

    .line 286
    invoke-static {p1, p3}, Lcom/android/server/art/Utils;->getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v1

    .line 287
    invoke-direct {p0, v1}, Lcom/android/server/art/DexoptHelper;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;)Z

    move-result v4

    if-eqz v4, :cond_4e

    .line 288
    invoke-virtual {v0, p3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    invoke-interface {p2}, Lcom/android/server/pm/pkg/SharedLibrary;->getDependencies()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_6f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/pm/pkg/SharedLibrary;

    .line 296
    invoke-interface {v3, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_6f

    .line 302
    :cond_7f
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private synthetic lambda$dexopt$2(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/model/DexoptParams;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .registers 11

    .line 130
    invoke-static {p1}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v3

    .line 131
    invoke-direct {p0, p1}, Lcom/android/server/art/DexoptHelper;->canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 132
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_19

    .line 134
    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptParams;->getSplitName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/android/server/art/PrimaryDexUtils;->getDexInfoBySplitName(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    :cond_19
    move-object v0, p0

    move-object v2, p1

    move-object v4, p2

    move-object v1, p3

    move-object v5, p4

    .line 137
    :try_start_1e
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/DexoptHelper;->dexoptPackage(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object p0
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_22} :catch_23

    return-object p0

    :catch_23
    move-exception v0

    move-object p0, v0

    .line 140
    const-string p1, "Unexpected package-level exception during dexopt"

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 141
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/16 p2, 0x1e

    .line 143
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 141
    invoke-static {p0, p1, p2}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->create(Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public dexopt(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;)Lcom/android/server/art/model/DexoptResult;
    .registers 14

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 90
    invoke-virtual/range {v0 .. v7}, Lcom/android/server/art/DexoptHelper;->dexopt(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object p0

    return-object p0
.end method

.method public dexopt(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Lcom/android/server/art/model/DexoptResult;
    .registers 26

    move-object/from16 v1, p0

    move-object/from16 v6, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    .line 105
    invoke-virtual {v6}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    const/4 v9, 0x0

    if-eqz v0, :cond_17

    const/16 v0, 0x28

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v10, v0

    goto :goto_18

    :cond_17
    move-object v10, v9

    .line 108
    :goto_18
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x4

    const/4 v11, 0x0

    if-eqz v0, :cond_27

    const/4 v0, 0x1

    :goto_22
    move-object/from16 v4, p1

    move-object/from16 v2, p2

    goto :goto_29

    :cond_27
    move v0, v11

    goto :goto_22

    .line 107
    :goto_29
    invoke-direct {v1, v4, v2, v0}, Lcom/android/server/art/DexoptHelper;->getPackageStates(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/util/List;Z)Ljava/util/List;

    move-result-object v12

    .line 110
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v13

    .line 113
    :try_start_31
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 119
    invoke-interface {v12}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 120
    new-instance v2, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    invoke-virtual {v6, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    move v2, v11

    .line 126
    :goto_50
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_82

    .line 127
    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/PackageState;

    .line 128
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/CancellationSignal;

    move-object/from16 v16, v0

    .line 129
    new-instance v0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;

    move/from16 v17, v2

    move-object v2, v3

    move-object/from16 v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/art/DexoptHelper;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/model/DexoptParams;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Landroid/os/CancellationSignal;)V

    move-object/from16 v2, p5

    invoke-static {v0, v2}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v17, 0x1

    move-object/from16 v4, p1

    move v2, v0

    move-object/from16 v0, v16

    goto :goto_50

    :catchall_7f
    move-exception v0

    goto/16 :goto_138

    :cond_82
    if-eqz v8, :cond_b1

    .line 149
    new-instance v0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda3;

    invoke-direct {v0, v8, v15}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;Ljava/util/List;)V

    invoke-static {v0, v7}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    .line 153
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v11}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 154
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_95
    if-ge v11, v2, :cond_b1

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v11, v11, 0x1

    check-cast v3, Ljava/util/concurrent/CompletableFuture;

    .line 155
    new-instance v4, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;

    invoke-direct {v4, v8, v0, v15}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Consumer;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;)V

    invoke-virtual {v3, v4, v7}, Ljava/util/concurrent/CompletableFuture;->thenAcceptAsync(Ljava/util/function/Consumer;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v3

    new-instance v4, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda5;-><init>()V

    .line 158
    invoke-virtual {v3, v4}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    goto :goto_95

    .line 165
    :cond_b1
    invoke-interface {v15}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 168
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/art/model/DexoptParams;->getCompilerFilter()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p3 .. p3}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object v3

    .line 167
    invoke-static {v2, v3, v0, v10}, Lcom/android/server/art/model/DexoptResult;->create(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object v2

    .line 171
    iget-object v1, v1, Lcom/android/server/art/DexoptHelper;->mInjector:Lcom/android/server/art/DexoptHelper$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/DexoptHelper$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/art/model/Config;->getDexoptDoneCallbacks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_dc
    :goto_dc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_131

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/model/Config$Callback;

    .line 172
    invoke-virtual {v3}, Lcom/android/server/art/model/Config$Callback;->extra()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_124

    .line 175
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda7;

    invoke-direct {v5}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda7;-><init>()V

    .line 176
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 177
    invoke-interface {v4}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v4

    .line 178
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_dc

    .line 179
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/art/model/DexoptParams;->getCompilerFilter()Ljava/lang/String;

    move-result-object v5

    .line 180
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object v7

    .line 179
    invoke-static {v5, v7, v4, v10}, Lcom/android/server/art/model/DexoptResult;->create(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)Lcom/android/server/art/model/DexoptResult;

    move-result-object v4

    .line 181
    new-instance v5, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda8;

    invoke-direct {v5, v3, v4}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/art/model/DexoptResult;)V

    .line 183
    invoke-virtual {v3}, Lcom/android/server/art/model/Config$Callback;->executor()Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 181
    invoke-static {v5, v3}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    goto :goto_dc

    .line 186
    :cond_124
    new-instance v4, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda9;

    invoke-direct {v4, v3, v2}, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/art/model/DexoptResult;)V

    .line 188
    invoke-virtual {v3}, Lcom/android/server/art/model/Config$Callback;->executor()Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 186
    invoke-static {v4, v3}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;
    :try_end_130
    .catchall {:try_start_31 .. :try_end_130} :catchall_7f

    goto :goto_dc

    .line 194
    :cond_131
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 196
    invoke-virtual {v6, v9}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    return-object v2

    .line 194
    :goto_138
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 196
    invoke-virtual {v6, v9}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 197
    throw v0
.end method
