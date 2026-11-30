.class public Lcom/motorola/server/enterprise/controller/MotoProxyController;
.super Ljava/lang/Object;
.source "MotoProxyController.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "MotoProxyController"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mDeviceOwnerUid:I

.field private final mExceptionPackageList:Ljava/util/List;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private mMotoProxySocketServer:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

.field private mProfileOwnerUid:I

.field private mStartedTrafficRedirect:Z


# direct methods
.method public static synthetic $r8$lambda$bUxSb8j3CkrCVQ22nE7Jn8kiNAg(Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->lambda$isFirewallByUrlByAppActive$0(Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$q0LjAKvq4Al_Ia14Xa3FIo4sn-4(Ljava/lang/Boolean;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->lambda$isFirewallByUrlByAppActive$1(Ljava/lang/Boolean;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/motorola/server/enterprise/controller/MotoProxyController;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/controller/MotoProxyController;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoProxySocketServer(Lcom/motorola/server/enterprise/controller/MotoProxyController;)Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoProxySocketServer:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmMotoProxySocketServer(Lcom/motorola/server/enterprise/controller/MotoProxyController;Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoProxySocketServer:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    return-void
.end method

.method static bridge synthetic -$$Nest$smisFirewallByUrlByAppActive(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->isFirewallByUrlByAppActive(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->logIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mStartedTrafficRedirect:Z

    const/4 v0, -0x1

    .line 57
    iput v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mDeviceOwnerUid:I

    .line 58
    iput v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mProfileOwnerUid:I

    .line 65
    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mContext:Landroid/content/Context;

    .line 66
    iput-object p2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 68
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 69
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->hasMotoDevicePolicyAdapterService()Z

    move-result p2

    if-eqz p2, :cond_22

    .line 70
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getExemptPackages()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mExceptionPackageList:Ljava/util/List;

    goto :goto_2f

    .line 72
    :cond_22
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mExceptionPackageList:Ljava/util/List;

    .line 73
    sget-object p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->LOG_TAG:Ljava/lang/String;

    const-string p1, "FirewallByAppConnection service implementation not found."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2f
    return-void
.end method

.method private getAppUIDList()[I
    .registers 3

    .line 215
    iget-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mExceptionPackageList:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUIDListForAllUsers(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 216
    iget v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mProfileOwnerUid:I

    if-lez v1, :cond_14

    .line 217
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 218
    :cond_14
    iget p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mDeviceOwnerUid:I

    if-lez p0, :cond_1f

    .line 219
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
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

    .line 520
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private static isFirewallByUrlByAppActive(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 3

    .line 91
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    .line 92
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/controller/MotoProxyController$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$$ExternalSyntheticLambda0;-><init>()V

    .line 93
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 94
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/motorola/server/enterprise/controller/MotoProxyController$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v0, v1}, Ljava/util/stream/Stream;->reduce(Ljava/lang/Object;Ljava/util/function/BinaryOperator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static synthetic lambda$isFirewallByUrlByAppActive$0(Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;)Ljava/lang/Boolean;
    .registers 1

    .line 93
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->getFilterType()I

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$isFirewallByUrlByAppActive$1(Ljava/lang/Boolean;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .registers 2

    .line 94
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_f

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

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
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 515
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 516
    sget-object p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private static logIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 510
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_7

    .line 511
    invoke-static {p1, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    return-void
.end method

.method private redirectTcpTraffic(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 9

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "redirectTcpTraffic("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->logIfDebuggable(Ljava/lang/String;)V

    .line 153
    iget-object p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne p2, v0, :cond_45

    .line 154
    iget-object p2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileUserId(Landroid/content/Context;)I

    move-result p2

    .line 155
    iget-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/motorola/server/enterprise/utils/UserUtils;->getProfileOwnerUid(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mProfileOwnerUid:I

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getProfileOwnerUid() result: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mProfileOwnerUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->logIfDebuggable(Ljava/lang/String;)V

    :goto_43
    move v5, p2

    goto :goto_69

    .line 157
    :cond_45
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->COPE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne p2, v0, :cond_67

    .line 158
    iget-object p2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileOwnerUid(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mProfileOwnerUid:I

    .line 159
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getManagedProfileOwnerUid() result: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mProfileOwnerUid:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->logIfDebuggable(Ljava/lang/String;)V

    :cond_67
    const/4 p2, -0x1

    goto :goto_43

    .line 161
    :goto_69
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->hasMotoDevicePolicyAdapterService()Z

    move-result p2

    if-eqz p2, :cond_7e

    .line 162
    iget-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/16 v3, 0xc79

    .line 163
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->getAppUIDList()[I

    move-result-object v4

    .line 162
    const-string v2, "127.0.0.1"

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->redirectTcpTraffic(ZLjava/lang/String;I[II)V

    goto :goto_85

    .line 165
    :cond_7e
    sget-object p2, Lcom/motorola/server/enterprise/controller/MotoProxyController;->LOG_TAG:Ljava/lang/String;

    const-string v0, "TrafficRedirection service implementation not found."

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    :goto_85
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mStartedTrafficRedirect:Z

    return-void
.end method

.method private startMotoProxyDaemon()Z
    .registers 3

    .line 172
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 177
    :cond_8
    :try_start_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getServiceProxyName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/os/SystemService;->restart(Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_11} :catch_13

    const/4 v1, 0x1

    goto :goto_1a

    .line 180
    :catch_13
    sget-object p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->LOG_TAG:Ljava/lang/String;

    const-string v0, "TrafficRedirection service implementation not found on System."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1a
    return v1
.end method

.method private startMotoProxySocketServer()V
    .registers 3

    .line 194
    iget-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoProxySocketServer:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    if-eqz v0, :cond_5

    return-void

    .line 197
    :cond_5
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/motorola/server/enterprise/controller/MotoProxyController$1;

    invoke-direct {v1, p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$1;-><init>(Lcom/motorola/server/enterprise/controller/MotoProxyController;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 204
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private stopMotoProxyDaemon()V
    .registers 2

    .line 186
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 190
    :cond_7
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getServiceProxyName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/os/SystemService;->stop(Ljava/lang/String;)V

    return-void
.end method

.method private stopMotoProxySocketServer()V
    .registers 2

    .line 208
    iget-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoProxySocketServer:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    if-eqz v0, :cond_a

    .line 209
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->stopServer()V

    const/4 v0, 0x0

    .line 210
    iput-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoProxySocketServer:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    :cond_a
    return-void
.end method


# virtual methods
.method public refreshRedirectionRules()V
    .registers 5

    .line 140
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 142
    :try_start_4
    iget-boolean v2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mStartedTrafficRedirect:Z

    if-eqz v2, :cond_15

    .line 143
    iget-object v2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {p0, v3, v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->redirectTcpTraffic(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_13

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_19

    .line 146
    :cond_15
    :goto_15
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_19
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 147
    throw p0
.end method

.method public setDeviceOwnerUid(I)V
    .registers 2

    .line 136
    iput p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mDeviceOwnerUid:I

    return-void
.end method

.method public start(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 78
    const-string v0, "start()"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->logIfDebuggable(Ljava/lang/String;)V

    .line 80
    invoke-static {p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->isFirewallByUrlByAppActive(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result v0

    .line 81
    iget v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    if-nez v1, :cond_13

    iget v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    if-nez v1, :cond_13

    if-eqz v0, :cond_20

    .line 83
    :cond_13
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->startMotoProxyDaemon()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 84
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->startMotoProxySocketServer()V

    const/4 v0, 0x1

    .line 85
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->redirectTcpTraffic(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    :cond_20
    return-void
.end method

.method public update(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 7

    .line 98
    const-string v0, "update()"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->logIfDebuggable(Ljava/lang/String;)V

    .line 99
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 101
    :try_start_9
    invoke-static {p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->isFirewallByUrlByAppActive(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result v2

    .line 102
    iget v3, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    if-nez v3, :cond_2d

    iget v4, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    if-nez v4, :cond_2d

    if-eqz v2, :cond_18

    goto :goto_2d

    :cond_18
    if-nez v3, :cond_3e

    if-nez v4, :cond_3e

    .line 109
    iget-boolean v2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mStartedTrafficRedirect:Z

    if-eqz v2, :cond_3e

    .line 111
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->stopMotoProxyDaemon()V

    .line 112
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->stopMotoProxySocketServer()V

    const/4 v2, 0x0

    .line 113
    invoke-direct {p0, v2, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->redirectTcpTraffic(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_3e

    :catchall_2b
    move-exception p0

    goto :goto_42

    .line 105
    :cond_2d
    :goto_2d
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->startMotoProxyDaemon()Z

    move-result v2

    if-eqz v2, :cond_3e

    iget-boolean v2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController;->mStartedTrafficRedirect:Z

    if-nez v2, :cond_3e

    .line 106
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->startMotoProxySocketServer()V

    const/4 v2, 0x1

    .line 107
    invoke-direct {p0, v2, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->redirectTcpTraffic(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_3e
    .catchall {:try_start_9 .. :try_end_3e} :catchall_2b

    .line 116
    :cond_3e
    :goto_3e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_42
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 117
    throw p0
.end method
