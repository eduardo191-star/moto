.class Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;
.super Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;
.source "SupplicantStaIfaceHalHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)V
    .registers 2

    .line 151
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistration(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 10

    .line 153
    const-string v0, "IServiceNotification.onRegistration for: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 154
    :try_start_9
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 155
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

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

    goto :goto_70

    .line 158
    :cond_35
    :goto_35
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmISupplicant(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    move-result-object p1

    if-nez p1, :cond_46

    .line 159
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "ISupplicant interface is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    monitor-exit v1

    return-void

    .line 162
    :cond_46
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmSupplicantDeathRecipient(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmDeathRecipientCookie(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {p0, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fputmDeathRecipientCookie(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;J)V

    invoke-static {p1, p2, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$mlinkToSupplicantDeath(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p0

    if-nez p0, :cond_67

    .line 164
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Registering ISupplicant death recipient failed."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    monitor-exit v1

    return-void

    .line 167
    :cond_67
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Completed service registration of ISupplicant."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    monitor-exit v1

    return-void

    :goto_70
    monitor-exit v1
    :try_end_71
    .catchall {:try_start_9 .. :try_end_71} :catchall_33

    throw p0
.end method
