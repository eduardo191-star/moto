.class public final synthetic Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/model/Config$Callback;

.field public final synthetic f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Lcom/android/server/art/model/BatchDexoptParams$Builder;

.field public final synthetic f$5:Landroid/os/CancellationSignal;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/List;Lcom/android/server/art/model/BatchDexoptParams$Builder;Landroid/os/CancellationSignal;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/art/model/Config$Callback;

    iput-object p2, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    iput-object p3, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$3:Ljava/util/List;

    iput-object p5, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/art/model/BatchDexoptParams$Builder;

    iput-object p6, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$5:Landroid/os/CancellationSignal;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/art/model/Config$Callback;

    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    iget-object v2, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$3:Ljava/util/List;

    iget-object v4, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/art/model/BatchDexoptParams$Builder;

    iget-object v5, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda0;->f$5:Landroid/os/CancellationSignal;

    invoke-static/range {v0 .. v5}, Lcom/android/server/art/ArtManagerLocal;->$r8$lambda$_sgBsDT_-8chDFvYmn2fm-6qcN8(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Ljava/util/List;Lcom/android/server/art/model/BatchDexoptParams$Builder;Landroid/os/CancellationSignal;)V

    return-void
.end method
