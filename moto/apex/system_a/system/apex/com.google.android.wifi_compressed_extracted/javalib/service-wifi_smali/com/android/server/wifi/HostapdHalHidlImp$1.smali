.class Lcom/android/server/wifi/HostapdHalHidlImp$1;
.super Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;
.source "HostapdHalHidlImp.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HostapdHalHidlImp;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$1;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistration(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 97
    const-string v0, "IServiceNotification.onRegistration for: "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$1;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmLock(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 98
    :try_start_9
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp$1;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {v2}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/HostapdHalHidlImp;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 99
    const-string v2, "HostapdHalHidlImp"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " preexisting="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_35

    :catchall_33
    move-exception p0

    goto :goto_57

    .line 102
    :cond_35
    :goto_35
    iget-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$1;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {p1}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$minitHostapdService(Lcom/android/server/wifi/HostapdHalHidlImp;)Z

    move-result p1

    if-nez p1, :cond_4e

    .line 103
    const-string p1, "HostapdHalHidlImp"

    const-string p2, "initalizing IHostapd failed."

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$1;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmDeathRecipientCookie(Lcom/android/server/wifi/HostapdHalHidlImp;)J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$mhostapdServiceDiedHandler(Lcom/android/server/wifi/HostapdHalHidlImp;J)V

    goto :goto_55

    .line 106
    :cond_4e
    const-string p0, "HostapdHalHidlImp"

    const-string p1, "Completed initialization of IHostapd."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    :goto_55
    monitor-exit v1

    return-void

    :goto_57
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_9 .. :try_end_58} :catchall_33

    throw p0
.end method
