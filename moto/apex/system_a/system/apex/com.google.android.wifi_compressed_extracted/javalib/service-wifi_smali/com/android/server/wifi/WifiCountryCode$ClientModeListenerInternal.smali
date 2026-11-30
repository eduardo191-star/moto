.class Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;
.super Ljava/lang/Object;
.source "WifiCountryCode.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCountryCode;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiCountryCode;)V
    .registers 2

    .line 156
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiCountryCode-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;-><init>(Lcom/android/server/wifi/WifiCountryCode;)V

    return-void
.end method


# virtual methods
.method public onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 169
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_13

    .line 170
    const-string v0, "WifiCountryCode"

    const-string v1, "Connection end received from unknown client mode manager"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mevaluateAllCmmStateAndApplyIfAllReady(Lcom/android/server/wifi/WifiCountryCode;)V

    return-void
.end method

.method public onConnectionStart(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 159
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_13

    .line 160
    const-string v0, "WifiCountryCode"

    const-string v1, "Connection start received from unknown client mode manager"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mevaluateAllCmmStateAndApplyIfAllReady(Lcom/android/server/wifi/WifiCountryCode;)V

    return-void
.end method
