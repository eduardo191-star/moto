.class public abstract Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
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
    name = "DexContainerFileDexoptResult"
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;I)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
    .registers 20

    const/4 v13, 0x0

    .line 290
    sget-object v14, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    move-object v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    .line 287
    invoke-static/range {v0 .. v14}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object p0

    return-object p0
.end method

.method public static create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IJJJJI",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;"
        }
    .end annotation

    .line 276
    new-instance v0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;

    .line 279
    invoke-static/range {p14 .. p14}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v15

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move/from16 v14, p13

    invoke-direct/range {v0 .. v15}, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;-><init>(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public abstract getAbi()Ljava/lang/String;
.end method

.method public abstract getActualCompilerFilter()Ljava/lang/String;
.end method

.method public abstract getDex2oatCpuTimeMillis()J
.end method

.method public abstract getDex2oatWallTimeMillis()J
.end method

.method public abstract getDexContainerFile()Ljava/lang/String;
.end method

.method public abstract getExtendedStatusFlags()I
.end method

.method public abstract getExternalProfileErrors()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSizeBeforeBytes()J
.end method

.method public abstract getSizeBytes()J
.end method

.method public abstract getStatus()I
.end method

.method public abstract isPrimaryAbi()Z
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    .line 383
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDexContainerFile()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->isPrimaryAbi()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getAbi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getActualCompilerFilter()Ljava/lang/String;

    move-result-object v3

    .line 384
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getStatus()I

    move-result v4

    invoke-static {v4}, Lcom/android/server/art/model/DexoptResult;->dexoptResultStatusToString(I)Ljava/lang/String;

    move-result-object v4

    .line 385
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDex2oatWallTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDex2oatCpuTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getSizeBytes()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 386
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getSizeBeforeBytes()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 387
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getExtendedStatusFlags()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/art/model/DexoptResult;->dexoptResultExtendedStatusFlagsToString(I)Ljava/lang/String;

    move-result-object v9

    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    .line 372
    const-string v0, "DexContainerFileDexoptResult{dexContainerFile=%s, primaryAbi=%b, abi=%s, actualCompilerFilter=%s, status=%s, dex2oatWallTimeMillis=%d, dex2oatCpuTimeMillis=%d, sizeBytes=%d, sizeBeforeBytes=%d, extendedStatusFlags=[%s]}"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
