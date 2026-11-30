.class public abstract Lcom/android/server/art/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/Utils$Abi;,
        Lcom/android/server/art/Utils$InitProfileResult;,
        Lcom/android/server/art/Utils$ProfileInitializer;,
        Lcom/android/server/art/Utils$TracingWithTimingLogging;,
        Lcom/android/server/art/Utils$Tracing;
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$2O4MKaUdAdCG0xC9ENrITw_t7tk(Lcom/android/server/pm/pkg/PackageState;)Ljava/lang/String;
    .registers 1

    .line 165
    invoke-static {p0}, Lcom/android/server/art/Utils;->getPrimaryAbi(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/art/Utils$Abi;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3yCWi04w_XCdDoeHaeF9FqGBe1w(Lcom/android/server/art/Utils$Abi;Ljava/lang/String;)Lcom/android/server/art/Utils$Abi;
    .registers 3

    .line 184
    invoke-static {p1}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 185
    invoke-virtual {p0}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 184
    invoke-static {p1, v0, p0}, Lcom/android/server/art/Utils$Abi;->create(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5-BZPTqnmB3BnJSCZ6GOV7qWHyg(Lcom/android/server/pm/pkg/PackageState;Landroid/app/ActivityManager$RunningAppProcessInfo;)Z
    .registers 2

    .line 586
    iget p1, p1, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p0

    if-ne p1, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$DfN3exiVD5TvUaThc32SoXHvUMI(Landroid/app/ActivityManager$RunningAppProcessInfo;)Z
    .registers 2

    .line 593
    iget p0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v0, 0x12c

    if-gt p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$FJXW4elvnghed43cl7XrFKqeq0E(Lcom/android/server/pm/pkg/PackageUserState;)Ljava/lang/Long;
    .registers 3

    .line 402
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageUserState;->getFirstInstallTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$G4bSFd8XNIjo0tEYKw769k3U6TE(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z
    .registers 2

    .line 589
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$IQnuC1HuOBx6juU4qi9RrrDnOrQ(Ljava/lang/String;)Lcom/android/server/art/Utils$Abi;
    .registers 3

    .line 124
    invoke-static {p0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-static {}, Lcom/android/server/art/Constants;->getPreferredAbi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 124
    invoke-static {p0, v0, v1}, Lcom/android/server/art/Utils$Abi;->create(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$K0-gDzkE9ArKMNqT1s-hTpaSQEw(Lcom/android/server/pm/pkg/PackageState;Landroid/os/UserHandle;)Lcom/android/server/pm/pkg/PackageUserState;
    .registers 2

    .line 401
    invoke-interface {p0, p1}, Lcom/android/server/pm/pkg/PackageState;->getStateForUser(Landroid/os/UserHandle;)Lcom/android/server/pm/pkg/PackageUserState;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lpa6ASgY-TEQa2K5TvPhvWH80VY(Lcom/android/server/pm/pkg/PackageState;Landroid/app/ActivityManager$RunningAppProcessInfo;)Z
    .registers 3

    .line 588
    iget-object p1, p1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/pm/pkg/PackageState;)V

    .line 589
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$n4_ySDxivJKd0mQNGorcuHRxvaY(Lcom/android/server/art/IArtd;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)Lcom/android/server/art/CopyAndRewriteProfileResult;
    .registers 3

    .line 499
    invoke-interface {p0, p1, p2}, Lcom/android/server/art/IArtd;->copyAndRewriteEmbeddedProfile(Lcom/android/server/art/OutputProfile;Ljava/lang/String;)Lcom/android/server/art/CopyAndRewriteProfileResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$y7b3M-FyjbWPmxnG6k6N6RS36NA(Ljava/util/Set;Lcom/android/server/art/Utils$Abi;)Z
    .registers 3

    .line 169
    invoke-virtual {p1}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p1}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$yBa8B49y9ZIG9FnfFdNBlmQEy5M(Lcom/android/server/art/IArtd;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)Lcom/android/server/art/CopyAndRewriteProfileResult;
    .registers 4

    .line 495
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/art/IArtd;->copyAndRewriteProfile(Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)Lcom/android/server/art/CopyAndRewriteProfileResult;

    move-result-object p0

    return-object p0
.end method

.method public static assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 330
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    .line 331
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static canDexoptPackage(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z
    .registers 4

    .line 374
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/pm/PackageStateModulesUtils;->isDexoptable(Lcom/android/server/pm/pkg/PackageState;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-eqz p1, :cond_11

    .line 381
    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->shouldSkipDexoptDueToHibernation(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z

    move-result p0

    if-eqz p0, :cond_11

    return v1

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method public static check(Z)V
    .registers 2

    if-eqz p0, :cond_3

    return-void

    .line 304
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Check failed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static deleteIfExistsSafe(Ljava/io/File;)V
    .registers 1

    if-eqz p0, :cond_9

    .line 410
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/nio/file/Path;)V

    :cond_9
    return-void
.end method

.method public static deleteIfExistsSafe(Ljava/nio/file/Path;)V
    .registers 4

    .line 416
    :try_start_0
    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    .line 418
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to delete file \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static executeAndWait(Ljava/util/concurrent/Executor;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 2

    .line 341
    invoke-static {p1, p0}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/Utils;->getFuture(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static executeAndWait(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .registers 2

    .line 337
    invoke-static {p1, p0}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/Utils;->getFuture(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    return-void
.end method

.method public static getAllAbisForNames(Ljava/util/Set;Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;
    .registers 4

    .line 180
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 181
    invoke-static {p1}, Lcom/android/server/art/Utils;->getPrimaryAbi(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/art/Utils$Abi;

    move-result-object p1

    .line 182
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/art/Utils$Abi;)V

    .line 183
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda2;-><init>()V

    .line 186
    invoke-static {p1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 187
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getAllPrimaryDexAbis(Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;
    .registers 7

    .line 117
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPrimaryCpuAbi()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2d

    .line 121
    invoke-static {}, Lcom/android/server/art/Utils;->getNativeAbis()Ljava/util/List;

    move-result-object p0

    .line 122
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda3;-><init>()V

    .line 123
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda2;-><init>()V

    .line 126
    invoke-static {v0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 127
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 129
    :cond_2d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 130
    invoke-static {p0}, Lcom/android/server/art/Utils;->getPrimaryAbi(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/art/Utils$Abi;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getSecondaryCpuAbi()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    .line 132
    invoke-static {p0, v2}, Lcom/android/server/art/Utils;->mapAbiNameToNativeAbi(Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;

    move-result-object v3

    if-eqz v3, :cond_47

    .line 134
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    :cond_47
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_8e

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/Utils$Abi;

    invoke-virtual {v3}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/Utils$Abi;

    invoke-virtual {v5}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6a

    goto :goto_8e

    .line 138
    :cond_6a
    new-instance v3, Ljava/lang/IllegalStateException;

    .line 140
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/Utils$Abi;

    invoke-virtual {v2}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/Utils$Abi;

    invoke-virtual {v1}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v2, p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    .line 138
    const-string v0, "Duplicate ISA: primary ABI \'%s\' (\'%s\'), secondary ABI \'%s\' (\'%s\')"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_8e
    :goto_8e
    return-object v1
.end method

.method public static getFuture(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    .registers 2

    .line 346
    :try_start_0
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_4} :catch_c
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 350
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_c
    move-exception p0

    .line 348
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/Utils;->toRuntimeException(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public static getNativeAbis()Ljava/util/List;
    .registers 2

    .line 259
    invoke-static {}, Lcom/android/server/art/Constants;->getNative64BitAbi()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/android/server/art/Constants;->getNative32BitAbi()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda14;

    invoke-direct {v1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda14;-><init>()V

    .line 260
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 261
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static getNativeIsas()Ljava/util/List;
    .registers 2

    .line 265
    invoke-static {}, Lcom/android/server/art/Utils;->getNativeAbis()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda10;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static getOrInitReferenceProfile(Lcom/android/server/art/IArtd;Ljava/lang/String;Lcom/android/server/art/ProfilePath;Ljava/util/List;ZLcom/android/server/art/OutputProfile;)Lcom/android/server/art/Utils$InitProfileResult;
    .registers 9

    .line 458
    :try_start_0
    invoke-interface {p0, p2, p1}, Lcom/android/server/art/IArtd;->isProfileUsable(Lcom/android/server/art/ProfilePath;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 460
    invoke-interface {p0, p2}, Lcom/android/server/art/IArtd;->getProfileVisibility(Lcom/android/server/art/ProfilePath;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    .line 462
    :goto_f
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 461
    invoke-static {p2, v1, v0}, Lcom/android/server/art/Utils$InitProfileResult;->create(Lcom/android/server/art/ProfilePath;ZLjava/util/List;)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object p0
    :try_end_15
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_15} :catch_16

    return-object p0

    :catch_16
    move-exception v0

    .line 465
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to use the existing reference profile "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    invoke-static {p2}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 465
    invoke-static {p2, v0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 470
    :cond_2f
    invoke-static {p0, p1, p3, p4, p5}, Lcom/android/server/art/Utils;->initReferenceProfile(Lcom/android/server/art/IArtd;Ljava/lang/String;Ljava/util/List;ZLcom/android/server/art/OutputProfile;)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object p0

    return-object p0
.end method

.method public static getPackageLastActiveTime(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/DexUseManagerLocal;Landroid/os/UserManager;)J
    .registers 5

    .line 396
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/art/DexUseManagerLocal;->getPackageLastUsedAtMillis(Ljava/lang/String;)J

    move-result-wide v0

    const/4 p1, 0x1

    .line 399
    invoke-virtual {p2, p1}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object p1

    .line 400
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/art/Utils$$ExternalSyntheticLambda16;

    invoke-direct {p2, p0}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/pm/pkg/PackageState;)V

    .line 401
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda17;

    invoke-direct {p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda17;-><init>()V

    .line 402
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda19;

    invoke-direct {p1}, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda19;-><init>()V

    .line 403
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p0

    const-wide/16 p1, 0x0

    .line 404
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    .line 405
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public static getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;
    .registers 4

    .line 320
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 322
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to get package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getPackageStateOrThrow(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;
    .registers 4

    .line 311
    invoke-interface {p0, p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p0

    if-eqz p0, :cond_7

    return-object p0

    .line 313
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Package not found: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getPrimaryAbi(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/art/Utils$Abi;
    .registers 3

    .line 193
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPrimaryCpuAbi()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/art/Utils;->mapAbiNameToNativeAbi(Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;

    move-result-object p0

    if-eqz p0, :cond_c

    return-object p0

    .line 201
    :cond_c
    invoke-static {}, Lcom/android/server/art/Constants;->getPreferredAbi()Ljava/lang/String;

    move-result-object p0

    .line 202
    invoke-static {p0}, Lcom/android/server/art/Utils;->isNativeAbi(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/Utils;->check(Z)V

    .line 204
    invoke-static {p0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 203
    invoke-static {p0, v1, v0}, Lcom/android/server/art/Utils$Abi;->create(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;

    move-result-object p0

    return-object p0
.end method

.method public static getRunningProcessInfoForPackage(Landroid/app/ActivityManager;Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;
    .registers 3

    .line 584
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    .line 585
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/pm/pkg/PackageState;)V

    .line 586
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda12;

    invoke-direct {v0, p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/pm/pkg/PackageState;)V

    .line 587
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda13;

    invoke-direct {p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda13;-><init>()V

    .line 593
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 594
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getTranslatedIsa(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 227
    invoke-static {}, Lcom/android/server/art/Constants;->getNative64BitAbi()Ljava/lang/String;

    move-result-object v0

    .line 228
    invoke-static {}, Lcom/android/server/art/Constants;->getNative32BitAbi()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_14

    .line 229
    invoke-static {v0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    :cond_14
    if-eqz v1, :cond_21

    .line 230
    invoke-static {v1}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    :cond_20
    return-object p0

    .line 233
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ro.dalvik.vm.isa."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 234
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3d

    const/4 p0, 0x0

    :cond_3d
    return-object p0
.end method

.method public static getUsedPrimaryDexAbis(Lcom/android/server/art/DexUseManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Ljava/util/List;
    .registers 7

    .line 152
    invoke-static {p2}, Lcom/android/server/art/Utils;->getAllPrimaryDexAbis(Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;

    move-result-object v0

    .line 153
    invoke-static {}, Lcom/android/server/art/Constants;->getWebviewPackageNames()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-object v0

    .line 160
    :cond_13
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, p3}, Lcom/android/server/art/DexUseManagerLocal;->getPrimaryDexLoaders(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    .line 161
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p2, Lcom/android/server/art/DexUseManagerLocal$DexLoader$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/android/server/art/DexUseManagerLocal$DexLoader$$ExternalSyntheticLambda0;-><init>()V

    .line 162
    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 163
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lcom/android/server/art/Utils$$ExternalSyntheticLambda6;

    invoke-direct {p2, p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V

    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda7;

    invoke-direct {p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda7;-><init>()V

    .line 164
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/Utils$$ExternalSyntheticLambda8;

    invoke-direct {p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda8;-><init>()V

    .line 165
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 166
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 168
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/art/Utils$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda9;-><init>(Ljava/util/Set;)V

    .line 169
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 170
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static implies(ZZ)Z
    .registers 2

    .line 0
    if-eqz p0, :cond_3

    return p1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public static initReferenceProfile(Lcom/android/server/art/IArtd;Ljava/lang/String;Ljava/util/List;ZLcom/android/server/art/OutputProfile;)Lcom/android/server/art/Utils$InitProfileResult;
    .registers 9

    .line 487
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 488
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/ProfilePath;

    .line 494
    invoke-static {v1}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v1, p4, p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/art/IArtd;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)V

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_26
    if-eqz p3, :cond_3c

    .line 497
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_3c

    .line 498
    new-instance p2, Lcom/android/server/art/Utils$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0, p4, p1}, Lcom/android/server/art/Utils$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/art/IArtd;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)V

    const-string p0, "embedded profile"

    invoke-static {p0, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 502
    :cond_3c
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 503
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x0

    :cond_46
    :goto_46
    const/4 p3, 0x1

    if-ge p2, p1, :cond_8c

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 p2, p2, 0x1

    check-cast v1, Landroid/util/Pair;

    .line 505
    :try_start_51
    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/art/Utils$ProfileInitializer;

    invoke-interface {v2}, Lcom/android/server/art/Utils$ProfileInitializer;->get()Lcom/android/server/art/CopyAndRewriteProfileResult;

    move-result-object v2

    .line 506
    iget v3, v2, Lcom/android/server/art/CopyAndRewriteProfileResult;->status:I

    if-nez v3, :cond_6a

    .line 507
    iget-object v2, p4, Lcom/android/server/art/OutputProfile;->profilePath:Lcom/android/server/art/ProfilePath$TmpProfilePath;

    invoke-static {v2}, Lcom/android/server/art/ProfilePath;->tmpProfilePath(Lcom/android/server/art/ProfilePath$TmpProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object v2

    invoke-static {v2, p3, p0}, Lcom/android/server/art/Utils$InitProfileResult;->create(Lcom/android/server/art/ProfilePath;ZLjava/util/List;)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object p0

    return-object p0

    :catch_68
    move-exception p3

    goto :goto_73

    :cond_6a
    const/4 p3, 0x2

    if-ne v3, p3, :cond_46

    .line 511
    iget-object p3, v2, Lcom/android/server/art/CopyAndRewriteProfileResult;->errorMsg:Ljava/lang/String;

    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_72
    .catch Landroid/os/ServiceSpecificException; {:try_start_51 .. :try_end_72} :catch_68

    goto :goto_46

    .line 514
    :goto_73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to initialize profile from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p3}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_46

    :cond_8c
    const/4 p1, 0x0

    .line 518
    invoke-static {p1, p3, p0}, Lcom/android/server/art/Utils$InitProfileResult;->create(Lcom/android/server/art/ProfilePath;ZLjava/util/List;)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object p0

    return-object p0
.end method

.method public static isEmpty(Ljava/util/Collection;)Z
    .registers 1

    if-eqz p0, :cond_b

    .line 97
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public static isInDalvikCache(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/IArtd;)Z
    .registers 3

    .line 279
    :try_start_0
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplits()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/server/art/IArtd;->isInDalvikCache(Ljava/lang/String;)Z

    move-result p0
    :try_end_17
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_17} :catch_18

    return p0

    :catch_18
    move-exception p0

    .line 284
    const-string p1, "Failed to determine the location of the artifacts"

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static isLauncherPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 427
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/role/RoleManager;

    .line 428
    const-string v0, "android.app.role.HOME"

    invoke-virtual {p0, v0}, Landroid/app/role/RoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isNativeAbi(Ljava/lang/String;)Z
    .registers 2

    .line 254
    invoke-static {}, Lcom/android/server/art/Constants;->getNative64BitAbi()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 255
    invoke-static {}, Lcom/android/server/art/Constants;->getNative32BitAbi()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    const/4 p0, 0x1

    return p0
.end method

.method public static isSystemOrRootOrShell()Z
    .registers 2

    .line 539
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_11

    if-eqz v0, :cond_11

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method

.method public static isSystemUiPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    const v0, 0x104003a

    .line 423
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isValidArtServiceCompilerFilter(Ljava/lang/String;)Z
    .registers 2

    .line 291
    const-string v0, "skip"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 294
    :cond_a
    invoke-static {p0}, Ldalvik/system/DexFile;->isValidCompilerFilter(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static logArtdException(Landroid/os/RemoteException;)V
    .registers 3

    .line 524
    instance-of v0, p0, Landroid/os/DeadObjectException;

    const-string v1, "An error occurred when calling artd"

    if-eqz v0, :cond_a

    .line 531
    invoke-static {v1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;)V

    return-void

    .line 534
    :cond_a
    invoke-static {v1, p0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static mapAbiNameToNativeAbi(Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;
    .registers 3

    if-eqz p0, :cond_15

    .line 210
    invoke-static {p0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/Utils;->getTranslatedIsa(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_15

    .line 213
    invoke-static {p0}, Lcom/android/server/art/Utils;->nativeIsaToAbi(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcom/android/server/art/Utils$Abi;->create(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;

    move-result-object p0

    return-object p0

    :cond_15
    const/4 p0, 0x0

    return-object p0
.end method

.method private static nativeIsaToAbi(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 242
    invoke-static {}, Lcom/android/server/art/Constants;->getNative64BitAbi()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 243
    invoke-static {v0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    return-object v0

    .line 246
    :cond_11
    invoke-static {}, Lcom/android/server/art/Constants;->getNative32BitAbi()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 247
    invoke-static {v0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    return-object v0

    .line 250
    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Non-native isa \'%s\'"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static pathStartsWith(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 552
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x2f

    const/4 v3, 0x0

    if-nez v0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_1e

    .line 553
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_1e

    move v0, v1

    goto :goto_1f

    :cond_1e
    move v0, v3

    .line 552
    :goto_1f
    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 554
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    .line 555
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v2, :cond_30

    add-int/lit8 v0, v0, -0x1

    .line 558
    :cond_30
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v4, v0, :cond_37

    return v3

    :cond_37
    move v4, v3

    :goto_38
    if-ge v4, v0, :cond_48

    .line 562
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v5, v6, :cond_45

    return v3

    :cond_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    .line 566
    :cond_48
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-eq p1, v0, :cond_56

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, v2, :cond_55

    goto :goto_56

    :cond_55
    return v3

    :cond_56
    :goto_56
    return v1
.end method

.method public static replaceFileExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/16 v0, 0x2e

    .line 577
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v1, 0x2f

    .line 578
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 579
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, -0x1

    if-eq v0, v3, :cond_1b

    if-ne v1, v3, :cond_1b

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1b
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static shouldSkipDexoptDueToHibernation(Lcom/android/server/pm/pkg/PackageState;Landroid/apphibernation/AppHibernationManager;)Z
    .registers 2

    .line 390
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/apphibernation/AppHibernationManager;->isHibernatingGlobally(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    .line 391
    invoke-virtual {p1}, Landroid/apphibernation/AppHibernationManager;->isOatArtifactDeletionEnabled()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static toRuntimeException(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    .registers 2

    .line 356
    instance-of v0, p0, Ljava/lang/RuntimeException;

    if-eqz v0, :cond_7

    check-cast p0, Ljava/lang/RuntimeException;

    return-object p0

    .line 359
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    .line 362
    new-array p0, p0, [Ljava/lang/StackTraceElement;

    invoke-virtual {v0, p0}, Ljava/lang/RuntimeException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-object v0
.end method
