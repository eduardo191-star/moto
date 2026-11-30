.class Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;
.super Landroid/database/ContentObserver;
.source "DisplayAlwaysOnWhileChargingListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;

.field final synthetic val$devicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;Landroid/os/Handler;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;)V
    .registers 4

    .line 43
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;

    iput-object p3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;->val$devicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 6

    .line 46
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->-$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v0

    invoke-static {}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ContentObserver, onChange: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    new-instance p1, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;

    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->-$$Nest$fgetmDeviceSettings(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;

    invoke-static {v1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->-$$Nest$fgetmDataDAO(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;->val$devicePolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;

    .line 49
    invoke-static {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;->-$$Nest$mgetPolicyListener(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/entrypoints/DisplayAlwaysOnWhileChargingListenerImpl;)Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;

    move-result-object p0

    invoke-direct {p1, v0, v1, v2, p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;-><init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DisplayAlwaysOnWhileChargingListener;)V

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/usecases/OnDisplayAlwaysOnSettingChanged;->execute()V

    return-void
.end method
