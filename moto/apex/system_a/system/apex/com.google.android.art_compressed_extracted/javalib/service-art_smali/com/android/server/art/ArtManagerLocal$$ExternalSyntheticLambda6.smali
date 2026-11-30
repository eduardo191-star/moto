.class public final synthetic Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtManagerLocal;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtManagerLocal;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/art/ArtManagerLocal;

    iput-object p2, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/art/ArtManagerLocal;

    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/android/server/pm/pkg/PackageState;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/art/ArtManagerLocal;->$r8$lambda$Y24opnt31H-ZtPzP2Gp-DgmNsV0(Lcom/android/server/art/ArtManagerLocal;Ljava/util/List;Ljava/lang/String;Lcom/android/server/pm/pkg/PackageState;)V

    return-void
.end method
