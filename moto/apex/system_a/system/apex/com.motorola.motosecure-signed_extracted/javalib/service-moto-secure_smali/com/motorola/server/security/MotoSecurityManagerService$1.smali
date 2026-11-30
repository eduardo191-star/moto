.class Lcom/motorola/server/security/MotoSecurityManagerService$1;
.super Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub;
.source "MotoSecurityManagerService.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/MotoSecurityManagerService;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/MotoSecurityManagerService;)V
    .registers 2

    .line 136
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-direct {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public addAppToFolder(Ljava/lang/String;Z)V
    .registers 3

    .line 264
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->addAppToFolder(Ljava/lang/String;Z)V

    return-void
.end method

.method public buildSecureVaultAppNotification(Landroid/app/Notification;)Landroid/app/Notification;
    .registers 2

    .line 214
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->buildAppNotification(Landroid/app/Notification;)Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public canAppBeInstalled(Ljava/lang/String;)Z
    .registers 2

    .line 259
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->canAppBeInstalled(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z
    .registers 4

    .line 154
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/SecureVault;->changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z

    move-result p0

    return p0
.end method

.method public changeSecureVaultIconAndLabelStr(Landroid/content/ComponentName;ILjava/lang/String;)Z
    .registers 4

    .line 159
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/SecureVault;->changeSecureVaultIconAndLabel(Landroid/content/ComponentName;ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public clearResetPasswordToken()Z
    .registers 1

    .line 530
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->clearResetPasswordToken()Z

    move-result p0

    return p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 511
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/MotoSecurityManagerService$1;->getMotoSecurityVersion()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p3, p0}, Lcom/motorola/server/security/securevault/SecureVault;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public forceUnlockDevice()V
    .registers 4

    .line 499
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "forceUnlockDevice uid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mlogIfDebuggable(Lcom/motorola/server/security/MotoSecurityManagerService;Ljava/lang/String;)V

    .line 500
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$fgetmMotoSecureLockController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/MotoSecureLockController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/MotoSecureLockController;->forceUnlockDevice()V

    return-void
.end method

.method public getAvailableAppsToVaultProfile()Ljava/util/List;
    .registers 1

    .line 239
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getAvailableAppsToVaultProfile()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getCheckinValues()Landroid/os/Bundle;
    .registers 2

    .line 379
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/SecureVault;->getCheckinValues(Z)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public getFeaturesValue()Landroid/os/Bundle;
    .registers 1

    .line 420
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getFeaturesValue()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public getGoogleAccounts()[Landroid/accounts/Account;
    .registers 1

    .line 430
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getGoogleAccounts()[Landroid/accounts/Account;

    move-result-object p0

    return-object p0
.end method

.method public getMainUserApps()Ljava/util/List;
    .registers 1

    .line 249
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getMainUserApps()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getMotoSecurityVersion()Ljava/lang/String;
    .registers 6

    .line 144
    invoke-static {}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$sfgetDEBUG_LOG()Z

    move-result p0

    if-eqz p0, :cond_f

    .line 145
    invoke-static {}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    const-string v0, "getMotoSecurityVersion"

    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v1, 0xf

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%02d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v3, 0x2

    .line 148
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v1, 0x0

    .line 149
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%03d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPolicyBoolean(I)Z
    .registers 2

    .line 388
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->getPolicyBoolean(I)Z

    move-result p0

    return p0
.end method

.method public getPolicyInt(I)I
    .registers 2

    .line 540
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->getPolicyInt(I)I

    move-result p0

    return p0
.end method

.method public getPolicyString(I)Ljava/lang/String;
    .registers 2

    .line 550
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->getPolicyString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 359
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSecureVaultIconId()I
    .registers 1

    .line 164
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getIconId()I

    move-result p0

    return p0
.end method

.method public getSecureVaultLockTimeout()J
    .registers 3

    .line 393
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getLockTimeout()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSecureVaultName()Ljava/lang/String;
    .registers 1

    .line 174
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getLabelString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSecureVaultNameId()I
    .registers 1

    .line 169
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getLabelId()I

    move-result p0

    return p0
.end method

.method public getUidsAllowedOnSecureLock()[I
    .registers 4

    .line 492
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getUidsAllowedOnSecureLock uid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mlogIfDebuggable(Lcom/motorola/server/security/MotoSecurityManagerService;Ljava/lang/String;)V

    .line 493
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$fgetmMotoSecureLockController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/MotoSecureLockController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/MotoSecureLockController;->getUidsAllowed()[I

    move-result-object p0

    return-object p0
.end method

.method public getUidsBlockedOnUnsecureNetworks()[I
    .registers 3

    .line 453
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    const-string v1, "getUidsBlockedOnUnsecureNetworks"

    invoke-static {v0, v1}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mlogIfDebuggable(Lcom/motorola/server/security/MotoSecurityManagerService;Ljava/lang/String;)V

    .line 454
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$menforceChangePermission(Lcom/motorola/server/security/MotoSecurityManagerService;)V

    .line 455
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$fgetmWiFiBlocklistController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getUidsBlockedOnUnsecureNetworks()[I

    move-result-object p0

    return-object p0
.end method

.method public getUserIconBadgeResId(I)I
    .registers 2

    .line 461
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->getUserIconBadgeResId(I)I

    move-result p0

    return p0
.end method

.method public getVaultProfileActivityInfos()Ljava/util/List;
    .registers 1

    .line 254
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getVaultProfileActivityInfos()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getVaultProfileApps()Ljava/util/List;
    .registers 1

    .line 244
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getVaultProfileApps()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getVaultProfileUid()I
    .registers 1

    .line 219
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getUid()I

    move-result p0

    return p0
.end method

.method public handleFailedActivityStart(Landroid/content/Intent;)V
    .registers 2

    .line 354
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->handleFailedActivityStart(Landroid/content/Intent;)V

    return-void
.end method

.method public hasLauncherActivityEnabledInMainUser()Z
    .registers 1

    .line 329
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->hasLauncherActivityEnabledInMainUser()Z

    move-result p0

    return p0
.end method

.method public hasVaultProfile()Z
    .registers 1

    .line 274
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->hasVaultProfile()Z

    move-result p0

    return p0
.end method

.method public hideSecureVaultApp(Z)Z
    .registers 2

    .line 309
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->hideApp(Z)Z

    move-result p0

    return p0
.end method

.method public installExistingPackageToVaultProfile(Ljava/lang/String;)V
    .registers 2

    .line 294
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->installExistingPackageToVaultProfile(Ljava/lang/String;)V

    return-void
.end method

.method public invalidateSecureVaultBiometricAuthentication()V
    .registers 1

    .line 466
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->invalidateSecureVaultBiometricAuthentication()V

    return-void
.end method

.method public isDeviceEncryptionEnabled()Z
    .registers 2

    .line 194
    new-instance v0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;

    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/motorola/server/security/lockpattern/LockPatternFacade;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->isDeviceEncryptionEnabled()Z

    move-result p0

    return p0
.end method

.method public isDeviceSecure(I)Z
    .registers 3

    .line 204
    new-instance v0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;

    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/motorola/server/security/lockpattern/LockPatternFacade;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->isDeviceSecure(I)Z

    move-result p0

    return p0
.end method

.method public isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z
    .registers 3

    .line 398
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public isFullUserContext()Z
    .registers 1

    .line 284
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isFullUserContext()Z

    move-result p0

    return p0
.end method

.method public isIconThemeEnabled()Z
    .registers 1

    .line 349
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isIconThemeEnabled()Z

    move-result p0

    return p0
.end method

.method public isLastResumedActivityOfVaultProfile()Z
    .registers 1

    .line 324
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isLastResumedActivityOfVaultProfile()Z

    move-result p0

    return p0
.end method

.method public isLockScreenSecuredByPin()Z
    .registers 2

    .line 184
    new-instance v0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;

    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/motorola/server/security/lockpattern/LockPatternFacade;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->isLockScreenSecuredByPin()Z

    move-result p0

    return p0
.end method

.method public isMigratingGoogleAccount()Z
    .registers 1

    .line 440
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isMigratingGoogleAccount()Z

    move-result p0

    return p0
.end method

.method public isResetPasswordTokenActive()Z
    .registers 1

    .line 520
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isResetPasswordTokenActive()Z

    move-result p0

    return p0
.end method

.method public isSecureLockEnforcedForUid(I)Z
    .registers 5

    .line 505
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSecureLockEnforcedForUid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mlogIfDebuggable(Lcom/motorola/server/security/MotoSecurityManagerService;Ljava/lang/String;)V

    .line 506
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$fgetmMotoSecureLockController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/MotoSecureLockController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->isEnforcedForUid(I)Z

    move-result p0

    return p0
.end method

.method public isSecureVaultFaceEnabled()Z
    .registers 1

    .line 408
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isFaceEnabled()Z

    move-result p0

    return p0
.end method

.method public isSecureVaultFileTransferSupported()Z
    .registers 1

    .line 314
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isSecureVaultFileTransferSupported()Z

    move-result p0

    return p0
.end method

.method public isSecureVaultFingerprintEnabled()Z
    .registers 1

    .line 403
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isFingerprintEnabled()Z

    move-result p0

    return p0
.end method

.method public isSecureVaultUsbFileTransferEnabled()Z
    .registers 1

    .line 369
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isUsbFileTransferEnabled()Z

    move-result p0

    return p0
.end method

.method public isVaultProfileContext()Z
    .registers 1

    .line 289
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isVaultProfileContext()Z

    move-result p0

    return p0
.end method

.method public isVaultProfileUnlocked()Z
    .registers 1

    .line 224
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->isVaultProfileUnlocked()Z

    move-result p0

    return p0
.end method

.method public migrateGoogleAccount(Ljava/lang/String;)V
    .registers 2

    .line 435
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->migrateGoogleAccount(Ljava/lang/String;)V

    return-void
.end method

.method public processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;
    .registers 14

    .line 414
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/motorola/server/security/securevault/SecureVault;->processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public registerEventToCheckinAnalytics(I)V
    .registers 2

    .line 374
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->registerEventToCheckinAnalytics(I)V

    return-void
.end method

.method public removeVaultProfileUser()V
    .registers 1

    .line 279
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->removeVaultProfileUser()V

    return-void
.end method

.method public resetPasswordWithToken()Z
    .registers 1

    .line 525
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->resetPasswordWithToken()Z

    move-result p0

    return p0
.end method

.method public sendIntentAsParentUser(Landroid/content/Intent;)V
    .registers 2

    .line 229
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->sendIntentAsParentUser(Landroid/content/Intent;)V

    return-void
.end method

.method public sendIntentAsVaultProfile(Landroid/content/Intent;)V
    .registers 2

    .line 234
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->sendIntentAsVaultProfile(Landroid/content/Intent;)V

    return-void
.end method

.method public setCustomIcon(ILjava/lang/String;Landroid/net/Uri;Z)Z
    .registers 5

    .line 476
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/motorola/server/security/securevault/SecureVault;->setCustomIcon(ILjava/lang/String;Landroid/net/Uri;Z)Z

    move-result p0

    return p0
.end method

.method public setLauncherActivitiesEnabledSettingInMainUser(Z)V
    .registers 2

    .line 334
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->setLauncherActivitiesEnabledSettingInMainUser(Z)V

    return-void
.end method

.method public setPolicy(IZ)V
    .registers 3

    .line 383
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->setPolicy(IZ)V

    return-void
.end method

.method public setPolicyInt(II)V
    .registers 3

    .line 535
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->setPolicyInt(II)V

    return-void
.end method

.method public setPolicyString(ILjava/lang/String;)V
    .registers 3

    .line 545
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->setPolicyString(ILjava/lang/String;)V

    return-void
.end method

.method public setResetPasswordToken([B)Z
    .registers 2

    .line 515
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->setResetPasswordToken([B)Z

    move-result p0

    return p0
.end method

.method public setSecureVaultAppNotificationState(I)Z
    .registers 2

    .line 209
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->setSecureVaultAppNotificationState(I)Z

    move-result p0

    return p0
.end method

.method public setSecureVaultLockOnScreenLock(Z)V
    .registers 2

    .line 339
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->setSecureVaultLockOnScreenLock(Z)V

    return-void
.end method

.method public setSecureVaultLockTimeout(J)V
    .registers 3

    .line 344
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->setSecureVaultLockTimeout(J)V

    return-void
.end method

.method public setSecureVaultUsbFileTransferEnabled(Z)V
    .registers 2

    .line 364
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->setUsbFileTransferEnabled(Z)V

    return-void
.end method

.method public setUidAllowedInSecureLock(IZ)V
    .registers 6

    .line 486
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUidAllowedInSecureLock:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mlogIfDebuggable(Lcom/motorola/server/security/MotoSecurityManagerService;Ljava/lang/String;)V

    .line 487
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$fgetmMotoSecureLockController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/MotoSecureLockController;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/MotoSecureLockController;->setAllowedStateForUid(IZ)V

    return-void
.end method

.method public setUidBlockedOnUnsecureNetworks(IZ)V
    .registers 6

    .line 445
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUidBlockedOnUnsecureNetworks:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mlogIfDebuggable(Lcom/motorola/server/security/MotoSecurityManagerService;Ljava/lang/String;)V

    .line 446
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$menforceChangePermission(Lcom/motorola/server/security/MotoSecurityManagerService;)V

    .line 447
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$fgetmWiFiBlocklistController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/WiFiBlocklistController;->setBlockedStateForUid(IZ)V

    return-void
.end method

.method public setUsbFunctionsAuthenticated(JZ)V
    .registers 4

    .line 319
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/SecureVault;->setUsbFunctionsAuthenticated(JZ)V

    return-void
.end method

.method public setupVaultProfileUser(Landroid/content/ComponentName;)V
    .registers 2

    .line 269
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->setupVaultProfileUser(Landroid/content/ComponentName;)V

    return-void
.end method

.method public setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V
    .registers 3

    .line 425
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V

    return-void
.end method

.method public shouldExcludeVaultProfile(I)Z
    .registers 2

    .line 481
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->shouldExcludeVaultProfile(I)Z

    move-result p0

    return p0
.end method

.method public startActivityAsVaultProfile(Ljava/lang/String;)V
    .registers 2

    .line 304
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->startActivityAsVaultProfile(Ljava/lang/String;)V

    return-void
.end method

.method public uninstallAppInVaultProfile(Ljava/lang/String;)V
    .registers 2

    .line 299
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->uninstallAppInVaultProfile(Ljava/lang/String;)V

    return-void
.end method

.method public uninstallAppsFromPrimaryProfile(Ljava/util/List;)V
    .registers 2

    .line 471
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService$1;->this$0:Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->-$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->uninstallAppsFromPrimaryProfile(Ljava/util/List;)V

    return-void
.end method
