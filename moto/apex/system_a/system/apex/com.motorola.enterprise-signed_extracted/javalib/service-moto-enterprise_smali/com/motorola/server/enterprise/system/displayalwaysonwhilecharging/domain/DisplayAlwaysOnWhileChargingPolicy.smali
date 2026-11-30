.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;
.super Ljava/lang/Object;
.source "DisplayAlwaysOnWhileChargingPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DisplayAlwaysOnWhileChargingPolicy"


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

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 12

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 38
    new-instance v5, Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;

    invoke-direct {v5}, Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;-><init>()V

    iput-object v5, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 39
    new-instance v6, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;

    invoke-direct {v6, p1, v5}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object v6, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    .line 40
    new-instance v7, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;

    invoke-direct {v7, p1, v5}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object v7, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    .line 41
    new-instance v8, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;

    move-object v0, v8

    move-object v1, p1

    move-object v2, p2

    move-object v3, v6

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object v8, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    .line 44
    new-instance p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;

    invoke-direct {p0, v6, p2, v7, v8}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;-><init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;)V

    .line 45
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDeviceBoot;->execute()V

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private isOldAndNewValuesSame(Z)Z
    .registers 2

    .line 64
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getDisplayAlwaysOnWhileChargingState()Z

    move-result p0

    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method


# virtual methods
.method public isStayAwakePolicyEnabled()Z
    .registers 1

    .line 77
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getDisplayAlwaysOnWhileChargingState()Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 3

    .line 72
    new-instance v0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;

    iget-object v1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;-><init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;)V

    .line 73
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;->execute()V

    return-void
.end method

.method public setPolicy(Z)V
    .registers 10

    .line 49
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setPolicy - state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->isOldAndNewValuesSame(Z)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 52
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    const-string p1, "New values are same as old one."

    invoke-interface {p0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 56
    :cond_26
    new-instance v0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;

    iget-object v3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    iget-object v4, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v5, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    iget-object v6, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mDevicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    iget-object v7, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;-><init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 60
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/SetDisplayAlwaysOnState;->execute(Z)V

    return-void
.end method
