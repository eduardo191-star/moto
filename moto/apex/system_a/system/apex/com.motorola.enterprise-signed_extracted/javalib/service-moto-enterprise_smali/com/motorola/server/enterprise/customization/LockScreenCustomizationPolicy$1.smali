.class Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;
.super Landroid/database/ContentObserver;
.source "LockScreenCustomizationPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Landroid/os/Handler;)V
    .registers 3

    .line 262
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;->this$0:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 265
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;->this$0:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ": ContentObserver, onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->-$$Nest$mslogd(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Ljava/lang/String;)V

    .line 266
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;->this$0:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    .line 267
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;->this$0:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->-$$Nest$mupdateScreenSaverState(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 268
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;->this$0:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->-$$Nest$mupdateDeviceControlsState(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 269
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;->this$0:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->-$$Nest$mupdateShowWalletState(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method
