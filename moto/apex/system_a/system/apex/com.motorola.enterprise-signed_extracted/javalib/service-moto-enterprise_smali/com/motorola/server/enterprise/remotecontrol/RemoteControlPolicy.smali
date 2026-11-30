.class public Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;
.super Ljava/lang/Object;
.source "RemoteControlPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RemoteControlPolicy"


# instance fields
.field private mAppOpsManager:Landroid/app/AppOpsManager;

.field private mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mEventInjectionManager:Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

.field private mPackageManager:Landroid/content/pm/PackageManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mContext:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 43
    const-string p2, "appops"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AppOpsManager;

    iput-object p2, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 44
    new-instance p2, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mEventInjectionManager:Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    return-void
.end method

.method private checkCallerPackageName([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 308
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, p0, :cond_12

    aget-object v2, p1, v1

    .line 309
    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_12
    return v0
.end method

.method private enforceRemoteControl(ZLjava/lang/String;Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 12

    .line 139
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 143
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    .line 145
    :try_start_9
    invoke-virtual {v2, p2, v3}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v2
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_d} :catch_f

    const/4 v4, 0x1

    goto :goto_2c

    :catch_f
    move-exception v2

    .line 148
    sget-object v4, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Package not found. "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v3

    move v4, v2

    .line 152
    :goto_2c
    invoke-virtual {p0, p4}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    if-eqz v4, :cond_67

    .line 155
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getEventInjectionManager()Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    move-result-object v4

    invoke-virtual {v4, p3, p2}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->checkCert(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_67

    if-eqz p1, :cond_67

    .line 156
    iget-object p1, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    const/16 p3, 0x2e

    .line 157
    invoke-virtual {p1, p3, v2, p2}, Landroid/app/AppOpsManager;->noteOpNoThrow(IILjava/lang/String;)I

    move-result p1

    iput p1, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreviousProjectMediaState:I

    .line 159
    iget-object p0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-virtual {p0, p3, v2, p2, v3}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    .line 161
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget p2, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreviousProjectMediaState:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " state was stored to reset when disallowing Remote Control.\nCurrent state was set to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    :cond_67
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private getEventInjectionManager()Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;
    .registers 2

    .line 337
    iget-object v0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 339
    new-instance p0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;-><init>(Landroid/content/Context;)V

    return-object p0

    .line 341
    :cond_e
    iget-object p0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mEventInjectionManager:Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    return-object p0
.end method

.method private getPackageManager()Landroid/content/pm/PackageManager;
    .registers 2

    .line 345
    iget-object v0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 347
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    return-object p0

    .line 349
    :cond_d
    iget-object p0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method private getPolicyUserId()I
    .registers 2

    .line 328
    iget-object v0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getUserId()I

    move-result v0

    .line 329
    iget-object p0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_12

    .line 331
    invoke-virtual {p0}, Landroid/content/Context;->getUserId()I

    move-result v0

    :cond_12
    return v0
.end method

.method private isCallingUserSameAsPolicy()Z
    .registers 2

    .line 324
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->isCallingUserSameAsPolicy(I)Z

    move-result p0

    return p0
.end method

.method private isCallingUserSameAsPolicy(I)Z
    .registers 4

    .line 317
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 318
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getPolicyUserId()I

    move-result p0

    .line 319
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-ne p0, p1, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method


# virtual methods
.method public injectKeyEvent(IILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 12

    .line 171
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_27

    .line 172
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "injectKeyEvent("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_27
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->isCallingUserSameAsPolicy()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_36

    .line 176
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Not allowed to remote control in this context"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 180
    :cond_36
    iget-boolean v0, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    if-eqz v0, :cond_8e

    .line 182
    iget-object v0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingHasEventInjectionPermission()Z

    move-result v5

    if-nez v5, :cond_6c

    .line 185
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_64

    .line 187
    array-length v2, v0

    if-nez v2, :cond_54

    goto :goto_64

    .line 191
    :cond_54
    iget-object v2, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-direct {p0, v0, v2}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->checkCallerPackageName([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6c

    .line 192
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Caller is not allowed to inject events."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 188
    :cond_64
    :goto_64
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Caller is empty."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 197
    :cond_6c
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remote Control allowed. Injecting event."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 202
    :try_start_77
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getEventInjectionManager()Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    move-result-object v2

    iget-object v6, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    iget-object v7, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    move v3, p1

    move v4, p2

    invoke-virtual/range {v2 .. v7}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->injectKeyEvent(IIZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_85
    .catchall {:try_start_77 .. :try_end_85} :catchall_89

    .line 206
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_89
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 207
    throw p0

    .line 210
    :cond_8e
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Remote Control set to disallow. Event not injected."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public injectKeyInput(Landroid/view/KeyEvent;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 7

    .line 217
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 218
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "injectKeyInput"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    :cond_b
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->isCallingUserSameAsPolicy()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1a

    .line 222
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Not allowed to remote control in this context"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 226
    :cond_1a
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    if-eqz v0, :cond_70

    .line 227
    iget-object v0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingHasEventInjectionPermission()Z

    move-result v0

    if-nez v0, :cond_50

    .line 230
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_48

    .line 232
    array-length v3, v2

    if-nez v3, :cond_38

    goto :goto_48

    .line 236
    :cond_38
    iget-object v3, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-direct {p0, v2, v3}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->checkCallerPackageName([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_50

    .line 237
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Caller is not allowed to inject events."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 233
    :cond_48
    :goto_48
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Caller is empty."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 242
    :cond_50
    sget-object v1, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Remote Control allowed. Injecting event."

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 247
    :try_start_5b
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getEventInjectionManager()Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    move-result-object p0

    iget-object v3, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    iget-object p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v3, p2}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->injectKeyInput(Landroid/view/KeyEvent;ZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_67
    .catchall {:try_start_5b .. :try_end_67} :catchall_6b

    .line 251
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_6b
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 252
    throw p0

    .line 255
    :cond_70
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Remote Control set to disallow. Event not injected."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public injectKeyMotion(Landroid/view/MotionEvent;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 7

    .line 262
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1f

    .line 263
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "injectKeyMotion("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    :cond_1f
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->isCallingUserSameAsPolicy()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2e

    .line 267
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Not allowed to remote control in this context."

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 271
    :cond_2e
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    if-eqz v0, :cond_84

    .line 273
    iget-object v0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingHasEventInjectionPermission()Z

    move-result v0

    if-nez v0, :cond_64

    .line 276
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5c

    .line 278
    array-length v3, v2

    if-nez v3, :cond_4c

    goto :goto_5c

    .line 282
    :cond_4c
    iget-object v3, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-direct {p0, v2, v3}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->checkCallerPackageName([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_64

    .line 283
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Caller is not allowed to inject events."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 279
    :cond_5c
    :goto_5c
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Caller is empty."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 288
    :cond_64
    sget-object v1, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Remote Control allowed. Injecting event."

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 293
    :try_start_6f
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getEventInjectionManager()Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    move-result-object p0

    iget-object v3, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    iget-object p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v3, p2}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->injectKeyMotion(Landroid/view/MotionEvent;ZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_7b
    .catchall {:try_start_6f .. :try_end_7b} :catchall_7f

    .line 297
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_7f
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 298
    throw p0

    .line 301
    :cond_84
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Remote Control set to disallow. Event not injected."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public reapplyPolicy(Landroid/content/Intent;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 6

    .line 114
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_12

    :catch_9
    move-exception v0

    .line 116
    sget-object v1, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error in reapplyPolicy"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 119
    :goto_12
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_23

    .line 121
    const-string v2, "android.intent.extra.UID"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 123
    :cond_23
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->isCallingUserSameAsPolicy(I)Z

    move-result p1

    if-nez p1, :cond_31

    .line 124
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Not allowed to remote control in this context"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 128
    :cond_31
    iget-object p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    iget-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    if-eqz p1, :cond_44

    .line 130
    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    iget-object v1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->enforceRemoteControl(ZLjava/lang/String;Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    :cond_44
    return-void
.end method

.method public remoteControlServiceBindCheck(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 7

    .line 72
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->isCallingUserSameAsPolicy()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 73
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Bind refused: Not allowed to remote control in this context"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 77
    :cond_f
    iget-object v0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingHasEventInjectionPermission()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 78
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 79
    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 80
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getEventInjectionManager()Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;

    move-result-object p0

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    iget-object p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    invoke-virtual {p0, v0, p2}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->checkCert(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 82
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-nez p1, :cond_39

    .line 84
    sget-object p2, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Bind refused: Binding app is not allowed to inject events."

    invoke-static {p2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_39
    if-nez p0, :cond_42

    .line 87
    sget-object p2, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Bind refused: Certificate does not match."

    invoke-static {p2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    if-eqz p1, :cond_47

    if-eqz p0, :cond_47

    const/4 v1, 0x1

    :cond_47
    return v1

    .line 91
    :cond_48
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Bind refused: Caller is not allowed to call Remote Control API."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 97
    iget-boolean v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    if-eqz v0, :cond_3d

    .line 99
    :try_start_4
    invoke-direct {p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v0

    .line 101
    iget-object p0, p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreviousProjectMediaState:I

    const/16 v2, 0x2e

    invoke-virtual {p0, v2, v0, v1, p1}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    .line 103
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Restored previous Media Projection permission state."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_21} :catch_22

    goto :goto_3d

    :catch_22
    move-exception p0

    .line 105
    sget-object p1, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " package not found. Ignoring restoration of previous Media Projection permission state."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3d
    :goto_3d
    return-void
.end method

.method public setRemoteControl(ZLjava/lang/String;Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 50
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2d

    .line 51
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRemoteControl("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    :cond_2d
    iget-boolean v0, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    if-ne v0, p1, :cond_49

    iget-object v0, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    .line 56
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    .line 57
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 58
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "No changes in the settings, nothing has to be done. Returning."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 62
    :cond_49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->enforceRemoteControl(ZLjava/lang/String;Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 64
    iput-boolean p1, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    .line 65
    iput-object p2, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    .line 66
    iput-object p3, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    return-void
.end method
