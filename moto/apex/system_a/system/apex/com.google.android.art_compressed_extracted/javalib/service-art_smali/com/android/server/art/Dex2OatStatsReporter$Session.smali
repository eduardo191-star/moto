.class public Lcom/android/server/art/Dex2OatStatsReporter$Session;
.super Ljava/lang/Object;
.source "Dex2OatStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dex2OatStatsReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Session"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;
    }
.end annotation


# instance fields
.field private final mAbis:Ljava/util/List;

.field private final mAppId:I

.field private final mCompilationReason:Ljava/lang/String;

.field private mCompilerFilter:Ljava/lang/String;

.field private final mDexInfo:Lcom/android/server/art/model/DetailedDexInfo;

.field private final mDmInfo:Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

.field private mIsEnabled:Z

.field private final mResultsToRecord:Ljava/util/Map;


# direct methods
.method public constructor <init>(ILcom/android/server/art/DexMetadataHelper$DexMetadataInfo;Lcom/android/server/art/model/DetailedDexInfo;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 13

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 168
    iput-boolean v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mIsEnabled:Z

    .line 169
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mResultsToRecord:Ljava/util/Map;

    .line 174
    iput p1, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mAppId:I

    .line 175
    iput-object p2, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mDmInfo:Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    .line 176
    iput-object p3, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mDexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    .line 177
    iput-object p4, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mCompilerFilter:Ljava/lang/String;

    .line 178
    iput-object p5, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mCompilationReason:Ljava/lang/String;

    .line 179
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mAbis:Ljava/util/List;

    .line 182
    invoke-interface {p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_41

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/Utils$Abi;

    .line 183
    iget-object p3, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mResultsToRecord:Ljava/util/Map;

    new-instance v0, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;

    .line 185
    invoke-static {}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->notRun()Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v1

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;JJ)V

    .line 183
    invoke-interface {p3, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :cond_41
    return-void
.end method


# virtual methods
.method public disable()V
    .registers 2

    const/4 v0, 0x0

    .line 190
    iput-boolean v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mIsEnabled:Z

    return-void
.end method

.method public recordResultForAbi(Lcom/android/server/art/Utils$Abi;Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;JJ)V
    .registers 14

    .line 199
    iget-object v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mResultsToRecord:Ljava/util/Map;

    new-instance v1, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;JJ)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->replace(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    iget-object p0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mAbis:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public recordResultForRemainingAbis(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)V
    .registers 11

    .line 204
    iget-object v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mAbis:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/Utils$Abi;

    .line 205
    iget-object v2, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mResultsToRecord:Ljava/util/Map;

    new-instance v3, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;JJ)V

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->replace(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 208
    :cond_22
    iget-object p0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mAbis:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public report()V
    .registers 16

    .line 212
    iget-boolean v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mIsEnabled:Z

    if-nez v0, :cond_5

    goto :goto_78

    .line 216
    :cond_5
    iget-object v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mResultsToRecord:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 217
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/Utils$Abi;

    .line 218
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;

    .line 219
    iget v4, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mAppId:I

    iget-object v3, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mCompilerFilter:Ljava/lang/String;

    .line 220
    invoke-static {v3}, Lcom/android/server/art/Dex2OatStatsReporter;->-$$Nest$smtranslateCompilerFilter(Ljava/lang/String;)I

    move-result v5

    iget-object v3, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mCompilationReason:Ljava/lang/String;

    .line 221
    invoke-static {v3}, Lcom/android/server/art/Dex2OatStatsReporter;->-$$Nest$smtranslateCompilationReason(Ljava/lang/String;)I

    move-result v6

    iget-object v3, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mDmInfo:Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    .line 222
    invoke-virtual {v3}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->type()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/Dex2OatStatsReporter;->-$$Nest$smtranslateDexMetadataType(I)I

    move-result v7

    iget-object v3, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mDexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    invoke-static {v3}, Lcom/android/server/art/Dex2OatStatsReporter;->-$$Nest$smgetApkType(Lcom/android/server/art/model/DetailedDexInfo;)I

    move-result v8

    .line 223
    invoke-virtual {v2}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/art/Dex2OatStatsReporter;->-$$Nest$smtranslateIsa(Ljava/lang/String;)I

    move-result v9

    invoke-static {v1}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->-$$Nest$fgetdex2OatResult(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->-$$Nest$fgetstatus(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)I

    move-result v10

    invoke-static {v1}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->-$$Nest$fgetdex2OatResult(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->-$$Nest$fgetexitCode(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)I

    move-result v11

    invoke-static {v1}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->-$$Nest$fgetdex2OatResult(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->-$$Nest$fgetsignal(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)I

    move-result v12

    invoke-static {v1}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->-$$Nest$fgetsizeBytes(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)J

    move-result-wide v2

    const-wide/16 v13, 0x400

    div-long/2addr v2, v13

    long-to-int v13, v2

    invoke-static {v1}, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->-$$Nest$fgetwallTimeMs(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)J

    move-result-wide v1

    long-to-int v14, v1

    const/16 v3, 0x3a1

    .line 219
    invoke-static/range {v3 .. v14}, Lcom/android/server/art/ArtStatsLog;->write(IIIIIIIIIIII)V

    goto :goto_f

    :cond_78
    :goto_78
    return-void
.end method

.method public setCompilerFilter(Ljava/lang/String;)V
    .registers 2

    .line 194
    iput-object p1, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session;->mCompilerFilter:Ljava/lang/String;

    return-void
.end method
