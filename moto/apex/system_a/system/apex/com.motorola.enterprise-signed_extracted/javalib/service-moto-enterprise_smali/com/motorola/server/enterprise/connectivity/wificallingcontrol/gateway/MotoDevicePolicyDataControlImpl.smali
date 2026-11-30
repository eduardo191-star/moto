.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/MotoDevicePolicyDataControlImpl;
.super Ljava/lang/Object;
.source "MotoDevicePolicyDataControlImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;


# instance fields
.field private final mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/MotoDevicePolicyDataControlImpl;->mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method


# virtual methods
.method public getPolicyPersistedState(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 22
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/MotoDevicePolicyDataControlImpl;->mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getSerializedPolicyState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public persistPolicyState(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 27
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/MotoDevicePolicyDataControlImpl;->mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0, p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->setPolicyStateInMemory(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/MotoDevicePolicyDataControlImpl;->mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->persistPoliciesState()V

    return-void
.end method
