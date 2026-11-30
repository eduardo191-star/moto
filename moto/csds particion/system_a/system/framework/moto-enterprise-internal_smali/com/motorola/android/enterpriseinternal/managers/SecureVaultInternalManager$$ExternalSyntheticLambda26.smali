.class public final synthetic Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

.field public final synthetic f$1:Landroid/content/ComponentName;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;Landroid/content/ComponentName;ILjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

    iput-object p2, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$1:Landroid/content/ComponentName;

    iput p3, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$2:I

    iput-object p4, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

    iget-object v1, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$1:Landroid/content/ComponentName;

    iget v2, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$2:I

    iget-object v3, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda26;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;->$r8$lambda$9zBLH_IZ0EER4ilQeq2GK_nWzZM(Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;Landroid/content/ComponentName;ILjava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
