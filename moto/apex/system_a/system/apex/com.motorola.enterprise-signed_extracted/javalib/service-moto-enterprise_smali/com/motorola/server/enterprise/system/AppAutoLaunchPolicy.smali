.class public Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;
.super Ljava/lang/Object;
.source "AppAutoLaunchPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppAutoLaunchPolicy"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private receiverEnabled:Z


# direct methods
.method static bridge synthetic -$$Nest$mlaunchApps(Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launchApps(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smslogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 5

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;-><init>(Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 48
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    .line 49
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 50
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 51
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->registerReceiverIfEnforced()V

    return-void
.end method

.method private enforce(Landroid/os/Bundle;)V
    .registers 8

    .line 113
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 114
    const-string v1, "appAutoLaunchPrimaryList"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 115
    const-string v2, "appAutoLaunchWorkList"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 116
    const-string v2, ""

    if-nez v1, :cond_17

    move-object v1, v2

    :cond_17
    if-nez p1, :cond_1a

    move-object p1, v2

    .line 120
    :cond_1a
    invoke-static {v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringWithBracketsToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 121
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringWithBracketsToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 123
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchPrimaryList()Ljava/lang/String;

    move-result-object v4

    .line 122
    invoke-static {v4}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringWithBracketsToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 125
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchWorkList()Ljava/lang/String;

    move-result-object v5

    .line 124
    invoke-static {v5}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringWithBracketsToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 127
    invoke-static {v2, v4}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 128
    invoke-static {v3, v5}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 130
    const-string p0, "lists are equal, no changes"

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 135
    :cond_44
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAppAutoLaunchPrimaryList(Ljava/lang/String;)V

    .line 136
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAppAutoLaunchWorkList(Ljava/lang/String;)V

    .line 139
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 142
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->registerReceiver()V

    .line 145
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launchApps()V

    return-void
.end method

.method private extractPackageName(Landroid/content/Intent;)Ljava/lang/String;
    .registers 3

    .line 235
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_12

    :catch_9
    move-exception p0

    .line 237
    sget-object p1, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->TAG:Ljava/lang/String;

    const-string v0, "Error in extract PackageName"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    :goto_12
    return-object p0
.end method

.method private launch(Ljava/lang/String;Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 9

    .line 243
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 244
    aget-object v0, p1, v0

    .line 246
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_14

    return-void

    :cond_14
    const/high16 v2, 0x10000000

    .line 250
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 251
    array-length v3, p1

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3f

    const/4 v3, 0x1

    .line 252
    aget-object p1, p1, v3

    .line 253
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 254
    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, v0, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 255
    invoke-virtual {v3, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 256
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/high16 p2, 0x20000

    invoke-virtual {p1, v3, p2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p1

    if-eqz p1, :cond_3f

    move-object v1, v3

    .line 262
    :cond_3f
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v1, p3}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private launchApps()V
    .registers 2

    const/4 v0, 0x0

    .line 159
    invoke-direct {p0, v0, v0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launchApps(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method private launchApps(Landroid/content/Intent;)V
    .registers 5

    .line 164
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 165
    const-string v1, "android.intent.extra.UID"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 166
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 167
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->extractPackageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    .line 168
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launchApps(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method private launchApps(Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 11

    .line 173
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 174
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchPrimaryList()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringWithBracketsToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 175
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchWorkList()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringWithBracketsToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 178
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v2

    const-string v3, "Could not launch apps in work profile"

    if-nez v2, :cond_28

    iget-object v2, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isDO()Z

    move-result v2

    if-eqz v2, :cond_67

    .line 179
    :cond_28
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    if-nez p1, :cond_3b

    if-nez p2, :cond_3b

    .line 183
    :try_start_30
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    sget-object v6, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-direct {p0, v1, v2, v6}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launchApps(Ljava/util/List;Landroid/content/Context;Landroid/os/UserHandle;)V

    goto :goto_5d

    :catchall_38
    move-exception p0

    goto/16 :goto_c5

    .line 185
    :cond_3b
    sget-object v2, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    if-ne p2, v2, :cond_5d

    .line 186
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_43
    :goto_43
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 187
    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_43

    .line 188
    iget-object v6, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    sget-object v7, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-direct {p0, v2, v6, v7}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launch(Ljava/lang/String;Landroid/content/Context;Landroid/os/UserHandle;)V
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_5c} :catch_61
    .catchall {:try_start_30 .. :try_end_5c} :catchall_38

    goto :goto_43

    .line 195
    :cond_5d
    :goto_5d
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_67

    .line 193
    :catch_61
    :try_start_61
    sget-object v1, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->TAG:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_66
    .catchall {:try_start_61 .. :try_end_66} :catchall_38

    goto :goto_5d

    .line 200
    :cond_67
    :goto_67
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v1

    if-nez v1, :cond_77

    iget-object v1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isByod()Z

    move-result v1

    if-eqz v1, :cond_c0

    .line 201
    :cond_77
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 203
    :try_start_7b
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    .line 204
    iget-object v5, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v5

    if-eqz v4, :cond_b6

    if-nez v5, :cond_8c

    goto :goto_b6

    :cond_8c
    if-nez p1, :cond_96

    if-nez p2, :cond_96

    .line 209
    invoke-direct {p0, v0, v4, v5}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launchApps(Ljava/util/List;Landroid/content/Context;Landroid/os/UserHandle;)V

    goto :goto_b2

    :catchall_94
    move-exception p0

    goto :goto_c1

    :cond_96
    if-ne p2, v5, :cond_b2

    .line 212
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9c
    :goto_9c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 213
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_9c

    .line 214
    invoke-direct {p0, v0, v4, v5}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launch(Ljava/lang/String;Landroid/content/Context;Landroid/os/UserHandle;)V
    :try_end_b1
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_b1} :catch_ba
    .catchall {:try_start_7b .. :try_end_b1} :catchall_94

    goto :goto_9c

    .line 221
    :cond_b2
    :goto_b2
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_c0

    :cond_b6
    :goto_b6
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 219
    :catch_ba
    :try_start_ba
    sget-object p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->TAG:Ljava/lang/String;

    invoke-static {p0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_bf
    .catchall {:try_start_ba .. :try_end_bf} :catchall_94

    goto :goto_b2

    :cond_c0
    :goto_c0
    return-void

    .line 221
    :goto_c1
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 222
    throw p0

    .line 195
    :goto_c5
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 196
    throw p0
.end method

.method private launchApps(Ljava/util/List;Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 5

    .line 227
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 228
    invoke-direct {p0, v0, p2, p3}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->launch(Ljava/lang/String;Landroid/content/Context;Landroid/os/UserHandle;)V

    goto :goto_4

    :cond_14
    return-void
.end method

.method private registerReceiver()V
    .registers 7

    .line 65
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 66
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 67
    const-string v0, "package"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const/16 v0, 0x3e7

    .line 68
    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 70
    iget-boolean v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->receiverEnabled:Z

    if-nez v0, :cond_25

    .line 71
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->receiverEnabled:Z

    :cond_25
    return-void
.end method

.method private registerReceiverIfEnforced()V
    .registers 3

    .line 55
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchPrimaryList()Ljava/lang/String;

    move-result-object v1

    .line 57
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAppAutoLaunchWorkList()Ljava/lang/String;

    move-result-object v0

    .line 58
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 60
    :cond_1a
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->registerReceiver()V

    :cond_1d
    return-void
.end method

.method private release()V
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 151
    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAppAutoLaunchPrimaryList(Ljava/lang/String;)V

    .line 152
    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAppAutoLaunchWorkList(Ljava/lang/String;)V

    .line 153
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 154
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->unregisterReceiver()V

    return-void
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 266
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 267
    sget-object v0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private unregisterReceiver()V
    .registers 3

    .line 78
    iget-boolean v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->receiverEnabled:Z

    if-eqz v0, :cond_e

    .line 79
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->receiverEnabled:Z

    :cond_e
    return-void
.end method


# virtual methods
.method public setAppAutoLaunchPolicy(Landroid/os/Bundle;)V
    .registers 2

    if-nez p1, :cond_6

    .line 104
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->release()V

    goto :goto_9

    .line 106
    :cond_6
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->enforce(Landroid/os/Bundle;)V

    :goto_9
    return-void
.end method
