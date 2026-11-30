.class public final synthetic Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager$$ExternalSyntheticLambda22;->f$0:Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager;

    iput-boolean p2, p0, Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager$$ExternalSyntheticLambda22;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager$$ExternalSyntheticLambda22;->f$0:Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager;

    iget-boolean v1, p0, Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager$$ExternalSyntheticLambda22;->f$1:Z

    invoke-static {v0, v1}, Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager;->$r8$lambda$Es5uQ8xp6PN-8VSZsQQojuwFGM8(Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager;Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
