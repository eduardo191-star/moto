.class Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$1;
.super Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;
.source "SupplicantP2pIfaceHalHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistration(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 96
    const-string v0, "IServiceNotification.onRegistration for: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 97
    :try_start_9
    invoke-static {}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->-$$Nest$sfgetsVerboseLoggingEnabled()Z

    move-result v2

    if-eqz v2, :cond_33

    .line 98
    const-string v2, "SupplicantP2pIfaceHalHidlImpl"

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

    goto :goto_33

    :catchall_31
    move-exception p0

    goto :goto_51

    .line 101
    :cond_33
    :goto_33
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->-$$Nest$minitSupplicantService(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)Z

    move-result p1

    if-nez p1, :cond_48

    .line 102
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Initializing ISupplicant failed."

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->-$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)V

    goto :goto_4f

    .line 105
    :cond_48
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Completed initialization of ISupplicant interfaces."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    :goto_4f
    monitor-exit v1

    return-void

    :goto_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_9 .. :try_end_52} :catchall_31

    throw p0
.end method
