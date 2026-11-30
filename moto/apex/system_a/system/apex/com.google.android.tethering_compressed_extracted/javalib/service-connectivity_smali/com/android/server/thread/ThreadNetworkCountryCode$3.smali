.class Lcom/android/server/thread/ThreadNetworkCountryCode$3;
.super Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;
.source "ThreadNetworkCountryCode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkCountryCode;->newOperationReceiver(Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

.field final synthetic val$countryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V
    .registers 3

    .line 574
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->val$countryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 6

    const/16 v0, 0xd

    if-ne p1, v0, :cond_f

    .line 586
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$fputmIsCpSettingCountryCodeSupported(Lcom/android/server/thread/ThreadNetworkCountryCode;Z)V

    .line 587
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$munregisterAllCountryCodeCallbacks(Lcom/android/server/thread/ThreadNetworkCountryCode;)V

    .line 590
    :cond_f
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Failed to set country code "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->val$countryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .registers 4

    .line 577
    const-string v0, "ThreadNetworkCountryCode.this"

    monitor-enter v0

    .line 578
    :try_start_3
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->val$countryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-static {v1, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$fputmCurrentCountryCodeInfo(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V

    .line 579
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-static {v1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$fgetmPersistentSettings(Lcom/android/server/thread/ThreadNetworkCountryCode;)Lcom/android/server/thread/ThreadPersistentSettings;

    move-result-object v1

    sget-object v2, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_COUNTRY_CODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;->val$countryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->getCountryCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lcom/android/server/thread/ThreadPersistentSettings;->put(Lcom/android/server/thread/ThreadPersistentSettings$Key;Ljava/lang/Object;)V

    .line 580
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1d

    throw p0
.end method
