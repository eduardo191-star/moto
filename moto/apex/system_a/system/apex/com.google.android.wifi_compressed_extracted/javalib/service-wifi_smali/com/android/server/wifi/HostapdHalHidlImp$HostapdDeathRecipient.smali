.class Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;
.super Ljava/lang/Object;
.source "HostapdHalHidlImp.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HostapdHalHidlImp;


# direct methods
.method public static synthetic $r8$lambda$QtgmnxaPUuG00VHqwJgkm2HvbIw(Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;->lambda$serviceDied$0(J)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V
    .registers 2

    .line 125
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/server/wifi/HostapdHalHidlImp-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V

    return-void
.end method

.method private synthetic lambda$serviceDied$0(J)V
    .registers 7

    .line 129
    const-string v0, "IHostapd/IHostapd died: cookie="

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmLock(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 130
    :try_start_9
    const-string v2, "HostapdHalHidlImp"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$mhostapdServiceDiedHandler(Lcom/android/server/wifi/HostapdHalHidlImp;J)V

    .line 132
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

    .line 128
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HostapdHalHidlImp;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
