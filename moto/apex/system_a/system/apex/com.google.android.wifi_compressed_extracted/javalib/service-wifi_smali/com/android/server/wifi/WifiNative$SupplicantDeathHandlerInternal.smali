.class Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$ypmR83S0qSvPQfBzoSUMAfEsQuE(Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;->lambda$onDeath$0()V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 2

    .line 1070
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;)V

    return-void
.end method

.method private synthetic lambda$onDeath$0()V
    .registers 3

    .line 1074
    const-string v0, "WifiNative"

    const-string v1, "wpa_supplicant died. Cleaning up internal state."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1075
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$monNativeDaemonDeath(Lcom/android/server/wifi/WifiNative;)V

    .line 1076
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSupplicantCrashes()V

    return-void
.end method


# virtual methods
.method public onDeath()V
    .registers 3

    .line 1073
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNative;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
