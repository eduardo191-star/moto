.class Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$ToWQkxQLMqOYjBgFyKjkDRVp1Oo(Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;->lambda$run$0()V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 2

    .line 1056
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;)V

    return-void
.end method

.method private synthetic lambda$run$0()V
    .registers 3

    .line 1060
    const-string v0, "WifiNative"

    const-string v1, "wificond died. Cleaning up internal state."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1061
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$monNativeDaemonDeath(Lcom/android/server/wifi/WifiNative;)V

    .line 1062
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumWificondCrashes()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1059
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNative;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
