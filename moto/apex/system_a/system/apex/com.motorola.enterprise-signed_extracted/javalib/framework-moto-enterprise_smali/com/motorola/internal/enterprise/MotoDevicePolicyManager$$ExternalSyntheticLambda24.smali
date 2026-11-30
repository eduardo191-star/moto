.class public final synthetic Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/invoker/Callable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

.field public final synthetic blacklist f$1:Landroid/accounts/Account;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/accounts/Account;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda24;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput-object p2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda24;->f$1:Landroid/accounts/Account;

    return-void
.end method


# virtual methods
.method public final blacklist call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda24;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda24;->f$1:Landroid/accounts/Account;

    invoke-static {v0, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->$r8$lambda$H9fs4BgCjeGJPYK7kcdUx9ACs3M(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/accounts/Account;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
