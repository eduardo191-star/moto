.class public final synthetic Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/apphibernation/AppHibernationManager;


# direct methods
.method public synthetic constructor <init>(Landroid/apphibernation/AppHibernationManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda11;->f$0:Landroid/apphibernation/AppHibernationManager;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda11;->f$0:Landroid/apphibernation/AppHibernationManager;

    check-cast p1, Lcom/android/server/pm/pkg/PackageState;

    invoke-static {p0, p1}, Lcom/android/server/art/ArtManagerLocal;->$r8$lambda$XIeLWTzvIloRpVf2N937QiYJfCQ(Landroid/apphibernation/AppHibernationManager;Lcom/android/server/pm/pkg/PackageState;)Z

    move-result p0

    return p0
.end method
