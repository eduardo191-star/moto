.class public final synthetic Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtManagerLocal;

.field public final synthetic f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/ArtManagerLocal;

    iput-object p2, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/ArtManagerLocal;

    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->$r8$lambda$sA7XBBYqSLmZxPO42IxXuTvKgrQ(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus;

    move-result-object p0

    return-object p0
.end method
