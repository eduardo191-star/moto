.class Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHalHidlImpl.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;


# direct methods
.method public static synthetic $r8$lambda$za8M-eNo6_TUhnNJV7mmdiZWEQs(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->lambda$serviceDied$0(J)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)V
    .registers 2

    .line 183
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)V

    return-void
.end method

.method private synthetic lambda$serviceDied$0(J)V
    .registers 7

    .line 193
    const-string v0, "ISupplicant died: cookie="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 194
    :try_start_9
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;J)V

    .line 196
    monitor-exit v1

    return-void

    :catchall_21
    move-exception p0

    monitor-exit v1
    :try_end_23
    .catchall {:try_start_9 .. :try_end_23} :catchall_21

    throw p0
.end method


# virtual methods
.method public serviceDied(J)V
    .registers 5

    .line 186
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 187
    :try_start_7
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 188
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_1b

    :catchall_19
    move-exception p0

    goto :goto_2b

    .line 190
    :cond_1b
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_19

    .line 192
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 190
    :goto_2b
    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_19

    throw p0
.end method
