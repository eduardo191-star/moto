.class public abstract Lcom/android/server/art/model/DexoptResult;
.super Ljava/lang/Object;
.source "DexoptResult.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;,
        Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;,
        Lcom/android/server/art/model/DexoptResult$DexoptResultExtendedStatusFlags;,
        Lcom/android/server/art/model/DexoptResult$DexoptResultStatus;
    }
.end annotation


# static fields
.field public static final DEXOPT_CANCELLED:I = 0x28

.field public static final DEXOPT_FAILED:I = 0x1e

.field public static final DEXOPT_PERFORMED:I = 0x14

.field public static final DEXOPT_SKIPPED:I = 0xa

.field public static final EXTENDED_BAD_EXTERNAL_PROFILE:I = 0x4

.field public static final EXTENDED_SKIPPED_NO_DEX_CODE:I = 0x2

.field public static final EXTENDED_SKIPPED_PRE_REBOOT_ALREADY_EXIST:I = 0x8

.field public static final EXTENDED_SKIPPED_STORAGE_LOW:I = 0x1


# direct methods
.method public static synthetic $r8$lambda$qVEYcXBl2TtsUIQWB8Ake3kzpAc(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)I
    .registers 1

    .line 165
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getStatus()I

    move-result p0

    return p0
.end method

.method protected constructor <init>()V
    .registers 1

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Lcom/android/server/art/model/DexoptResult;
    .registers 5

    .line 121
    new-instance v0, Lcom/android/server/art/model/AutoValue_DexoptResult;

    .line 122
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v2, 0x0

    const-string v3, "compiler-filter"

    const-string v4, "reason"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/server/art/model/AutoValue_DexoptResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static create(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)Lcom/android/server/art/model/DexoptResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;",
            ">;",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/android/server/art/model/DexoptResult;"
        }
    .end annotation

    .line 114
    new-instance v0, Lcom/android/server/art/model/AutoValue_DexoptResult;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/server/art/model/AutoValue_DexoptResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static dexoptResultExtendedStatusFlagsToString(I)Ljava/lang/String;
    .registers 3

    .line 190
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_e

    .line 192
    const-string v1, "EXTENDED_SKIPPED_STORAGE_LOW"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_17

    .line 195
    const-string v1, "EXTENDED_SKIPPED_NO_DEX_CODE"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_20

    .line 198
    const-string v1, "EXTENDED_SKIPPED_PRE_REBOOT_ALREADY_EXIST"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_20
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_29

    .line 201
    const-string p0, "EXTENDED_BAD_EXTERNAL_PROFILE"

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    :cond_29
    const-string p0, ", "

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dexoptResultStatusToString(I)Ljava/lang/String;
    .registers 4

    const/16 v0, 0xa

    if-eq p0, v0, :cond_30

    const/16 v0, 0x14

    if-eq p0, v0, :cond_2d

    const/16 v0, 0x1e

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x28

    if-ne p0, v0, :cond_13

    .line 181
    const-string p0, "CANCELLED"

    return-object p0

    .line 183
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown dexopt status "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_2a
    const-string p0, "FAILED"

    return-object p0

    .line 177
    :cond_2d
    const-string p0, "PERFORMED"

    return-object p0

    .line 175
    :cond_30
    const-string p0, "SKIPPED"

    return-object p0
.end method


# virtual methods
.method public getFinalStatus()I
    .registers 2

    .line 162
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult;->getOverallStatus()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult;->getOverallStatus()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 163
    :cond_f
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object p0

    .line 164
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/model/DexoptResult$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/art/model/DexoptResult$$ExternalSyntheticLambda0;-><init>()V

    .line 165
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 166
    invoke-interface {p0}, Ljava/util/stream/IntStream;->max()Ljava/util/OptionalInt;

    move-result-object p0

    const/16 v0, 0xa

    .line 167
    invoke-virtual {p0, v0}, Ljava/util/OptionalInt;->orElse(I)I

    move-result p0

    return p0
.end method

.method public abstract getOverallStatus()Ljava/lang/Integer;
.end method

.method public abstract getPackageDexoptResults()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getReason()Ljava/lang/String;
.end method

.method public abstract getRequestedCompilerFilter()Ljava/lang/String;
.end method
