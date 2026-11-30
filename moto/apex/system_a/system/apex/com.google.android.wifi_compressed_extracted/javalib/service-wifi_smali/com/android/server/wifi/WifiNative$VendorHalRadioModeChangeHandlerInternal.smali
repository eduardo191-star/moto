.class Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 2

    .line 1257
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;)V

    return-void
.end method


# virtual methods
.method public onDbs()V
    .registers 4

    .line 1282
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiNative;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1283
    :try_start_7
    const-string v1, "WifiNative"

    const-string v2, "Device is in DBS mode now"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1284
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumRadioModeChangeToDbs()V

    .line 1285
    monitor-exit v0

    return-void

    :catchall_19
    move-exception p0

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public onMcc(I)V
    .registers 4

    .line 1261
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiNative;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1262
    :try_start_7
    const-string v0, "WifiNative"

    const-string v1, "Device is in MCC mode now"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1263
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumRadioModeChangeToMcc()V

    .line 1264
    monitor-exit p1

    return-void

    :catchall_19
    move-exception p0

    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public onSbs(I)V
    .registers 4

    .line 1275
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiNative;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1276
    :try_start_7
    const-string v0, "WifiNative"

    const-string v1, "Device is in SBS mode now"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1277
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumRadioModeChangeToSbs()V

    .line 1278
    monitor-exit p1

    return-void

    :catchall_19
    move-exception p0

    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public onScc(I)V
    .registers 4

    .line 1268
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiNative;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1269
    :try_start_7
    const-string v0, "WifiNative"

    const-string v1, "Device is in SCC mode now"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1270
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumRadioModeChangeToScc()V

    .line 1271
    monitor-exit p1

    return-void

    :catchall_19
    move-exception p0

    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw p0
.end method
