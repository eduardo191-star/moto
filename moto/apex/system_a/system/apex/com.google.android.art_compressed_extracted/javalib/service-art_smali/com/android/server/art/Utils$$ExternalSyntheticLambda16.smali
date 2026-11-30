.class public final synthetic Lcom/android/server/art/Utils$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/pm/pkg/PackageState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/pm/pkg/PackageState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/pm/pkg/PackageState;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/pm/pkg/PackageState;

    check-cast p1, Landroid/os/UserHandle;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->$r8$lambda$K0-gDzkE9ArKMNqT1s-hTpaSQEw(Lcom/android/server/pm/pkg/PackageState;Landroid/os/UserHandle;)Lcom/android/server/pm/pkg/PackageUserState;

    move-result-object p0

    return-object p0
.end method
