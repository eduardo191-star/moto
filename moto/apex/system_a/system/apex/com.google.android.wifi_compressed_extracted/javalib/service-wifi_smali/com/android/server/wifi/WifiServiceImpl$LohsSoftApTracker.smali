.class final Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;
.super Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;
.source "WifiServiceImpl.java"


# instance fields
.field private mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

.field private mCurrentWs:Landroid/os/WorkSource;

.field private mIsExclusive:Z

.field private final mLocalOnlyHotspotRequests:Ljava/util/HashMap;

.field private mLohsInterfaceMode:I

.field private mLohsInterfaceName:Ljava/lang/String;

.field private mPidRestartingLohsFor:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$7wsRS2ekVqONN2rn83hV0flQQj8(Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->lambda$start$0(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;ILcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->start(ILcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)I

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 3

    .line 2874
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;-><init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/WifiServiceImpl-IA;)V

    .line 2877
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    .line 2882
    iput-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    const/4 p1, 0x0

    .line 2889
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mIsExclusive:Z

    .line 2892
    iput-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mCurrentWs:Landroid/os/WorkSource;

    const/4 p1, -0x1

    .line 2898
    iput p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    .line 2901
    iput p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/WifiServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;-><init>(Lcom/android/server/wifi/WifiServiceImpl;)V

    return-void
.end method

.method private synthetic lambda$start$0(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V
    .registers 2

    .line 3073
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->startForFirstRequestLocked(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V

    return-void
.end method

.method private sendHotspotFailedMessageToAllLOHSRequestInfoEntriesLocked(I)V
    .registers 4

    .line 2991
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;

    .line 2993
    :try_start_16
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->sendHotspotFailedMessage(I)V

    .line 2994
    invoke-virtual {v1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->unlinkDeathRecipient()V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1c} :catch_a

    goto :goto_a

    .line 3001
    :cond_1d
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    const/4 p1, -0x1

    .line 3002
    iput p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    return-void
.end method

.method private sendHotspotStartedMessageToAllLOHSRequestInfoEntriesLocked()V
    .registers 4

    .line 3182
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    if-nez v0, :cond_c

    .line 3183
    const-string p0, "WifiService"

    const-string v0, "lohs.sendHotspotStartedMessageToAllLOHSRequestInfoEntriesLocked mActiveConfig is null"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3187
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;

    .line 3189
    :try_start_22
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    invoke-virtual {v2}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->sendHotspotStartedMessage(Landroid/net/wifi/SoftApConfiguration;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_2b} :catch_16

    goto :goto_16

    :cond_2c
    return-void
.end method

.method private sendHotspotStoppedMessageToAllLOHSRequestInfoEntriesLocked()V
    .registers 3

    .line 3013
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;

    .line 3015
    :try_start_16
    invoke-virtual {v1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->sendHotspotStoppedMessage()V

    .line 3016
    invoke-virtual {v1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->unlinkDeathRecipient()V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1c} :catch_a

    goto :goto_a

    .line 3023
    :cond_1d
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method private start(ILcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)I
    .registers 13

    .line 3030
    const-string v0, "Receive multiple LOHS requestors,, requestIsExclusive: "

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    monitor-enter v1

    .line 3032
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_106

    .line 3040
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-nez v2, :cond_c3

    .line 3041
    invoke-virtual {p2}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getCustomConfig()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    const/4 v5, 0x1

    if-eqz v2, :cond_24

    move v2, v5

    goto :goto_25

    :cond_24
    move v2, v4

    .line 3042
    :goto_25
    iget-object v6, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v6}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v6

    .line 3043
    invoke-virtual {p2}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getWorkSource()Landroid/os/WorkSource;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result v6

    .line 3044
    iget-object v7, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v7}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v7

    iget-object v8, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mCurrentWs:Landroid/os/WorkSource;

    .line 3045
    invoke-virtual {v7, v8}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result v7

    .line 3046
    iget-object v8, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    if-eqz v8, :cond_59

    .line 3047
    invoke-virtual {v8}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v8

    if-eq v8, v5, :cond_59

    goto :goto_5a

    :catchall_56
    move-exception p0

    goto/16 :goto_11d

    :cond_59
    move v5, v4

    .line 3049
    :goto_5a
    const-string v8, "WifiService"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", mIsExclusive: "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mIsExclusive:Z

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", currentWsPriority: "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", newRequestorWsPriority: "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v2, :cond_b2

    .line 3054
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mIsExclusive:Z

    if-nez v0, :cond_b2

    if-lt v7, v6, :cond_90

    if-eqz v5, :cond_90

    goto :goto_b2

    .line 3061
    :cond_90
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    if-eqz v5, :cond_c3

    .line 3064
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object v0

    const-string v2, "Restarting LOHS to default band for new requestor"

    invoke-interface {v0, v2}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    .line 3065
    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 3066
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLohsSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->stopAll()V

    .line 3067
    iput p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    goto :goto_c3

    .line 3057
    :cond_b2
    :goto_b2
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object p0

    const-string p1, "Cannot share with existing LOHS request due to custom config"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    .line 3058
    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 3059
    monitor-exit v1

    return v3

    .line 3071
    :cond_c3
    :goto_c3
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 3072
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V

    const-string v3, "LohsSoftApTracker#start"

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    goto :goto_fb

    .line 3076
    :cond_dc
    iget v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I
    :try_end_de
    .catchall {:try_start_5 .. :try_end_de} :catchall_56

    if-ne v0, v3, :cond_fb

    .line 3080
    :try_start_e0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object v0

    const-string v2, "LOHS already up, trigger onStarted callback"

    invoke-interface {v0, v2}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 3081
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->sendHotspotStartedMessage(Landroid/net/wifi/SoftApConfiguration;)V
    :try_end_f8
    .catch Landroid/os/RemoteException; {:try_start_e0 .. :try_end_f8} :catch_f9
    .catchall {:try_start_e0 .. :try_end_f8} :catchall_56

    goto :goto_fb

    .line 3083
    :catch_f9
    :try_start_f9
    monitor-exit v1

    return v3

    .line 3086
    :cond_fb
    :goto_fb
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3087
    monitor-exit v1

    return v4

    .line 3033
    :cond_106
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object p0

    const-string p1, "caller already has an active request"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 3034
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Caller already has an active LocalOnlyHotspot request"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3088
    :goto_11d
    monitor-exit v1
    :try_end_11e
    .catchall {:try_start_f9 .. :try_end_11e} :catchall_56

    throw p0
.end method

.method private startForFirstRequestLocked(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V
    .registers 12

    .line 3093
    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getWorkSource()Landroid/os/WorkSource;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mCurrentWs:Landroid/os/WorkSource;

    .line 3094
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mCurrentWs:Landroid/os/WorkSource;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object v0

    .line 3095
    invoke-virtual {v0}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result v0

    .line 3096
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_45

    .line 3097
    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getCustomConfig()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    if-eqz v1, :cond_2d

    const/4 v1, 0x4

    if-lt v0, v1, :cond_2d

    goto :goto_2e

    :cond_2d
    move v2, v3

    :goto_2e
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mIsExclusive:Z

    .line 3099
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object v1

    const-string v2, "Starting LOHS with a customized config, currentWsPriority is %"

    invoke-interface {v1, v2}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v1

    int-to-long v4, v0

    .line 3100
    invoke-interface {v1, v4, v5}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    goto :goto_4f

    .line 3102
    :cond_45
    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getCustomConfig()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    if-eqz v0, :cond_4c

    goto :goto_4d

    :cond_4c
    move v2, v3

    :goto_4d
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mIsExclusive:Z

    .line 3104
    :goto_4f
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLohsSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object v7

    .line 3105
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiApConfigStore(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiApConfigStore;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    .line 3106
    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getCustomConfig()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    iget-boolean v4, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mIsExclusive:Z

    .line 3105
    invoke-virtual {v0, v1, v2, v7, v4}, Lcom/android/server/wifi/WifiApConfigStore;->generateLocalOnlyHotspotConfig(Landroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Z)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v6

    .line 3108
    new-instance v4, Lcom/android/server/wifi/SoftApModeConfiguration;

    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v0

    .line 3110
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v5, 0x2

    invoke-direct/range {v4 .. v9}, Lcom/android/server/wifi/SoftApModeConfiguration;-><init>(ILandroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/net/TetheringManager$TetheringRequest;)V

    iput-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 3112
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getWorkSource()Landroid/os/WorkSource;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, v4, p1, v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mstartSoftApInternal(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;Landroid/net/wifi/ISoftApCallback;)Z

    move-result p1

    if-nez p1, :cond_9f

    .line 3113
    new-instance p1, Landroid/net/wifi/SoftApState;

    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 3115
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTetheringRequest()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v0

    const/16 v2, 0xe

    invoke-direct {p1, v2, v3, v0, v1}, Landroid/net/wifi/SoftApState;-><init>(IILandroid/net/TetheringManager$TetheringRequest;Ljava/lang/String;)V

    .line 3113
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->onStateChanged(Landroid/net/wifi/SoftApState;)V

    :cond_9f
    return-void
.end method

.method private stopIfEmptyLocked()V
    .registers 3

    .line 3163
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v0, 0x0

    .line 3164
    iput-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mActiveConfig:Lcom/android/server/wifi/SoftApModeConfiguration;

    const/4 v1, 0x0

    .line 3165
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mIsExclusive:Z

    .line 3166
    iput-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mCurrentWs:Landroid/os/WorkSource;

    .line 3167
    iput-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    const/4 v0, -0x1

    .line 3168
    iput v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    .line 3169
    iput v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    .line 3170
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mstopSoftApInternal(Lcom/android/server/wifi/WifiServiceImpl;I)V

    :cond_1d
    return-void
.end method


# virtual methods
.method public checkCallbackPermission(Ljava/lang/Object;)Z
    .registers 5

    .line 2905
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 2909
    :cond_8
    instance-of v0, p1, Landroid/content/AttributionSource;

    if-nez v0, :cond_d

    return v1

    .line 2912
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p0

    check-cast p1, Landroid/content/AttributionSource;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "WifiService "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2915
    const-class v2, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#checkCallbackPermission"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2912
    invoke-virtual {p0, p1, v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public onStateChanged(Landroid/net/wifi/SoftApState;)V
    .registers 8

    .line 3199
    const-string v0, "lohs.onStateChanged: "

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    monitor-enter v1

    .line 3200
    :try_start_5
    const-string v2, "WifiService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3201
    invoke-virtual {p1}, Landroid/net/wifi/SoftApState;->getState()I

    move-result v0

    .line 3202
    invoke-virtual {p1}, Landroid/net/wifi/SoftApState;->getFailureReasonInternal()I

    move-result v2

    const/16 v3, 0xe

    const/4 v4, 0x2

    const/4 v5, -0x1

    if-ne v0, v3, :cond_35

    const/4 v0, 0x1

    if-ne v2, v0, :cond_28

    move v4, v0

    .line 3214
    :cond_28
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotFailedMessageToAllLOHSRequestInfoEntriesLocked(I)V

    .line 3216
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    invoke-virtual {p0, v0, v5}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->updateInterfaceIpState(Ljava/lang/String;I)V

    .line 3219
    iput v5, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    goto :goto_61

    :catchall_33
    move-exception p0

    goto :goto_6b

    :cond_35
    const/16 v2, 0xa

    if-eq v0, v2, :cond_49

    const/16 v2, 0xb

    if-ne v0, v2, :cond_3e

    goto :goto_49

    :cond_3e
    const/16 v2, 0xc

    if-ne v0, v2, :cond_61

    .line 3242
    iget v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    if-eq v0, v5, :cond_61

    .line 3245
    iput v5, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    goto :goto_61

    .line 3225
    :cond_49
    :goto_49
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    if-eqz v0, :cond_55

    iget v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    if-ne v0, v4, :cond_55

    .line 3228
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotStoppedMessageToAllLOHSRequestInfoEntriesLocked()V

    goto :goto_5c

    .line 3233
    :cond_55
    iget v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mPidRestartingLohsFor:I

    if-ne v0, v5, :cond_5c

    .line 3235
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotFailedMessageToAllLOHSRequestInfoEntriesLocked(I)V

    .line 3240
    :cond_5c
    :goto_5c
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    invoke-virtual {p0, v0, v5}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->updateInterfaceIpState(Ljava/lang/String;I)V

    .line 3248
    :cond_61
    :goto_61
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->setState(Landroid/net/wifi/SoftApState;)V

    .line 3249
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->notifyRegisterOnStateChanged(Landroid/os/RemoteCallbackList;Landroid/net/wifi/SoftApState;)V

    .line 3250
    monitor-exit v1

    return-void

    :goto_6b
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_5 .. :try_end_6c} :catchall_33

    throw p0
.end method

.method public stopAll()V
    .registers 3

    .line 3123
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    monitor-enter v0

    .line 3124
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    const/4 v1, 0x3

    .line 3129
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotFailedMessageToAllLOHSRequestInfoEntriesLocked(I)V

    .line 3131
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->stopIfEmptyLocked()V

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_17

    .line 3133
    :cond_15
    :goto_15
    monitor-exit v0

    return-void

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_13

    throw p0
.end method

.method public stopByPid(I)V
    .registers 4

    .line 3140
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    monitor-enter v0

    .line 3141
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;

    if-nez p1, :cond_15

    .line 3142
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    goto :goto_1d

    .line 3143
    :cond_15
    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->unlinkDeathRecipient()V

    .line 3144
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->stopIfEmptyLocked()V

    .line 3145
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_13

    throw p0
.end method

.method public stopByRequest(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V
    .registers 4

    .line 3152
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    monitor-enter v0

    .line 3153
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_26

    .line 3154
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object p0

    const-string p1, "LocalOnlyHotspotRequestInfo not found to remove"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 3155
    monitor-exit v0

    return-void

    :catchall_24
    move-exception p0

    goto :goto_2b

    .line 3157
    :cond_26
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->stopIfEmptyLocked()V

    .line 3158
    monitor-exit v0

    return-void

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_24

    throw p0
.end method

.method public updateInterfaceIpState(Ljava/lang/String;I)V
    .registers 9

    .line 2919
    const-string v0, "Unexpected IP mode change on "

    const-string v1, "updateInterfaceIpState: ifaceName="

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    monitor-enter v2

    .line 2920
    :try_start_7
    const-string v3, "WifiService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " mode="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " previous LOHS mode= "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, -0x1

    const/4 v3, 0x0

    if-eq p2, v1, :cond_b9

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz p2, :cond_8f

    if-eq p2, v4, :cond_6d

    if-eq p2, v5, :cond_4f

    .line 2978
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object p0

    const-string p1, "updateInterfaceIpState: unknown mode %"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->warn(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    int-to-long p1, p2

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    goto/16 :goto_c7

    :catchall_4c
    move-exception p0

    goto/16 :goto_c9

    .line 2926
    :cond_4f
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLocalOnlyHotspotRequests:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_65

    .line 2928
    const-string p1, "WifiService"

    const-string p2, "Starting LOHS without any requests?"

    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2929
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0, v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mstopSoftApInternal(Lcom/android/server/wifi/WifiServiceImpl;I)V

    .line 2930
    monitor-exit v2

    return-void

    .line 2933
    :cond_65
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    .line 2934
    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    .line 2935
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotStartedMessageToAllLOHSRequestInfoEntriesLocked()V

    goto :goto_c7

    .line 2938
    :cond_6d
    iget-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_c7

    .line 2945
    const-string p2, "WifiService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2946
    iput-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    .line 2947
    iput v1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    const/4 p1, 0x3

    .line 2948
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotFailedMessageToAllLOHSRequestInfoEntriesLocked(I)V

    goto :goto_c7

    :cond_8f
    if-nez p1, :cond_9e

    .line 2955
    iput-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    .line 2956
    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    .line 2957
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotFailedMessageToAllLOHSRequestInfoEntriesLocked(I)V

    .line 2959
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mstopSoftApInternal(Lcom/android/server/wifi/WifiServiceImpl;I)V

    goto :goto_c7

    .line 2960
    :cond_9e
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_b3

    .line 2961
    iput-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    .line 2962
    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    .line 2963
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->sendHotspotFailedMessageToAllLOHSRequestInfoEntriesLocked(I)V

    .line 2965
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0, v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mstopSoftApInternal(Lcom/android/server/wifi/WifiServiceImpl;I)V

    goto :goto_c7

    .line 2968
    :cond_b3
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0, v4}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mstopSoftApInternal(Lcom/android/server/wifi/WifiServiceImpl;I)V

    goto :goto_c7

    :cond_b9
    if-eqz p1, :cond_c3

    .line 2972
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c7

    .line 2973
    :cond_c3
    iput-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceName:Ljava/lang/String;

    .line 2974
    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->mLohsInterfaceMode:I

    .line 2980
    :cond_c7
    :goto_c7
    monitor-exit v2

    return-void

    :goto_c9
    monitor-exit v2
    :try_end_ca
    .catchall {:try_start_7 .. :try_end_ca} :catchall_4c

    throw p0
.end method
