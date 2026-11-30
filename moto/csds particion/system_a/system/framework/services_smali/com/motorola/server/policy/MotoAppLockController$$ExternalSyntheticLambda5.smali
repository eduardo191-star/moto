.class public final synthetic Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/policy/MotoAppLockController;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/policy/MotoAppLockController;ILjava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;->f$0:Lcom/motorola/server/policy/MotoAppLockController;

    iput p2, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;->f$0:Lcom/motorola/server/policy/MotoAppLockController;

    iget v1, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;->f$1:I

    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/motorola/server/policy/MotoAppLockController;->$r8$lambda$2sOGbMmsw5i_YcGi5dylqVn118Q(Lcom/motorola/server/policy/MotoAppLockController;ILjava/util/List;)V

    return-void
.end method
