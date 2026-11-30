.class Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy$1;
.super Landroid/database/ContentObserver;
.source "MobileDataSecurityPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;Landroid/os/Handler;)V
    .registers 3

    .line 46
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 49
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MobileDataSecurityPolicy: ContentObserver, onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 50
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->isPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 51
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionMobileDataState:I

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->updateProvider(I)V

    :cond_29
    return-void
.end method
