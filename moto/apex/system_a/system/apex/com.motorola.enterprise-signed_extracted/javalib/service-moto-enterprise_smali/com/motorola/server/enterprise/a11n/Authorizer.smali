.class public Lcom/motorola/server/enterprise/a11n/Authorizer;
.super Ljava/lang/Object;
.source "Authorizer.java"


# static fields
.field static final LOG_TAG:Ljava/lang/String; = "Authorizer"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/UserManager;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mUserManager:Landroid/os/UserManager;

    .line 54
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private callingHasReadPermission()Z
    .registers 2

    .line 158
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    const-string v0, "com.motorola.permission.READ_MOTO_DEVICE_POLICY_STATE"

    .line 159
    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private getApplicationInfoAnyUser(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 4

    const/high16 p0, 0x400000

    .line 253
    :try_start_2
    invoke-virtual {p1, p2, p0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    .line 255
    sget-object p1, Lcom/motorola/server/enterprise/a11n/Authorizer;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getApplicationInfoAnyUser() - Package name not found: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isAppSignedWithBluetoothKey(Landroid/content/pm/PackageManager;I)Z
    .registers 3

    const/16 p0, 0x3ea

    .line 368
    invoke-virtual {p1, p2, p0}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isAppSignedWithPlatformKey(Landroid/content/pm/PackageManager;I)Z
    .registers 3

    const/16 p0, 0x3e8

    .line 364
    invoke-virtual {p1, p2, p0}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isCallerInPO(I)Z
    .registers 3

    .line 410
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_12

    .line 414
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p1

    invoke-virtual {p0}, Landroid/content/Context;->getUserId()I

    move-result p0

    if-ne p1, p0, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0
.end method

.method private isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 3

    .line 238
    const-string p0, "com.motorola.motosignature.app"

    invoke-virtual {p1, p0, p2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_13

    const-string p0, "com.motorola.motosignature2.app"

    .line 240
    invoke-virtual {p1, p0, p2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method private isMotoCommonApp(I)Z
    .registers 5

    .line 219
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 220
    iget-object v2, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 222
    :try_start_a
    invoke-virtual {p0, v2, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1e

    .line 223
    invoke-direct {p0, v2, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_1c

    if-nez p0, :cond_17

    goto :goto_1e

    .line 225
    :cond_17
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_1c
    move-exception p0

    goto :goto_23

    :cond_1e
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_23
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 226
    throw p0
.end method

.method private isSystemAppOrMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 6

    .line 195
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getApplicationInfoAnyUser(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 201
    :cond_8
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v2, 0x1

    and-int/2addr v0, v2

    if-lez v0, :cond_f

    return v2

    .line 205
    :cond_f
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    return v2

    :cond_16
    return v1
.end method


# virtual methods
.method public callingHasEventInjectionPermission()Z
    .registers 2

    .line 163
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    const-string v0, "com.motorola.permission.EVENT_INJECTION_SERVICE"

    .line 164
    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method public callingIsSystem(I)Z
    .registers 2

    .line 0
    const/16 p0, 0x3e8

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method public checkCallerInMinimumManagedMode(I)V
    .registers 6

    .line 68
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 70
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    const/4 v3, 0x1

    if-eq p1, v3, :cond_1c

    const/4 v3, 0x2

    if-eq p1, v3, :cond_26

    const/4 v3, 0x3

    if-ne p1, v3, :cond_12

    goto :goto_30

    .line 81
    :cond_12
    :try_start_12
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid managed mode to check."

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_1a
    move-exception p0

    goto :goto_54

    .line 74
    :cond_1c
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInPO(I)Z

    move-result v3
    :try_end_20
    .catchall {:try_start_12 .. :try_end_20} :catchall_1a

    if-eqz v3, :cond_26

    .line 84
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 76
    :cond_26
    :try_start_26
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v3
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_1a

    if-eqz v3, :cond_30

    .line 84
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 78
    :cond_30
    :goto_30
    :try_start_30
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInDO(I)Z

    move-result p0
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_1a

    if-eqz p0, :cond_3a

    .line 84
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :cond_3a
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 86
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Device is not under minimum managed mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 84
    :goto_54
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 85
    throw p0
.end method

.method public checkCallingGet()V
    .registers 5

    .line 127
    invoke-direct {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 131
    :cond_7
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 132
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingIsSystem(I)Z

    move-result v1

    if-eqz v1, :cond_12

    return-void

    .line 136
    :cond_12
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->NONE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-eq v1, v2, :cond_1b

    return-void

    .line 140
    :cond_1b
    iget-object v1, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 141
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isAppSignedWithPlatformKey(Landroid/content/pm/PackageManager;I)Z

    move-result v2

    .line 142
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isAppSignedWithBluetoothKey(Landroid/content/pm/PackageManager;I)Z

    move-result v3

    if-nez v2, :cond_47

    if-eqz v3, :cond_2e

    goto :goto_47

    .line 147
    :cond_2e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 148
    invoke-virtual {p0, v1, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;

    .line 149
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 150
    invoke-direct {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingHasReadPermission()Z

    move-result p0

    if-eqz p0, :cond_3f

    return-void

    .line 154
    :cond_3f
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "Caller is not authorized to access MotoDPMS"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_47
    :goto_47
    return-void
.end method

.method public checkEnterpriseAdapterApp(I)V
    .registers 2

    .line 471
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isEnterpriseAdapterApp(I)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 472
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Not Enterprise Adapter app"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public checkMotoCommonApp(I)V
    .registers 2

    .line 484
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isMotoCommonApp(I)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 485
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Caller is not authorized to access MotoDPMS"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
    .registers 6

    .line 100
    invoke-direct {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_9

    .line 101
    sget-object p0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->NONE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    return-object p0

    .line 104
    :cond_9
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 105
    sget-object v1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->NONE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 107
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 109
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInDO(I)Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 110
    sget-object v1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    goto :goto_2f

    .line 111
    :cond_1c
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInPO(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 112
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result p0

    if-eqz p0, :cond_2c

    sget-object p0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->COPE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    :goto_2a
    move-object v1, p0

    goto :goto_2f

    :cond_2c
    sget-object p0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    goto :goto_2a

    .line 115
    :cond_2f
    :goto_2f
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v1
.end method

.method public getManagedModeAwareContext()Landroid/content/Context;
    .registers 2

    .line 323
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_7

    goto :goto_9

    .line 324
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    :goto_9
    return-object v0
.end method

.method public getManagedProfileContext()Landroid/content/Context;
    .registers 3

    .line 308
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 310
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    return-object p0

    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method public getManagedUserHandle()Landroid/os/UserHandle;
    .registers 5

    .line 342
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 343
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v2

    .line 344
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {p0, v2}, Landroid/os/UserManager;->getProfiles(I)Ljava/util/List;

    move-result-object p0

    .line 347
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/UserInfo;

    .line 348
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v3

    if-eqz v3, :cond_12

    .line 349
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_2a

    :cond_29
    const/4 p0, 0x0

    .line 354
    :goto_2a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0
.end method

.method public getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;
    .registers 3

    .line 267
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasProfileOwner()Z
    .registers 5

    .line 490
    invoke-direct {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 495
    :cond_8
    :try_start_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getProfileOwner()Landroid/content/ComponentName;

    move-result-object p0
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_e} :catch_12

    if-eqz p0, :cond_11

    const/4 v1, 0x1

    :cond_11
    return v1

    :catch_12
    move-exception p0

    .line 497
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_31

    .line 498
    sget-object v0, Lcom/motorola/server/enterprise/a11n/Authorizer;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hasProfileOwner error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_31
    return v1
.end method

.method public isAndroidEnterpriseProfileOwner()Z
    .registers 2

    .line 505
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_f

    .line 506
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasProfileOwner()Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    return p0
.end method

.method public isByod()Z
    .registers 2

    .line 518
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isAndroidEnterpriseProfileOwner()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method public isCallerInDO(I)Z
    .registers 4

    .line 443
    invoke-direct {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 448
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDeviceOwnerUserId()I

    move-result p0

    .line 449
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p1

    if-ne p1, p0, :cond_15

    const/4 v1, 0x1

    :cond_15
    return v1
.end method

.method public isCope()Z
    .registers 2

    .line 510
    invoke-direct {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 514
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result p0

    return p0
.end method

.method public isDO()Z
    .registers 4

    .line 522
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 524
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 526
    :try_start_8
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInDO(I)Z

    move-result p0
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_10

    .line 528
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_10
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 529
    throw p0
.end method

.method public isDeviceInPO()Z
    .registers 1

    .line 333
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method public isEnterpriseAdapterApp(I)Z
    .registers 4

    .line 477
    iget-object v0, p0, Lcom/motorola/server/enterprise/a11n/Authorizer;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 478
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;

    move-result-object p1

    .line 479
    const-string v1, "com.motorola.enterprise.adapter.service"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 480
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method public isUidInManagedContext(I)Z
    .registers 4

    .line 429
    invoke-direct {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 433
    :cond_8
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInDO(I)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInPO(I)Z

    move-result p0

    if-eqz p0, :cond_15

    :cond_14
    const/4 v1, 0x1

    :cond_15
    return v1
.end method

.method public packageIsMotoOemConfig(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 4

    if-eqz p2, :cond_17

    .line 454
    const-string v0, "com.motorola.oemconfig.rel"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "com.motorola.oemconfig.demo"

    .line 455
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 457
    :cond_12
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isSystemAppOrMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method
