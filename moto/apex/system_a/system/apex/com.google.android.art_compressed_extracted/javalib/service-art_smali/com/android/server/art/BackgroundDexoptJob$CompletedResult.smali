.class abstract Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;
.super Lcom/android/server/art/BackgroundDexoptJob$Result;
.source "BackgroundDexoptJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/BackgroundDexoptJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "CompletedResult"
.end annotation


# direct methods
.method public static synthetic $r8$lambda$ayIknoeEw91bpEDMoZBs7fazhc0(Lcom/android/server/art/model/DexoptResult;)Z
    .registers 2

    .line 348
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult;->getFinalStatus()I

    move-result p0

    const/16 v0, 0x28

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method constructor <init>()V
    .registers 1

    .line 334
    invoke-direct {p0}, Lcom/android/server/art/BackgroundDexoptJob$Result;-><init>()V

    return-void
.end method

.method static create(Ljava/util/Map;Ljava/util/Map;)Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;
    .registers 3

    .line 341
    new-instance v0, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;

    .line 342
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    .line 343
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/AutoValue_BackgroundDexoptJob_CompletedResult;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    return-object v0
.end method


# virtual methods
.method abstract dexoptResultByPass()Ljava/util/Map;
.end method

.method abstract durationMsByPass()Ljava/util/Map;
.end method

.method public isCancelled()Z
    .registers 2

    .line 347
    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->dexoptResultByPass()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method
