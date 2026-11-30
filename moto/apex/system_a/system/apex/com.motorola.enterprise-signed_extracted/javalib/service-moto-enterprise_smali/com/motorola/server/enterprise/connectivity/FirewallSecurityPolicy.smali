.class public Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;
.super Ljava/lang/Object;
.source "FirewallSecurityPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "FirewallSecurityPolicy"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private mDeviceOwnerUid:I

.field private final mExceptionList:Ljava/util/List;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

.field private mProfileOwnerUid:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/controller/MotoProxyController;)V
    .registers 5

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mDeviceOwnerUid:I

    .line 40
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mProfileOwnerUid:I

    .line 51
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 53
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    .line 55
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 56
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result p2

    if-eqz p2, :cond_21

    .line 57
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getExemptPackages()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mExceptionList:Ljava/util/List;

    goto :goto_2e

    .line 59
    :cond_21
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mExceptionList:Ljava/util/List;

    .line 60
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "FirewallAppConnection service implementation not found."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2e
    return-void
.end method

.method private applyAppConnectionRestrictions(IILjava/util/List;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
    .registers 5

    .line 192
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v0

    .line 193
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->createAppRestrictionRules(IILjava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p0

    return-object p0
.end method

.method private applyAppConnectionRestrictions(IILjava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
    .registers 5

    .line 200
    iget-object p4, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->createAppRestrictionRules(IILjava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p0

    return-object p0
.end method

.method private createAppRestrictionRules(IILjava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
    .registers 14

    if-eqz p3, :cond_c

    .line 208
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_c

    :cond_9
    const/4 v0, 0x0

    :goto_a
    move v5, v0

    goto :goto_e

    :cond_c
    :goto_c
    const/4 v0, 0x1

    goto :goto_a

    .line 210
    :goto_e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7

    .line 213
    :try_start_12
    invoke-direct {p0, p3, p4}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->getAppUIDList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Ljava/util/List;

    move-result-object p3

    .line 214
    invoke-interface {p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v4

    .line 216
    sget-object p3, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne p4, p3, :cond_35

    .line 217
    iget-object p3, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-static {p3}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileUserId(Landroid/content/Context;)I

    move-result p3

    :goto_31
    move v6, p3

    goto :goto_37

    :catchall_33
    move-exception p0

    goto :goto_50

    :cond_35
    const/4 p3, -0x1

    goto :goto_31

    .line 220
    :goto_37
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result p3

    if-eqz p3, :cond_45

    .line 221
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move v2, p1

    move v3, p2

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setAppConnectionRestrictions(II[IZI)V

    goto :goto_4c

    .line 224
    :cond_45
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "FirewallAppConnection service implementation not found."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4c
    .catchall {:try_start_12 .. :try_end_4c} :catchall_33

    .line 227
    :goto_4c
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p4

    :goto_50
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 228
    throw p0
.end method

.method private createPermanentThinkshieldRules()V
    .registers 2

    .line 250
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->setOwnerUids()V

    .line 251
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 252
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 253
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->getExceptionListUIDs()[I

    move-result-object p0

    .line 252
    invoke-virtual {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->createPermanentThinkshieldRules([I)V

    goto :goto_1a

    .line 255
    :cond_13
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "FirewallByAppConnection service implementation not found."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1a
    return-void
.end method

.method private getAppUIDList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Ljava/util/List;
    .registers 4

    .line 260
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne p2, v0, :cond_10

    .line 261
    const-string p2, "Device Owner call. Returning UID list for all users"

    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 262
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUIDListForAllUsers(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 263
    :cond_10
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->COPE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne p2, v0, :cond_20

    .line 264
    const-string p2, "COPE call. Returning UID list for all users"

    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 265
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUIDListForAllUsers(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 266
    :cond_20
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne p2, v0, :cond_30

    .line 267
    const-string p2, "Profile Owner call. Returning UID list for work profile"

    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 268
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUIDListForManagedProfile(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 270
    :cond_30
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Caller does not have the required access level"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getExceptionListUIDs()[I
    .registers 3

    .line 275
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mExceptionList:Ljava/util/List;

    sget-object v1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->getAppUIDList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Ljava/util/List;

    move-result-object v0

    .line 276
    iget v1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mProfileOwnerUid:I

    if-lez v1, :cond_14

    .line 277
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 278
    :cond_14
    iget p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mDeviceOwnerUid:I

    if-lez p0, :cond_1f

    .line 279
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 280
    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    return-object p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 297
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 292
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 293
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private refreshAppConnectionRestrictions(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 241
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->isFirewallByAppConnectionEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 242
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    iget v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    iget-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppList:Ljava/lang/String;

    .line 244
    invoke-static {v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 242
    invoke-direct {p0, v0, v1, v2, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->applyAppConnectionRestrictions(IILjava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    :cond_13
    return-void
.end method

.method private resetAppConnectionRestrictions(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 235
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, p1, v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->createAppRestrictionRules(IILjava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    return-void
.end method

.method private setOwnerUids()V
    .registers 3

    .line 284
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileUserId(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_10

    .line 286
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getProfileOwnerUid(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mProfileOwnerUid:I

    .line 288
    :cond_10
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getDeviceOwnerUid(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mDeviceOwnerUid:I

    return-void
.end method

.method private validate([Landroid/os/Bundle;)V
    .registers 7

    if-eqz p1, :cond_42

    .line 135
    new-instance p0, Ljava/util/LinkedList;

    invoke-direct {p0}, Ljava/util/LinkedList;-><init>()V

    .line 136
    array-length v0, p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_42

    aget-object v2, p1, v1

    .line 137
    const-string v3, "packageName"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 139
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 140
    invoke-interface {p0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2f

    .line 141
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 143
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Duplicate package firewall rules. Invalid package name parameter"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 147
    :cond_3a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No package name parameter"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_42
    return-void
.end method


# virtual methods
.method public isFirewallByAppConnectionEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 2

    .line 185
    iget p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    if-eqz p0, :cond_a

    iget p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public refresh(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 70
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->createPermanentThinkshieldRules()V

    .line 71
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->refreshAppConnectionRestrictions(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 75
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->resetAppConnectionRestrictions(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setFirewallByAppConnection(IILjava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 7

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFirewallByAppConnection: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    if-ltz p1, :cond_5e

    const/4 v0, 0x2

    if-gt p1, v0, :cond_5e

    if-ltz p2, :cond_56

    if-gt p2, v0, :cond_56

    .line 92
    iget-object v0, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppList:Ljava/lang/String;

    .line 93
    invoke-static {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 95
    iget v1, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    if-ne v1, p1, :cond_45

    iget v1, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    if-ne v1, p2, :cond_45

    .line 97
    invoke-static {p3, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 98
    const-string p1, "setFirewallByAppConnection call with values equal to saved values"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 103
    :cond_45
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->applyAppConnectionRestrictions(IILjava/util/List;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p0

    .line 105
    iput p1, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    .line 106
    iput p2, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    .line 108
    invoke-static {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppList:Ljava/lang/String;

    .line 109
    iput-object p0, p4, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    return-void

    .line 89
    :cond_56
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Firewall By App connection type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 85
    :cond_5e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Firewall By App filter type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setFirewallByUrl(ILjava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 6

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFirewallByUrl: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    if-ltz p1, :cond_4d

    const/4 v0, 0x2

    if-gt p1, v0, :cond_4d

    .line 120
    iget-object v0, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlList:Ljava/lang/String;

    invoke-static {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 122
    invoke-static {p2, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_37

    iget v0, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    if-ne v0, p1, :cond_37

    .line 123
    const-string p1, "setFirewallByUrl call with value equal to saved value"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 127
    :cond_37
    invoke-static {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlList:Ljava/lang/String;

    .line 128
    iput p1, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    .line 129
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p1

    iput-object p1, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 130
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {p0, p3}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->update(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    .line 117
    :cond_4d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Firewall By URL filter type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setFirewallByUrlByApp([Landroid/os/Bundle;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 10

    .line 154
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->validate([Landroid/os/Bundle;)V

    .line 155
    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    if-eqz p1, :cond_9b

    .line 157
    array-length v0, p1

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v0, :cond_9b

    aget-object v2, p1, v1

    .line 158
    const-string v3, "packageName"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v3, :cond_93

    .line 159
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v4, :cond_93

    .line 162
    new-instance v4, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;

    invoke-direct {v4}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;-><init>()V

    .line 163
    const-string v5, "filterType"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_8b

    const/4 v6, 0x2

    if-gt v5, v6, :cond_8b

    .line 168
    invoke-virtual {v4, v5}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->setFilterType(I)V

    .line 169
    const-string v5, "urlList"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 170
    invoke-static {v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->setUrlList(Ljava/lang/String;)V

    .line 171
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setFirewallByUrlByApp: rule: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 172
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_56
    :goto_56
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_88

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_56

    .line 173
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_56

    .line 174
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setFirewallByUrlByApp: package: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 175
    iget-object v5, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_56

    :cond_88
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 166
    :cond_8b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Firewall By URL filter type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 160
    :cond_93
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Firewall By URL package name"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 180
    :cond_9b
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p1

    iput-object p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 181
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {p0, p2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->update(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public start(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 65
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->createPermanentThinkshieldRules()V

    .line 66
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->refreshAppConnectionRestrictions(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method
