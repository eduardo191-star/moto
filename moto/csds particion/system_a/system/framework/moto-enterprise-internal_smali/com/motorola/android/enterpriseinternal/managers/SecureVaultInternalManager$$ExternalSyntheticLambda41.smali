.class public final synthetic Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/net/Uri;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;ILjava/lang/String;Landroid/net/Uri;Z)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

    iput p2, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$1:I

    iput-object p3, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$3:Landroid/net/Uri;

    iput-boolean p5, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$4:Z

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

    iget v1, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$1:I

    iget-object v2, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$3:Landroid/net/Uri;

    iget-boolean v4, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda41;->f$4:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;->$r8$lambda$mDQgW07IWEU-HVnZA96OfYj41IE(Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;ILjava/lang/String;Landroid/net/Uri;Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
