.class Lcom/motorola/server/security/securevault/UsbPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "UsbPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$J3mIYohbFuc4UEb6GJAuhYAfPv8(Lcom/motorola/server/security/securevault/UsbPolicy;JZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/UsbPolicy;->lambda$setUsbFunctionsAuthenticated$3(JZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y2xqJVR9mRR16qgXKvxSRRL7fao(Lcom/motorola/server/security/securevault/UsbPolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->lambda$isSecureVaultFileTransferSupported$2()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$j1nYfdd406mYth94LZOKrHYWbGE(Lcom/motorola/server/security/securevault/UsbPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/UsbPolicy;->lambda$setUsbFileTransferEnabled$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$jpDoqXFFqaPL6ElrMLnrrsT1YY4(Lcom/motorola/server/security/securevault/UsbPolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->lambda$isUsbFileTransferEnabled$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sLxgFiv0QOZZHRyGoeNNTG9toxw(Lcom/motorola/server/security/securevault/UsbPolicy;JZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/UsbPolicy;->lambda$setUsbFunctionsAuthenticated$4(JZ)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private askProfileAuthentication(Ljava/lang/Runnable;)V
    .registers 7

    .line 130
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_15

    .line 132
    const-string p1, "No vault profile user"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 135
    :cond_15
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->buildVaultBiometricPrompt()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object v1

    if-nez v1, :cond_21

    .line 137
    const-string p1, "Cannot authentication create prompt"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 140
    :cond_21
    new-instance v2, Landroid/os/CancellationSignal;

    invoke-direct {v2}, Landroid/os/CancellationSignal;-><init>()V

    .line 141
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Lcom/motorola/server/security/securevault/UsbPolicy$1;

    invoke-direct {v4, p0, p1}, Lcom/motorola/server/security/securevault/UsbPolicy$1;-><init>(Lcom/motorola/server/security/securevault/UsbPolicy;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/hardware/biometrics/BiometricPrompt;->authenticateUser(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;I)V

    return-void
.end method

.method private buildVaultBiometricPrompt()Landroid/hardware/biometrics/BiometricPrompt;
    .registers 5

    .line 163
    const-string v0, "prompt_title_vault"

    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 164
    const-string v1, "prompt_subtitle_vault"

    invoke-static {v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 165
    const-string v2, "prompt_description_vault"

    invoke-static {v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_42

    if-eqz v1, :cond_42

    if-eqz v2, :cond_42

    .line 167
    new-instance v3, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v3, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    .line 168
    invoke-virtual {v3, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p0

    .line 169
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p0

    .line 170
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setDescription(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p0

    const v0, 0x800f

    .line 171
    invoke-virtual {p0, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setAllowedAuthenticators(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p0

    const/4 v0, 0x0

    .line 172
    invoke-virtual {p0, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setConfirmationRequired(Z)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p0

    .line 173
    invoke-virtual {p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object p0

    return-object p0

    :cond_42
    const/4 p0, 0x0

    return-object p0
.end method

.method private disableSecureVaultUsbFunction()V
    .registers 6

    .line 90
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 91
    invoke-virtual {v0}, Landroid/hardware/usb/UsbManager;->getCurrentFunctions()J

    move-result-wide v1

    const-string v3, "FUNCTION_SECUREVAULT"

    invoke-direct {p0, v3}, Lcom/motorola/server/security/securevault/UsbPolicy;->getUsbFunctionFieldValue(Ljava/lang/String;)J

    move-result-wide v3

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-eqz p0, :cond_1e

    .line 92
    invoke-virtual {v0, v3, v4}, Landroid/hardware/usb/UsbManager;->setCurrentFunctions(J)V

    :cond_1e
    return-void
.end method

.method private getUsbFunctionFieldValue(Ljava/lang/String;)J
    .registers 2

    .line 202
    :try_start_0
    const-class p0, Landroid/hardware/usb/UsbManager;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide p0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    return-wide p0

    :catch_c
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private invokeUnderProfileAuthentication(Ljava/lang/Runnable;)V
    .registers 3

    .line 108
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->isProfileAuthenticated()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 109
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_d

    .line 111
    :cond_a
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/UsbPolicy;->askProfileAuthentication(Ljava/lang/Runnable;)V

    :goto_d
    return-void
.end method

.method private isProfileAuthenticated()Z
    .registers 5

    .line 116
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_15

    .line 118
    const-string v0, "No vault profile user"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return v1

    .line 121
    :cond_15
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getKeyguardManager()Landroid/app/KeyguardManager;

    move-result-object v2

    if-eqz v2, :cond_2d

    .line 122
    invoke-virtual {v2, v0}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result v3

    if-nez v3, :cond_26

    goto :goto_2d

    .line 126
    :cond_26
    invoke-virtual {v2, v0}, Landroid/app/KeyguardManager;->isDeviceLocked(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 123
    :cond_2d
    :goto_2d
    const-string v0, "User has no credential"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return v1
.end method

.method private synthetic lambda$isSecureVaultFileTransferSupported$2()Ljava/lang/Boolean;
    .registers 4

    .line 67
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    .line 68
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    if-nez v2, :cond_41

    if-ltz v0, :cond_41

    .line 69
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getKeyguardManager()Landroid/app/KeyguardManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/UserManager;->isUserUnlocked(I)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 70
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result p0

    if-lez p0, :cond_41

    const/4 v1, 0x1

    .line 68
    :cond_41
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isUsbFileTransferEnabled$1()Ljava/lang/Boolean;
    .registers 2

    .line 58
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result p0

    if-lez p0, :cond_11

    const/4 p0, 0x1

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setUsbFileTransferEnabled$0(Z)V
    .registers 3

    if-nez p1, :cond_5

    .line 48
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->disableSecureVaultUsbFunction()V

    .line 50
    :cond_5
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(II)Z

    return-void
.end method

.method private synthetic lambda$setUsbFunctionsAuthenticated$3(JZ)V
    .registers 5

    .line 80
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/hardware/usb/UsbManager;->setCurrentFunctions(J)V

    if-eqz p3, :cond_12

    .line 82
    const-string p1, "secure_vault_usb_toast"

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/UsbPolicy;->showToast(Ljava/lang/String;)V

    .line 84
    :cond_12
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->sendUsbBroadcast()V

    return-void
.end method

.method private synthetic lambda$setUsbFunctionsAuthenticated$4(JZ)V
    .registers 5

    .line 79
    new-instance v0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/server/security/securevault/UsbPolicy;JZ)V

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/UsbPolicy;->invokeUnderProfileAuthentication(Ljava/lang/Runnable;)V

    return-void
.end method

.method private sendUsbBroadcast()V
    .registers 6

    .line 97
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.motorola.securevault.action.ACTION_SECURE_VAULT_USB_ACTIVE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 98
    const-string v1, "com.motorola.securevault"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 99
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    const-string v4, "com.motorola.permission.SECURE_VAULT"

    invoke-virtual {v1, v0, v3, v4}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v1

    if-gez v1, :cond_2d

    return-void

    .line 104
    :cond_2d
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v4}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .registers 4

    .line 180
    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 184
    :cond_7
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/motorola/server/security/securevault/UsbPolicy$2;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/security/securevault/UsbPolicy$2;-><init>(Lcom/motorola/server/security/securevault/UsbPolicy;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public isSecureVaultFileTransferSupported()Z
    .registers 2

    .line 63
    const-string v0, "isSecureVaultFileTransferSupported"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerPlatformApp()V

    .line 66
    new-instance v0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/UsbPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public isUsbFileTransferEnabled()Z
    .registers 3

    .line 55
    const-string v0, "isUsbFileTransferEnabled"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 56
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 57
    new-instance v0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/UsbPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method protected onProfileRemoved()V
    .registers 1

    .line 40
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->disableSecureVaultUsbFunction()V

    return-void
.end method

.method public setUsbFileTransferEnabled(Z)V
    .registers 4

    .line 44
    const-string v0, "setUsbFileTransferEnabled"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 46
    new-instance v0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/security/securevault/UsbPolicy;Z)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public setUsbFunctionsAuthenticated(JZ)V
    .registers 5

    .line 75
    const-string v0, "setUsbFunctionsAuthenticated"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerPlatformApp()V

    .line 78
    new-instance v0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/UsbPolicy;JZ)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method
