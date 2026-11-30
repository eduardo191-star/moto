.class public Lcom/motorola/server/security/securevault/Authorizer;
.super Ljava/lang/Object;
.source "Authorizer.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Authorizer;->mContext:Landroid/content/Context;

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/security/securevault/Authorizer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 60
    invoke-static {p1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/security/securevault/Authorizer;->mUserManager:Landroid/os/UserManager;

    return-void
.end method

.method private callerHasPermission(Ljava/lang/String;)Z
    .registers 2

    .line 128
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Authorizer;->mContext:Landroid/content/Context;

    .line 129
    invoke-virtual {p0, p1}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private callerHasValidCertificate(Ljava/lang/String;)Z
    .registers 4

    .line 133
    iget-object v0, p0, Lcom/motorola/server/security/securevault/Authorizer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v1, "com.motorola.motosignature.app"

    invoke-virtual {v0, v1, p1}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_17

    iget-object p0, p0, Lcom/motorola/server/security/securevault/Authorizer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v0, "com.motorola.motosignature2.app"

    .line 135
    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method private isCallerAuthorized()Z
    .registers 2

    const/4 v0, 0x2

    .line 89
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/Authorizer;->isCallerAuthorized(I)Z

    move-result p0

    return p0
.end method

.method private isCallerAuthorized(I)Z
    .registers 7

    .line 93
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 94
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 96
    :try_start_8
    iget-object v3, p0, Lcom/motorola/server/security/securevault/Authorizer;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v3
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_33

    const/4 v4, 0x0

    if-nez v3, :cond_15

    .line 107
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    .line 100
    :cond_15
    :try_start_15
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/security/securevault/Authorizer;->isValidCallerMode(II)Z

    move-result p1
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_33

    if-nez p1, :cond_1f

    .line 107
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    .line 103
    :cond_1f
    :try_start_1f
    invoke-direct {p0, v3}, Lcom/motorola/server/security/securevault/Authorizer;->callerHasValidCertificate(Ljava/lang/String;)Z

    move-result p1
    :try_end_23
    .catchall {:try_start_1f .. :try_end_23} :catchall_33

    if-nez p1, :cond_29

    .line 107
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    :cond_29
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 109
    const-string p1, "com.motorola.permission.SECURE_VAULT"

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Authorizer;->callerHasPermission(Ljava/lang/String;)Z

    move-result p0

    return p0

    :catchall_33
    move-exception p0

    .line 107
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 108
    throw p0
.end method

.method private isPlatformSigned()Z
    .registers 5

    .line 140
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 141
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 143
    :try_start_8
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Authorizer;->mPackageManager:Landroid/content/pm/PackageManager;

    const/16 v3, 0x3e8

    invoke-virtual {p0, v0, v3}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_19

    if-nez p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    .line 145
    :goto_15
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_19
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 146
    throw p0
.end method

.method private isSystem()Z
    .registers 4

    .line 150
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    .line 151
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/16 v2, 0x3e8

    if-ne p0, v2, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    .line 155
    :goto_f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0
.end method

.method private isValidCallerMode(II)Z
    .registers 5

    .line 113
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p2

    .line 114
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Authorizer;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {p0, p2}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object p0

    if-eqz p1, :cond_28

    const/4 p2, 0x1

    if-eq p1, p2, :cond_23

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eq p1, v0, :cond_14

    return v1

    .line 121
    :cond_14
    invoke-virtual {p0}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result p1

    if-nez p1, :cond_22

    .line 122
    invoke-virtual {p0}, Landroid/content/pm/UserInfo;->isPrimary()Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_22

    :cond_21
    move p2, v1

    :cond_22
    :goto_22
    return p2

    .line 119
    :cond_23
    invoke-virtual {p0}, Landroid/content/pm/UserInfo;->isPrimary()Z

    move-result p0

    return p0

    .line 117
    :cond_28
    invoke-virtual {p0}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public checkCaller()V
    .registers 2

    .line 84
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/Authorizer;->isCallerAuthorized()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-direct {p0}, Lcom/motorola/server/security/securevault/Authorizer;->isPlatformSigned()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-direct {p0}, Lcom/motorola/server/security/securevault/Authorizer;->isSystem()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Authorizer;->isSecurityHub()Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_21

    .line 85
    :cond_19
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "Caller is not authorized to access Secure Vault API"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_21
    :goto_21
    return-void
.end method

.method public checkCallerApp(I)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Authorizer;->isCallerAuthorized(I)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 65
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Caller is not authorized to access Secure Vault API"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public checkCallerHasPermission(Ljava/lang/String;)V
    .registers 2

    .line 69
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Authorizer;->callerHasPermission(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 70
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Caller is not authorized to access Secure Vault API"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public checkCallerPlatformApp()V
    .registers 2

    .line 74
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/Authorizer;->isPlatformSigned()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 75
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "Caller is not authorized to access Secure Vault API"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public checkCallerSystem()V
    .registers 2

    .line 79
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/Authorizer;->isSystem()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 80
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "Caller is not authorized to access Secure Vault API"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isSecurityHub()Z
    .registers 2

    const/4 v0, 0x1

    .line 160
    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/Authorizer;->isSecurityHub(Z)Z

    move-result p0

    return p0
.end method

.method public isSecurityHub(Z)Z
    .registers 8

    .line 164
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 165
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 167
    :try_start_8
    iget-object v3, p0, Lcom/motorola/server/security/securevault/Authorizer;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v3
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_3c

    const/4 v4, 0x0

    if-nez v3, :cond_15

    .line 181
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    .line 171
    :cond_15
    :try_start_15
    const-string v5, "com.motorola.securityhub"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_3c

    if-nez v5, :cond_21

    .line 181
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    :cond_21
    const/4 v5, 0x1

    .line 174
    :try_start_22
    invoke-direct {p0, v5, v0}, Lcom/motorola/server/security/securevault/Authorizer;->isValidCallerMode(II)Z

    move-result v0
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_3c

    if-nez v0, :cond_2e

    if-eqz p1, :cond_2e

    .line 181
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    .line 177
    :cond_2e
    :try_start_2e
    invoke-direct {p0, v3}, Lcom/motorola/server/security/securevault/Authorizer;->callerHasValidCertificate(Ljava/lang/String;)Z

    move-result p0
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_3c

    if-nez p0, :cond_38

    .line 181
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    :cond_38
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v5

    :catchall_3c
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 182
    throw p0
.end method
