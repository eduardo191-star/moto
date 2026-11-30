.class Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SecureVault.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/SecureVault;


# direct methods
.method public static synthetic $r8$lambda$NQIN2We56XRMrBMeJZbVmGqaUU4(Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;->lambda$onReceive$0(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method private constructor <init>(Lcom/motorola/server/security/securevault/SecureVault;)V
    .registers 2

    .line 667
    iput-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;->this$0:Lcom/motorola/server/security/securevault/SecureVault;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/security/securevault/SecureVault;Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;-><init>(Lcom/motorola/server/security/securevault/SecureVault;)V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 674
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;->this$0:Lcom/motorola/server/security/securevault/SecureVault;

    invoke-static {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->-$$Nest$mhandleSecureVaultReceiver(Lcom/motorola/server/security/securevault/SecureVault;Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 673
    :cond_3
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;Landroid/content/Context;Landroid/content/Intent;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 675
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
