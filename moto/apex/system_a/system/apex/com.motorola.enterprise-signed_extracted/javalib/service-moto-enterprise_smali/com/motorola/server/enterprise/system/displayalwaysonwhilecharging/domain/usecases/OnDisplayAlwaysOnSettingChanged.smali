.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;
.super Ljava/lang/Object;
.source "OnDisplayAlwaysOnSettingChanged.java"


# instance fields
.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

.field private final mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

.field private final mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;)V
    .registers 5

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    .line 28
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 29
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    .line 30
    iput-object p4, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    return-void
.end method

.method private enforceDisplayAlwaysOnWhileChanging()V
    .registers 2

    .line 59
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;->setDisplayAlwaysOnState(Z)V

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private release()V
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;->unregisterListener()V

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;->setDisplayAlwaysOnState(Z)V

    return-void
.end method

.method private savePolicy(Z)V
    .registers 3

    .line 50
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisplayAlwaysOnWhileChargingState(Z)V

    .line 51
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;->isMaxTimeToScreenLockEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 37
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->release()V

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->savePolicy(Z)V

    goto :goto_13

    .line 40
    :cond_10
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->enforceDisplayAlwaysOnWhileChanging()V

    :goto_13
    return-void
.end method
