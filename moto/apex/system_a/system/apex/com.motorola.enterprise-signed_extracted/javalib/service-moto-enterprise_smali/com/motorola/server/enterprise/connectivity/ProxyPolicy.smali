.class public Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;
.super Ljava/lang/Object;
.source "ProxyPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ProxyPolicy"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private mIsDeviceManaged:Z

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mProxyPackages:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/controller/MotoProxyController;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mContext:Landroid/content/Context;

    .line 44
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 45
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 47
    invoke-static {p1}, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils;->getPackageList(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mProxyPackages:Ljava/util/List;

    .line 49
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 51
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->setIsDeviceManaged()V

    return-void
.end method

.method private getConnectivityManager()Landroid/net/ConnectivityManager;
    .registers 2

    .line 175
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mContext:Landroid/content/Context;

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    return-object p0
.end method

.method private getDeviceOwnerUid()I
    .registers 6

    .line 141
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    return v1

    .line 145
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 148
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 151
    :try_start_16
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v2

    .line 152
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Device owner is package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " uid: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_39} :catch_3a

    return v2

    :catch_3a
    move-exception v0

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getDeviceOwnerUid - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->logIfDebuggable(Ljava/lang/String;)V

    :cond_4f
    return v1
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 170
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 171
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private setIsDeviceManaged()V
    .registers 3

    .line 55
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 56
    iput-boolean v1, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mIsDeviceManaged:Z

    goto :goto_1d

    .line 58
    :cond_a
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isDeviceManaged()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 59
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_1b

    :cond_1a
    const/4 v1, 0x1

    :cond_1b
    iput-boolean v1, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mIsDeviceManaged:Z

    :goto_1d
    return-void
.end method


# virtual methods
.method public getGlobalProxyType(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I
    .registers 4

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getGlobalProxyType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 118
    iget p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    return p0
.end method

.method public isProtectedPackage(Ljava/lang/String;)Z
    .registers 3

    .line 122
    iget-boolean v0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mIsDeviceManaged:Z

    if-eqz v0, :cond_b

    .line 123
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mProxyPackages:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public refresh()V
    .registers 3

    .line 129
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 133
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isDeviceManaged()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 134
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_1a

    :cond_18
    const/4 v0, 0x0

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 v0, 0x1

    :goto_1b
    iput-boolean v0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mIsDeviceManaged:Z

    .line 135
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->getDeviceOwnerUid()I

    move-result v0

    .line 136
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->setDeviceOwnerUid(I)V

    .line 137
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->refreshRedirectionRules()V

    return-void
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 163
    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    if-eqz p1, :cond_c

    .line 164
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->getConnectivityManager()Landroid/net/ConnectivityManager;

    move-result-object p0

    const/4 p1, 0x0

    .line 165
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->setGlobalProxy(Landroid/net/ProxyInfo;)V

    :cond_c
    return-void
.end method

.method public setGlobalProxy(ILjava/lang/String;ILjava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGlobalProxy: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 78
    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    if-ne v0, p1, :cond_46

    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    if-ne v0, p3, :cond_46

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    .line 80
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPacUrl:Ljava/lang/String;

    .line 81
    invoke-virtual {v0, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 82
    const-string p1, "New configuration is equal to saved configuration"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    :cond_46
    const/4 v0, 0x1

    if-ne p1, v0, :cond_54

    if-ltz p3, :cond_4c

    goto :goto_54

    .line 87
    :cond_4c
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "setGlobalProxy: Invalid value passed"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 90
    :cond_54
    :goto_54
    iput p1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    .line 91
    const-string p1, ""

    if-nez p2, :cond_5b

    move-object p2, p1

    :cond_5b
    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    .line 92
    iput p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    if-nez p4, :cond_62

    move-object p4, p1

    .line 93
    :cond_62
    iput-object p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPacUrl:Ljava/lang/String;

    .line 95
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 96
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->getConnectivityManager()Landroid/net/ConnectivityManager;

    move-result-object p3

    .line 97
    iget p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    if-eqz p4, :cond_90

    if-eq p4, v0, :cond_84

    const/4 v0, 0x2

    if-eq p4, v0, :cond_76

    goto :goto_94

    .line 107
    :cond_76
    iget-object p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPacUrl:Ljava/lang/String;

    .line 108
    invoke-static {p4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    .line 107
    invoke-static {p4}, Landroid/net/ProxyInfo;->buildPacProxy(Landroid/net/Uri;)Landroid/net/ProxyInfo;

    move-result-object p4

    .line 109
    invoke-virtual {p3, p4}, Landroid/net/ConnectivityManager;->setGlobalProxy(Landroid/net/ProxyInfo;)V

    goto :goto_94

    .line 102
    :cond_84
    iget-object p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    invoke-static {p4, v0}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;I)Landroid/net/ProxyInfo;

    move-result-object p4

    .line 104
    invoke-virtual {p3, p4}, Landroid/net/ConnectivityManager;->setGlobalProxy(Landroid/net/ProxyInfo;)V

    goto :goto_94

    :cond_90
    const/4 p4, 0x0

    .line 99
    invoke-virtual {p3, p4}, Landroid/net/ConnectivityManager;->setGlobalProxy(Landroid/net/ProxyInfo;)V

    .line 112
    :goto_94
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 113
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {p0, p5}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->update(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public start(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 68
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->getDeviceOwnerUid()I

    move-result v0

    .line 69
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->setDeviceOwnerUid(I)V

    .line 70
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->start(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method
