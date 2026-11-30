.class Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy$1;
.super Landroid/database/ContentObserver;
.source "HotspotSecurityPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;Landroid/os/Handler;)V
    .registers 3

    .line 38
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 41
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HotspotSecurityPolicy: ContentObserver, onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 42
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->isPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 43
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionHotspotState:I

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->updateProvider(I)V

    :cond_29
    return-void
.end method
