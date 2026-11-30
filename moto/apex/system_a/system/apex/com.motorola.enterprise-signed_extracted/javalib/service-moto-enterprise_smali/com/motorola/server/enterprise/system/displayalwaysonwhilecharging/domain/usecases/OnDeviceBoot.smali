.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;
.super Ljava/lang/Object;
.source "OnDeviceBoot.java"


# instance fields
.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

.field private final mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

.field private final mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    .line 31
    iput-object p4, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    return-void
.end method

.method private enforcePolicy()V
    .registers 3

    .line 48
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;->setDisplayAlwaysOnState(Z)V

    .line 49
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;->registerListener()V

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private isStayAwakePolicyEnabled()Z
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getDisplayAlwaysOnWhileChargingState()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 35
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->isStayAwakePolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;->isMaxTimeToScreenLockEnabled()Z

    move-result v0

    if-nez v0, :cond_11

    .line 36
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->enforcePolicy()V

    :cond_11
    return-void
.end method
