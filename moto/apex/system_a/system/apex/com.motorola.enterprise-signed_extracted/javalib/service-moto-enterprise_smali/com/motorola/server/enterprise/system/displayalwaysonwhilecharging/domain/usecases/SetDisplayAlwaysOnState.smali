.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;
.super Ljava/lang/Object;
.source "SetDisplayAlwaysOnState.java"


# instance fields
.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

.field private final mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

.field private final mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    .line 33
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 34
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    .line 35
    iput-object p4, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    .line 36
    iput-object p5, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private enforce()V
    .registers 3

    .line 56
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;->setDisplayAlwaysOnState(Z)V

    .line 57
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;->registerListener()V

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private release()V
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;->unregisterListener()V

    .line 62
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;->setDisplayAlwaysOnState(Z)V

    return-void
.end method

.method private savePolicy(Z)V
    .registers 3

    .line 66
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisplayAlwaysOnWhileChargingState(Z)V

    .line 67
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .registers 3

    if-eqz p1, :cond_16

    .line 42
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;->isMaxTimeToScreenLockEnabled()Z

    move-result v0

    if-nez v0, :cond_e

    .line 47
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->enforce()V

    goto :goto_19

    .line 43
    :cond_e
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Can\'t call Display always on policy while charging when Max Time To Screen Lock Policy is already set"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 49
    :cond_16
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->release()V

    .line 52
    :goto_19
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->savePolicy(Z)V

    return-void
.end method
