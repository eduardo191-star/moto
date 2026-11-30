.class Lcom/android/ranging/rtt/backend/RttRangingDevice$1;
.super Ljava/lang/Object;
.source "RttRangingDevice.java"

# interfaces
.implements Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;


# instance fields
.field final synthetic this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;


# direct methods
.method constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getMaxRangingResultError()I
    .registers 2

    .line 124
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRangingRequestDelay(Lcom/android/ranging/rtt/backend/RttRangingDevice;)I

    move-result p0

    add-int/lit16 p0, p0, 0x1f4

    const v0, 0xea60

    div-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public onRangingFailure(I)V
    .registers 5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_7f

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4b

    const/4 v0, 0x3

    if-eq p1, v0, :cond_41

    const/4 v0, 0x5

    if-eq p1, v0, :cond_d

    return-void

    .line 111
    :cond_d
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Ranging result error streak timeout"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmLock(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 113
    :try_start_1d
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    if-eqz v0, :cond_38

    .line 114
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object v1

    const/4 v2, 0x6

    invoke-interface {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    goto :goto_38

    :catchall_36
    move-exception p0

    goto :goto_3f

    .line 117
    :cond_38
    :goto_38
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->stopRanging()V

    .line 118
    monitor-exit p1

    return-void

    :goto_3f
    monitor-exit p1
    :try_end_40
    .catchall {:try_start_1d .. :try_end_40} :catchall_36

    throw p0

    .line 99
    :cond_41
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Range results are empty"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 101
    :cond_4b
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RTT Not Available"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmLock(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 103
    :try_start_5b
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    if-eqz v0, :cond_76

    .line 104
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object v1

    const/4 v2, 0x7

    invoke-interface {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    goto :goto_76

    :catchall_74
    move-exception p0

    goto :goto_7d

    .line 107
    :cond_76
    :goto_76
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->stopRanging()V

    .line 108
    monitor-exit p1

    return-void

    :goto_7d
    monitor-exit p1
    :try_end_7e
    .catchall {:try_start_5b .. :try_end_7e} :catchall_74

    throw p0

    .line 98
    :cond_7f
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to range"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRangingResults(Ljava/util/List;)V
    .registers 6

    if-eqz p1, :cond_13a

    .line 130
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_13a

    :cond_a
    const/4 v0, 0x0

    .line 134
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/rtt/RangingResult;

    .line 135
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getStatus()I

    move-result v1

    if-eqz v1, :cond_2c

    .line 137
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmResultErrorStreak(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->getMaxRangingResultError()I

    move-result v0

    if-lt p1, v0, :cond_2b

    const/4 p1, 0x5

    .line 138
    invoke-virtual {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->onRangingFailure(I)V

    :cond_2b
    return-void

    :cond_2c
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3c

    .line 143
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Responder does not support 11mc"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    invoke-virtual {p0, v2}, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->onRangingFailure(I)V

    return-void

    :cond_3c
    const/4 v3, -0x1

    if-ne v1, v3, :cond_4c

    .line 147
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Unspecified failed."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-virtual {p0, v2}, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->onRangingFailure(I)V

    return-void

    :cond_4c
    const/4 v2, 0x1

    if-ne v1, v2, :cond_54

    const/4 p1, 0x4

    .line 151
    invoke-virtual {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->onRangingFailure(I)V

    return-void

    .line 154
    :cond_54
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmIsRunning(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Z

    move-result v1

    if-nez v1, :cond_6b

    .line 155
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onRangingResult - ranging has stopped already."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->stopRanging()V

    return-void

    .line 160
    :cond_6b
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmResultErrorStreak(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 161
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmDeviceType(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    move-result-object v0

    sget-object v1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-ne v0, v1, :cond_d3

    .line 162
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttRangingParameters(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingParameters;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getBssid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    .line 163
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmLock(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 164
    :try_start_9d
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v1

    if-eqz v1, :cond_bc

    .line 165
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object p0

    new-instance v2, Lcom/android/ranging/rtt/backend/RttRangingPosition;

    invoke-direct {v2, p1}, Lcom/android/ranging/rtt/backend/RttRangingPosition;-><init>(Landroid/net/wifi/rtt/RangingResult;)V

    invoke-interface {v1, p0, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingResult(Lcom/android/ranging/rtt/backend/RttDevice;Lcom/android/ranging/rtt/backend/RttRangingPosition;)V

    goto :goto_bc

    :catchall_ba
    move-exception p0

    goto :goto_c7

    .line 168
    :cond_bc
    :goto_bc
    monitor-exit v0
    :try_end_bd
    .catchall {:try_start_9d .. :try_end_bd} :catchall_ba

    .line 169
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "callback onRangingResult"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 168
    :goto_c7
    :try_start_c7
    monitor-exit v0
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_ba

    throw p0

    .line 171
    :cond_c9
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Received from unknown remote"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 174
    :cond_d3
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getPeerHandle()Landroid/net/wifi/aware/PeerHandle;

    move-result-object v0

    .line 175
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmPeerHandle(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/PeerHandle;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_116

    .line 176
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmLock(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 177
    :try_start_ea
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    if-eqz v0, :cond_109

    .line 178
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object p0

    new-instance v2, Lcom/android/ranging/rtt/backend/RttRangingPosition;

    invoke-direct {v2, p1}, Lcom/android/ranging/rtt/backend/RttRangingPosition;-><init>(Landroid/net/wifi/rtt/RangingResult;)V

    invoke-interface {v0, p0, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingResult(Lcom/android/ranging/rtt/backend/RttDevice;Lcom/android/ranging/rtt/backend/RttRangingPosition;)V

    goto :goto_109

    :catchall_107
    move-exception p0

    goto :goto_114

    .line 181
    :cond_109
    :goto_109
    monitor-exit v1
    :try_end_10a
    .catchall {:try_start_ea .. :try_end_10a} :catchall_107

    .line 182
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "callback onRangingResult"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 181
    :goto_114
    :try_start_114
    monitor-exit v1
    :try_end_115
    .catchall {:try_start_114 .. :try_end_115} :catchall_107

    throw p0

    .line 184
    :cond_116
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received PeerHandle is unknown. lastPeerHandle = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmPeerHandle(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/PeerHandle;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", gotPeerHandle = "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_13a
    :goto_13a
    const/4 p1, 0x3

    .line 131
    invoke-virtual {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;->onRangingFailure(I)V

    return-void
.end method
