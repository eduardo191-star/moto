.class Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;
.super Ljava/lang/Object;
.source "SelfRecovery.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SelfRecovery;


# direct methods
.method static bridge synthetic -$$Nest$monSubsystemRestart(Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;IJI)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->onSubsystemRestart(IJI)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/SelfRecovery;)V
    .registers 2

    .line 139
    iput-object p1, p0, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->this$0:Lcom/android/server/wifi/SelfRecovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/SelfRecovery;Lcom/android/server/wifi/SelfRecovery-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;-><init>(Lcom/android/server/wifi/SelfRecovery;)V

    return-void
.end method

.method private onSubsystemRestart(IJI)V
    .registers 7

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Restarting wifi for reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/wifi/SelfRecovery;->getRecoveryReasonAsString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiSelfRecovery"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    iget-object v0, p0, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->this$0:Lcom/android/server/wifi/SelfRecovery;

    .line 145
    invoke-static {v0, p1}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$mconvertSelfRecoveryReason(Lcom/android/server/wifi/SelfRecovery;I)I

    move-result v0

    const/16 v1, 0x295

    .line 144
    invoke-static {v1, v0, p4, p2, p3}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIJ)V

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->this$0:Lcom/android/server/wifi/SelfRecovery;

    invoke-static {p0}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/SelfRecovery;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    if-eqz p1, :cond_2f

    const/4 p2, 0x3

    if-eq p1, p2, :cond_2f

    const/4 p2, 0x1

    goto :goto_30

    :cond_2f
    const/4 p2, 0x0

    :goto_30
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->recoveryRestartWifi(IZ)V

    return-void
.end method


# virtual methods
.method public onSubsystemRestart()V
    .registers 7

    const/16 v0, 0x1c7

    const/16 v1, 0xd

    .line 154
    invoke-static {v0, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(II)V

    .line 156
    iget-object v0, p0, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->this$0:Lcom/android/server/wifi/SelfRecovery;

    invoke-static {v0}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$mgetTimeElapsedFromLastTrigger(Lcom/android/server/wifi/SelfRecovery;)J

    move-result-wide v0

    .line 157
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->this$0:Lcom/android/server/wifi/SelfRecovery;

    invoke-static {v2}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$fgetmClock(Lcom/android/server/wifi/SelfRecovery;)Lcom/android/server/wifi/Clock;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v3

    invoke-static {v2, v3, v4}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$fputmLastSelfRecoveryTimeStampMillis(Lcom/android/server/wifi/SelfRecovery;J)V

    .line 158
    iget-object v2, p0, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->this$0:Lcom/android/server/wifi/SelfRecovery;

    invoke-static {v2}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$fgetmRecoveryState(Lcom/android/server/wifi/SelfRecovery;)I

    move-result v2

    .line 164
    iget-object v3, p0, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->this$0:Lcom/android/server/wifi/SelfRecovery;

    const/16 v4, 0x9

    const/4 v5, 0x2

    if-ne v2, v5, :cond_2f

    .line 160
    invoke-static {v3}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$fgetmSelfRecoveryReason(Lcom/android/server/wifi/SelfRecovery;)I

    move-result v2

    invoke-direct {p0, v2, v0, v1, v4}, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->onSubsystemRestart(IJI)V

    return-void

    .line 164
    :cond_2f
    invoke-static {v3, v5}, Lcom/android/server/wifi/SelfRecovery;->-$$Nest$fputmRecoveryState(Lcom/android/server/wifi/SelfRecovery;I)V

    const/4 v2, 0x4

    .line 165
    invoke-direct {p0, v2, v0, v1, v4}, Lcom/android/server/wifi/SelfRecovery$SubsystemRestartListenerInternal;->onSubsystemRestart(IJI)V

    return-void
.end method
