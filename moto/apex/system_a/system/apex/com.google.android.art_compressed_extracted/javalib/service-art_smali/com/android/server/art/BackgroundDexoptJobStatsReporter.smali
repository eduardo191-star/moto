.class public abstract Lcom/android/server/art/BackgroundDexoptJobStatsReporter;
.super Ljava/lang/Object;
.source "BackgroundDexoptJobStatsReporter.java"


# direct methods
.method public static synthetic $r8$lambda$1RZWbhhSiRsneGq4llF1iO-v5vE(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Z
    .registers 2

    .line 89
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$6C7XqJ6PUT8Ouh89EiH8jndaRGY(Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;)Z
    .registers 2

    .line 114
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getExtendedStatusFlags()I

    move-result p0

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_9

    return v0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$95Z97nkvq76YJnYgB8QXLRzCwj8(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Ljava/util/stream/Stream;
    .registers 1

    .line 112
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EOKEsKNeLzoPTheTM8AKV3EE5rM(Ljava/util/List;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->isDependentOnBootClasspath(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$J1fwpcdVzVhtWTE1liSpdepo-bU(Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;)Z
    .registers 1

    .line 91
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getExtendedStatusFlags()I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$zYMNexRZ5N9ng8alX_7VtIfTfAE(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Z
    .registers 2

    .line 127
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getStatus()I

    move-result p0

    const/16 v0, 0x14

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static getDexoptedPackagesCount(Ljava/util/List;)I
    .registers 3

    .line 126
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda0;-><init>()V

    .line 127
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 128
    invoke-interface {p0}, Ljava/util/stream/Stream;->count()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method private static getFilteredPackageResults(Lcom/android/server/art/model/DexoptResult;)Ljava/util/List;
    .registers 2

    .line 86
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object p0

    .line 87
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda1;-><init>()V

    .line 88
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 94
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getPackagesDependingOnBootClasspathCount(Ljava/util/List;)I
    .registers 3

    .line 133
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda4;-><init>()V

    .line 134
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda5;-><init>()V

    .line 135
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 136
    invoke-interface {p0}, Ljava/util/stream/Stream;->count()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method private static getStatusForStats(Lcom/android/server/art/model/DexoptResult;Ljava/util/Optional;)I
    .registers 4

    .line 99
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult;->getFinalStatus()I

    move-result v0

    const/16 v1, 0x28

    if-ne v0, v1, :cond_12

    .line 100
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x2

    return p0

    :cond_10
    const/4 p0, 0x6

    return p0

    .line 109
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object p0

    .line 110
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda2;-><init>()V

    .line 111
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda3;-><init>()V

    .line 113
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_30

    const/4 p0, 0x3

    return p0

    :cond_30
    const/4 p0, 0x1

    return p0
.end method

.method private static isDependentOnBootClasspath(Ljava/util/List;)Z
    .registers 2

    .line 141
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda6;-><init>()V

    .line 142
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter$$ExternalSyntheticLambda7;-><init>()V

    .line 143
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static reportFailure(ZJ)V
    .registers 17

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/16 v0, 0x1d3

    const/4 v1, 0x7

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v11, p0

    move-wide v12, p1

    .line 45
    invoke-static/range {v0 .. v13}, Lcom/android/server/art/ArtStatsLog;->write(IIIJJIIIIZJ)V

    return-void
.end method

.method public static reportPass(ILcom/android/server/art/model/DexoptResult;JLjava/util/Optional;ZJ)V
    .registers 26

    move-object/from16 v0, p4

    .line 69
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/art/model/DexoptResult;->getFinalStatus()I

    move-result v1

    const/16 v2, 0x28

    const/4 v3, 0x0

    if-ne v1, v2, :cond_19

    .line 70
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_19
    move v6, v3

    .line 74
    invoke-static/range {p1 .. p1}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->getFilteredPackageResults(Lcom/android/server/art/model/DexoptResult;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v2, p1

    .line 77
    invoke-static {v2, v0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->getStatusForStats(Lcom/android/server/art/model/DexoptResult;Ljava/util/Optional;)I

    move-result v5

    .line 78
    invoke-static {v1}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->getDexoptedPackagesCount(Ljava/util/List;)I

    move-result v11

    .line 79
    invoke-static {v1}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->getPackagesDependingOnBootClasspathCount(Ljava/util/List;)I

    move-result v12

    .line 80
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v13

    invoke-static/range {p0 .. p0}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->toStatsdPassEnum(I)I

    move-result v14

    const/16 v4, 0x1d3

    const-wide/16 v9, 0x0

    move-wide/from16 v7, p2

    move/from16 v15, p5

    move-wide/from16 v16, p6

    .line 76
    invoke-static/range {v4 .. v17}, Lcom/android/server/art/ArtStatsLog;->write(IIIJJIIIIZJ)V

    return-void
.end method

.method public static reportSuccess(Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;Ljava/util/Optional;ZJ)V
    .registers 16

    .line 56
    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->dexoptResultByPass()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 57
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/server/art/model/DexoptResult;

    .line 58
    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->durationMsByPass()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v1, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    move-object v7, p1

    move v8, p2

    move-wide v9, p3

    .line 57
    invoke-static/range {v3 .. v10}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->reportPass(ILcom/android/server/art/model/DexoptResult;JLjava/util/Optional;ZJ)V

    goto :goto_c

    :cond_48
    return-void
.end method

.method private static toStatsdPassEnum(I)I
    .registers 4

    const/4 v0, 0x1

    if-eqz p0, :cond_22

    const/4 v1, 0x2

    if-eq p0, v0, :cond_21

    if-ne p0, v1, :cond_a

    const/4 p0, 0x3

    return p0

    .line 155
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown batch dexopt pass "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    return v1

    :cond_22
    return v0
.end method
