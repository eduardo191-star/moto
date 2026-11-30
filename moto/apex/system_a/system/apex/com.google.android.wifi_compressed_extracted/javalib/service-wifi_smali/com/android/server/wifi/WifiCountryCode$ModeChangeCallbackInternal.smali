.class Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;
.super Ljava/lang/Object;
.source "WifiCountryCode.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCountryCode;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiCountryCode;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiCountryCode-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;-><init>(Lcom/android/server/wifi/WifiCountryCode;)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 114
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$Role;

    move-result-object v0

    instance-of v0, v0, Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-eqz v0, :cond_19

    .line 118
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mevaluateAllCmmStateAndApplyIfAllReady(Lcom/android/server/wifi/WifiCountryCode;)V

    return-void

    .line 120
    :cond_19
    instance-of v0, p1, Lcom/android/server/wifi/SoftApManager;

    if-eqz v0, :cond_28

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_28
    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 3

    .line 129
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 130
    instance-of p1, p1, Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-eqz p1, :cond_15

    .line 132
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mevaluateAllCmmStateAndApplyIfAllReady(Lcom/android/server/wifi/WifiCountryCode;)V

    .line 135
    :cond_15
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-nez p1, :cond_33

    .line 136
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mhandleCountryCodeChanged(Lcom/android/server/wifi/WifiCountryCode;Ljava/lang/String;)V

    .line 137
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mresetFrameworkCountryCode(Lcom/android/server/wifi/WifiCountryCode;)V

    .line 138
    const-string p0, "WifiCountryCode"

    const-string p1, "No active mode, call onDriverCountryCodeChanged with Null"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 144
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$Role;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_18

    .line 150
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mevaluateAllCmmStateAndApplyIfAllReady(Lcom/android/server/wifi/WifiCountryCode;)V

    :cond_18
    return-void
.end method
