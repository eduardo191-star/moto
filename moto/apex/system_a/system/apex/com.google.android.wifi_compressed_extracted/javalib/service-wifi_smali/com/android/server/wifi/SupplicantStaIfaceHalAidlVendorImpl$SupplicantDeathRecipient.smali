.class Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHalAidlVendorImpl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 0
    return-void
.end method

.method public binderDied(Landroid/os/IBinder;)V
    .registers 7

    .line 70
    const-string v0, "ISupplicant binder died. who="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    iget-object v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 71
    :try_start_7
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    invoke-virtual {v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->getCurrentServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v2

    .line 72
    const-string v3, "SupplicantStaIfaceHalAidlVendorImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", service="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v2, :cond_32

    .line 75
    const-string p1, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v0, "Supplicant Death EventHandler called when ISupplicant/binder service is already cleared"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3d

    :catchall_30
    move-exception p0

    goto :goto_54

    :cond_32
    if-eq v2, p1, :cond_3d

    .line 78
    const-string p0, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string p1, "Ignoring stale death recipient notification"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    monitor-exit v1

    return-void

    .line 81
    :cond_3d
    :goto_3d
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    iget-object p1, p1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz p1, :cond_46

    .line 82
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 84
    :cond_46
    const-string p1, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v0, "Handle supplicant death"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->-$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;)V

    .line 86
    monitor-exit v1

    return-void

    :goto_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_7 .. :try_end_55} :catchall_30

    throw p0
.end method
