.class Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;
.super Ljava/lang/Object;
.source "WifiHalAidlImpl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)V
    .registers 2

    .line 324
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;Lcom/android/server/wifi/hal/WifiHalAidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;-><init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 327
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 328
    :try_start_7
    const-string v1, "WifiHalAidlImpl"

    const-string v2, "IWifi binder died."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fputmWifi(Lcom/android/server/wifi/hal/WifiHalAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/IWifi;)V

    .line 330
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkDeathRecipient(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 331
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkDeathRecipient(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;->onDeath()V

    goto :goto_28

    :catchall_26
    move-exception p0

    goto :goto_2a

    .line 333
    :cond_28
    :goto_28
    monitor-exit v0

    return-void

    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_7 .. :try_end_2b} :catchall_26

    throw p0
.end method
