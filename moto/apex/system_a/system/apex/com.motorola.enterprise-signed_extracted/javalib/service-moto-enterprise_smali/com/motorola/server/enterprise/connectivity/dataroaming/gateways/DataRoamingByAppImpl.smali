.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;
.super Ljava/lang/Object;
.source "DataRoamingByAppImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;


# static fields
.field private static final TAG:Ljava/lang/String; = "DataRoamingByAppImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mContext:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 39
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private getAppUIDList(Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 85
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUIDListForAllUsers(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_d

    .line 87
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :cond_d
    return-object p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public applyAppConnectionRestrictions(Ljava/util/List;)V
    .registers 11

    if-eqz p1, :cond_c

    .line 44
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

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

    .line 46
    :goto_e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7

    .line 48
    :try_start_12
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->getAppUIDList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v4

    .line 49
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result p1

    if-eqz p1, :cond_38

    .line 50
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v3, 0x1

    const/4 v6, -0x1

    const/4 v2, 0x2

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setAppConnectionRestrictions(II[IZI)V
    :try_end_35
    .catchall {:try_start_12 .. :try_end_35} :catchall_36

    goto :goto_38

    :catchall_36
    move-exception p0

    goto :goto_3c

    .line 54
    :cond_38
    :goto_38
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_3c
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 55
    throw p0
.end method

.method public getDefaultDataSubscriptionId()I
    .registers 1

    .line 81
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result p0

    return p0
.end method

.method public isDataRoamingEnabled()Z
    .registers 6

    .line 63
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 65
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 67
    :try_start_e
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->isDataRoamingEnabled()Z

    move-result v0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_44

    .line 69
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 72
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isEnhancedDataRoamingEnabled()Z

    move-result v1

    .line 74
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v2, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isDataRoamingEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "isEnhancedDataRoamingEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_42

    if-eqz v1, :cond_40

    goto :goto_42

    :cond_40
    const/4 p0, 0x0

    goto :goto_43

    :cond_42
    :goto_42
    const/4 p0, 0x1

    :goto_43
    return p0

    :catchall_44
    move-exception p0

    .line 69
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 70
    throw p0
.end method
