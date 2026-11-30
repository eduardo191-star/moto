.class public abstract Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils;
.super Ljava/lang/Object;
.source "ProxyPolicyUtils.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final broker:Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    const-class v0, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils;->LOG_TAG:Ljava/lang/String;

    .line 20
    invoke-static {}, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;->getInstance()Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils;->broker:Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;

    return-void
.end method

.method public static getPackageList(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 23
    sget-object p0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils;->broker:Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;

    iget-object p0, p0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils$ServiceBroker;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    if-eqz p0, :cond_b

    .line 24
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getProtectedPackages()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 26
    :cond_b
    sget-object p0, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils;->LOG_TAG:Ljava/lang/String;

    const-string v0, "ProxyAutoConfig service implementation not found."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
