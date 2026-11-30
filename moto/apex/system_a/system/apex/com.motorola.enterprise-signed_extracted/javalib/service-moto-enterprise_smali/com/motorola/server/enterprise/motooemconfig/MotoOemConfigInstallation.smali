.class public Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;
.super Ljava/lang/Object;
.source "MotoOemConfigInstallation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MotoOemConfigInstallation"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDpms:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

.field private final mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$mhandlePackageAdded(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->handlePackageAdded(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandlePackageRemoved(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->handlePackageRemoved(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V
    .registers 6

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;-><init>(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 45
    iput-object p1, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mContext:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 47
    iput-object p3, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 48
    iput-object p4, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDpms:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    .line 49
    invoke-direct {p0}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->wireBroadcastReceiver()V

    return-void
.end method

.method private handlePackageAdded(Landroid/content/Intent;)V
    .registers 5

    .line 89
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 90
    const-string v1, "android.intent.extra.UID"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 91
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 92
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 94
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->isMotoOemConfigInstallation(Landroid/content/Intent;Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 95
    sget-object p1, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->TAG:Ljava/lang/String;

    const-string v0, "MotoOemConfig Installed"

    invoke-static {p1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object p1, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p1, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData(I)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMotoOemConfigInstalled:Z

    .line 98
    iget-object p0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, p1, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V

    :cond_2e
    return-void
.end method

.method private handlePackageRemoved(Landroid/content/Intent;)V
    .registers 8

    .line 103
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 104
    const-string v1, "android.intent.extra.UID"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 105
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 107
    iget-object v1, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData(I)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    .line 108
    iget-object v3, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLicensedPackageName:Ljava/lang/String;

    .line 111
    :try_start_17
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 113
    const-string v4, "com.motorola.oemconfig.rel"

    const-string v5, "com.motorola.oemconfig.demo"

    filled-new-array {v4, v5, v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 119
    invoke-interface {v4, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_67

    .line 122
    iget-boolean v4, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMotoOemConfigInstalled:Z

    if-eqz v4, :cond_3f

    .line 123
    iput-boolean v2, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMotoOemConfigInstalled:Z

    .line 124
    iget-object v2, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v2, v1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V

    goto :goto_3f

    :catch_3d
    move-exception p0

    goto :goto_60

    .line 127
    :cond_3f
    :goto_3f
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4e

    .line 128
    const-string p1, ""

    iput-object p1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLicensedPackageName:Ljava/lang/String;

    .line 129
    iget-object p1, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p1, v1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V

    .line 132
    :cond_4e
    iget-object p1, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getUserId()I

    move-result p1

    if-ne v0, p1, :cond_67

    .line 133
    iget-object p0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mMotoDpms:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->resetPolicies(I)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_5f} :catch_3d

    goto :goto_67

    .line 137
    :goto_60
    sget-object p1, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->TAG:Ljava/lang/String;

    const-string v0, "Error in get package name"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_67
    :goto_67
    return-void
.end method

.method private isMotoOemConfigInstallation(Landroid/content/Intent;Landroid/os/UserHandle;)Z
    .registers 5

    .line 142
    iget-object v0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p2

    .line 143
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const/4 v0, 0x0

    .line 149
    :try_start_c
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 150
    iget-object p0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0, p2, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->packageIsMotoOemConfig(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_1a} :catch_1b

    goto :goto_23

    :catch_1b
    move-exception p0

    .line 152
    sget-object p1, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->TAG:Ljava/lang/String;

    const-string p2, "Error in isMotoOemConfigInstallation"

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 155
    :goto_23
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_45

    .line 156
    sget-object p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PackageName: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " - isMotoOemConfig: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_45
    return v1
.end method

.method private wireBroadcastReceiver()V
    .registers 7

    .line 53
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 54
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 55
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 56
    const-string v0, "package"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    return-void
.end method
