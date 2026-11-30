.class public final synthetic Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DexoptHelper;

.field public final synthetic f$1:Lcom/android/server/pm/pkg/PackageState;

.field public final synthetic f$2:Lcom/android/server/art/model/DexoptParams;

.field public final synthetic f$3:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

.field public final synthetic f$4:Landroid/os/CancellationSignal;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DexoptHelper;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/model/DexoptParams;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Landroid/os/CancellationSignal;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/DexoptHelper;

    iput-object p2, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/pm/pkg/PackageState;

    iput-object p3, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/art/model/DexoptParams;

    iput-object p4, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$3:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    iput-object p5, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$4:Landroid/os/CancellationSignal;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/DexoptHelper;

    iget-object v1, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/pm/pkg/PackageState;

    iget-object v2, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/art/model/DexoptParams;

    iget-object v3, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$3:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    iget-object p0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda2;->f$4:Landroid/os/CancellationSignal;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/art/DexoptHelper;->$r8$lambda$dqRWedUmZ3-pt6Ky7GH3y8QM8Lc(Lcom/android/server/art/DexoptHelper;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/model/DexoptParams;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Landroid/os/CancellationSignal;)Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object p0

    return-object p0
.end method
