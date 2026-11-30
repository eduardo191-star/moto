.class public final synthetic Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    iput-object p2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda0;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda0;->f$1:Ljava/util/Set;

    invoke-static {v0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->$r8$lambda$D8G8VD7lgpdVcG56ruTm6U7wczE(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    return-void
.end method
