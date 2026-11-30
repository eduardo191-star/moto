.class Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;
.super Ljava/lang/Object;
.source "ProxyPolicyUtils.java"


# static fields
.field private static INSTANCE:Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;


# instance fields
.field mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method public static getInstance()Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;
    .registers 1

    .line 36
    sget-object v0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;->INSTANCE:Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;

    if-nez v0, :cond_b

    new-instance v0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;->INSTANCE:Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;

    .line 37
    :cond_b
    sget-object v0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;->INSTANCE:Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;

    return-object v0
.end method
