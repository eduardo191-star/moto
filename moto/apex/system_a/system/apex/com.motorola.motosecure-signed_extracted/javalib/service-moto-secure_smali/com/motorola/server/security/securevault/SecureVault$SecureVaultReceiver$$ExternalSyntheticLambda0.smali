.class public final synthetic Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    iget-object v1, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;->$r8$lambda$NQIN2We56XRMrBMeJZbVmGqaUU4(Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
