.class Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;
.super Ljava/lang/Object;
.source "ThreadNetworkCountryCode.java"

# interfaces
.implements Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkCountryCode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WifiCountryCodeCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;


# direct methods
.method private constructor <init>(Lcom/android/server/thread/ThreadNetworkCountryCode;)V
    .registers 2

    .line 376
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;-><init>(Lcom/android/server/thread/ThreadNetworkCountryCode;)V

    return-void
.end method


# virtual methods
.method public onActiveCountryCodeChanged(Ljava/lang/String;)V
    .registers 6

    .line 379
    const-string v0, "WiFi country code "

    invoke-static {}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Wifi country code is changed to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 380
    const-string v1, "ThreadNetworkCountryCode.this"

    monitor-enter v1

    .line 381
    :try_start_1a
    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isValidCountryCode(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 382
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    new-instance v2, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const-string v3, "Wifi"

    invoke-direct {v2, p1, v3}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$fputmWifiCountryCodeInfo(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V

    goto :goto_4d

    :catchall_2d
    move-exception p0

    goto :goto_55

    .line 385
    :cond_2f
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is invalid"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    .line 386
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$fputmWifiCountryCodeInfo(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V

    .line 389
    :goto_4d
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateCountryCode(Z)V

    .line 390
    monitor-exit v1

    return-void

    :goto_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_1a .. :try_end_56} :catchall_2d

    throw p0
.end method

.method public onCountryCodeInactive()V
    .registers 4

    .line 395
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    const-string v1, "Wifi country code is inactived"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 396
    const-string v0, "ThreadNetworkCountryCode.this"

    monitor-enter v0

    .line 397
    :try_start_c
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$fputmWifiCountryCodeInfo(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V

    .line 398
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateCountryCode(Z)V

    .line 399
    monitor-exit v0

    return-void

    :catchall_1a
    move-exception p0

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_1a

    throw p0
.end method
