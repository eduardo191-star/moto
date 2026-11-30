.class Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;
.super Ljava/lang/Object;
.source "WifiHalHidlImpl.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V
    .registers 2

    .line 342
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    return-void
.end method


# virtual methods
.method public serviceDied(J)V
    .registers 7

    .line 345
    const-string v0, "IWifi HAL service died! Have a listener for it ... cookie="

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 346
    :try_start_9
    const-string v2, "WifiHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fputmWifi(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;)V

    .line 349
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkDeathRecipient(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    move-result-object p1

    if-eqz p1, :cond_34

    .line 350
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkDeathRecipient(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;->onDeath()V

    goto :goto_34

    :catchall_32
    move-exception p0

    goto :goto_36

    .line 353
    :cond_34
    :goto_34
    monitor-exit v1

    return-void

    :goto_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_9 .. :try_end_37} :catchall_32

    throw p0
.end method
