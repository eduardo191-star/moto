.class public abstract Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
.super Ljava/lang/Object;
.source "DexoptResult.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/model/DexoptResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "PackageDexoptResult"
.end annotation


# direct methods
.method public static synthetic $r8$lambda$V3jeyqprfFXy9fyxq5In82sAYOs(Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;)Z
    .registers 2

    .line 252
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getStatus()I

    move-result p0

    const/16 v0, 0x14

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$Yfv5OeCr3hwNEOshWa_7AmWPjsc(Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;)I
    .registers 1

    .line 244
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getStatus()I

    move-result p0

    return p0
.end method

.method protected constructor <init>()V
    .registers 1

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;",
            ">;",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;"
        }
    .end annotation

    .line 222
    new-instance v0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)V

    return-object v0
.end method


# virtual methods
.method public abstract getDexContainerFileDexoptResults()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPackageLevelStatus()Ljava/lang/Integer;
.end method

.method public abstract getPackageName()Ljava/lang/String;
.end method

.method public getStatus()I
    .registers 2

    .line 241
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageLevelStatus()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageLevelStatus()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 242
    :cond_f
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object p0

    .line 243
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult$$ExternalSyntheticLambda0;-><init>()V

    .line 244
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 245
    invoke-interface {p0}, Ljava/util/stream/IntStream;->max()Ljava/util/OptionalInt;

    move-result-object p0

    const/16 v0, 0xa

    .line 246
    invoke-virtual {p0, v0}, Ljava/util/OptionalInt;->orElse(I)I

    move-result p0

    return p0
.end method

.method public hasUpdatedArtifacts()Z
    .registers 2

    .line 251
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method
