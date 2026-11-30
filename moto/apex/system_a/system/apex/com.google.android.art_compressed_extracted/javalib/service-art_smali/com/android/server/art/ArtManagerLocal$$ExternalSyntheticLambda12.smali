.class public final synthetic Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtManagerLocal;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtManagerLocal;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/art/ArtManagerLocal;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/art/ArtManagerLocal;

    check-cast p1, Lcom/android/server/pm/pkg/PackageState;

    invoke-static {p0, p1}, Lcom/android/server/art/ArtManagerLocal;->$r8$lambda$9qp3wRcX45lHnLE6TLVvHQWAtH8(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/pkg/PackageState;)Z

    move-result p0

    return p0
.end method
