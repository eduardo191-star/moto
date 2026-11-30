.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;
.super Ljava/lang/Object;
.source "ResetDisplayAlwaysOn.java"


# instance fields
.field private final mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

.field private final mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    .line 21
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;->mDisplayAlwaysOnWhileChargingListener:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;->unregisterListener()V

    .line 26
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/ResetDisplayAlwaysOn;->mDeviceSettings:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;->setDisplayAlwaysOnState(Z)V

    return-void
.end method
