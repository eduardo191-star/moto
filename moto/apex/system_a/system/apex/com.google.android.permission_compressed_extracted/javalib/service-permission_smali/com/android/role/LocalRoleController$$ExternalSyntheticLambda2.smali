.class public final synthetic Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/role/LocalRoleController;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/os/RemoteCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/role/LocalRoleController;Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$0:Lcom/android/role/LocalRoleController;

    iput-object p2, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$3:I

    iput-object p5, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$4:Landroid/os/RemoteCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$0:Lcom/android/role/LocalRoleController;

    iget-object v1, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$3:I

    iget-object p0, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;->f$4:Landroid/os/RemoteCallback;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/role/LocalRoleController;->$r8$lambda$Z1bEufodyavfPPArVpPIvCVCY1I(Lcom/android/role/LocalRoleController;Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method
