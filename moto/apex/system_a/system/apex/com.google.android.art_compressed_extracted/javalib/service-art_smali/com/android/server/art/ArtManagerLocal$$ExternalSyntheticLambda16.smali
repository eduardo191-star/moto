.class public final synthetic Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtManagerLocal;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtManagerLocal;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/art/ArtManagerLocal;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/art/ArtManagerLocal;

    check-cast p1, Lcom/android/server/pm/pkg/PackageState;

    invoke-static {p0, p1}, Lcom/android/server/art/ArtManagerLocal;->$r8$lambda$nTZ8JxmHyxIyF0TyYok3HqIbMBY(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/pkg/PackageState;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method
