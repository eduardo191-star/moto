.class Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "SecureVaultAppPolicy.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method protected static getStateFromBoolean(Z)I
    .registers 1

    .line 0
    if-eqz p0, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x2

    :goto_5
    return p0
.end method

.method protected static setComponentState(Landroid/content/Context;Landroid/content/ComponentName;II)V
    .registers 5

    .line 43
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 45
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v0

    if-eq v0, p2, :cond_d

    .line 46
    invoke-virtual {p0, p1, p2, p3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    :cond_d
    return-void
.end method


# virtual methods
.method protected onProfileRemoved()V
    .registers 2

    const/4 v0, 0x0

    .line 26
    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;->setBootCompletedReceiverState(Z)V

    return-void
.end method

.method protected setBootCompletedReceiverState(Z)V
    .registers 5

    .line 30
    invoke-static {p1}, Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;->getStateFromBoolean(Z)I

    move-result p1

    .line 31
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.motorola.securevault"

    const-string v2, "com.motorola.securevault.receivers.BootCompletedReceiver"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 33
    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 34
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 35
    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    const/4 v1, 0x1

    .line 37
    invoke-static {p0, v0, p1, v1}, Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;->setComponentState(Landroid/content/Context;Landroid/content/ComponentName;II)V

    return-void
.end method
