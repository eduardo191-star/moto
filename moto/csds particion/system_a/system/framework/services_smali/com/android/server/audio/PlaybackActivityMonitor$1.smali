.class Lcom/android/server/audio/PlaybackActivityMonitor$1;
.super Landroid/os/Handler;
.source "PlaybackActivityMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/audio/PlaybackActivityMonitor;->initEventHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/audio/PlaybackActivityMonitor;


# direct methods
.method constructor <init>(Lcom/android/server/audio/PlaybackActivityMonitor;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/audio/PlaybackActivityMonitor;
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1680
    iput-object p1, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 1683
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_fa

    goto/16 :goto_f5

    .line 1718
    :pswitch_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/PersistableBundle;

    .line 1719
    .local v0, "formatExtras":Landroid/os/PersistableBundle;
    if-nez v0, :cond_17

    .line 1720
    const-string v1, "AS.PlaybackActivityMon"

    const-string v2, "Received format event with no extras"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1721
    goto/16 :goto_f5

    .line 1723
    :cond_17
    const-string v2, "android.media.extra.PLAYER_EVENT_SPATIALIZED"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 1725
    .local v2, "spatialized":Z
    const-string v3, "android.media.extra.PLAYER_EVENT_SAMPLE_RATE"

    invoke-virtual {v0, v3, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 1727
    .local v3, "sampleRate":I
    const-string v4, "android.media.extra.PLAYER_EVENT_CHANNEL_MASK"

    invoke-virtual {v0, v4, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 1729
    .local v4, "nativeChannelMask":I
    new-instance v5, Landroid/media/AudioPlaybackConfiguration$FormatInfo;

    invoke-direct {v5, v2, v4, v3}, Landroid/media/AudioPlaybackConfiguration$FormatInfo;-><init>(ZII)V

    .line 1732
    .local v5, "format":Landroid/media/AudioPlaybackConfiguration$FormatInfo;
    sget-object v6, Lcom/android/server/audio/PlaybackActivityMonitor;->sEventLogger:Lcom/android/server/utils/EventLogger;

    new-instance v7, Lcom/android/server/audio/PlaybackActivityMonitor$PlayerFormatEvent;

    iget v8, p1, Landroid/os/Message;->arg1:I

    invoke-direct {v7, v8, v5}, Lcom/android/server/audio/PlaybackActivityMonitor$PlayerFormatEvent;-><init>(ILandroid/media/AudioPlaybackConfiguration$FormatInfo;)V

    invoke-virtual {v6, v7}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 1735
    iget-object v6, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v6}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$fgetmPlayerLock(Lcom/android/server/audio/PlaybackActivityMonitor;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6

    .line 1736
    :try_start_41
    iget-object v7, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v7}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$fgetmPlayers(Lcom/android/server/audio/PlaybackActivityMonitor;)Ljava/util/HashMap;

    move-result-object v7

    iget v8, p1, Landroid/os/Message;->arg1:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/AudioPlaybackConfiguration;

    .line 1737
    .local v7, "apc":Landroid/media/AudioPlaybackConfiguration;
    monitor-exit v6
    :try_end_54
    .catchall {:try_start_41 .. :try_end_54} :catchall_67

    .line 1738
    nop

    nop

    if-eqz v7, :cond_f5

    invoke-virtual {v7, v5}, Landroid/media/AudioPlaybackConfiguration;->handleFormatEvent(Landroid/media/AudioPlaybackConfiguration$FormatInfo;)Z

    move-result v6

    if-nez v6, :cond_60

    .line 1739
    goto/16 :goto_f5

    .line 1742
    :cond_60
    iget-object v6, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v6, v1}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$mdispatchPlaybackChange(Lcom/android/server/audio/PlaybackActivityMonitor;Z)V

    .line 1743
    goto/16 :goto_f5

    .line 1737
    .end local v7    # "apc":Landroid/media/AudioPlaybackConfiguration;
    :catchall_67
    move-exception v1

    :try_start_68
    monitor-exit v6
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw v1

    .line 1696
    .end local v0    # "formatExtras":Landroid/os/PersistableBundle;
    .end local v2    # "spatialized":Z
    .end local v3    # "sampleRate":I
    .end local v4    # "nativeChannelMask":I
    .end local v5    # "format":Landroid/media/AudioPlaybackConfiguration$FormatInfo;
    :pswitch_6a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/PersistableBundle;

    .line 1697
    .local v0, "extras":Landroid/os/PersistableBundle;
    if-nez v0, :cond_79

    .line 1698
    const-string v1, "AS.PlaybackActivityMon"

    const-string v2, "Received mute event with no extras"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1699
    goto/16 :goto_f5

    .line 1701
    :cond_79
    const-string v2, "android.media.extra.PLAYER_EVENT_MUTE"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 1703
    .local v2, "eventValue":I
    iget-object v3, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v3}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$fgetmPlayerLock(Lcom/android/server/audio/PlaybackActivityMonitor;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1704
    :try_start_86
    iget v4, p1, Landroid/os/Message;->arg1:I

    .line 1706
    .local v4, "piid":I
    sget-object v5, Lcom/android/server/audio/PlaybackActivityMonitor;->sEventLogger:Lcom/android/server/utils/EventLogger;

    new-instance v6, Lcom/android/server/audio/PlaybackActivityMonitor$PlayerEvent;

    const/4 v7, 0x7

    invoke-direct {v6, v4, v7, v2}, Lcom/android/server/audio/PlaybackActivityMonitor$PlayerEvent;-><init>(III)V

    invoke-virtual {v5, v6}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 1709
    iget-object v5, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v5}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$fgetmPlayers(Lcom/android/server/audio/PlaybackActivityMonitor;)Ljava/util/HashMap;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/media/AudioPlaybackConfiguration;

    .line 1710
    .local v5, "apc":Landroid/media/AudioPlaybackConfiguration;
    if-eqz v5, :cond_ab

    invoke-virtual {v5, v2}, Landroid/media/AudioPlaybackConfiguration;->handleMutedEvent(I)Z

    move-result v6

    if-nez v6, :cond_ac

    :cond_ab
    goto :goto_b5

    .line 1713
    :cond_ac
    iget-object v6, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v6, v1}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$mdispatchPlaybackChange(Lcom/android/server/audio/PlaybackActivityMonitor;Z)V

    .line 1714
    .end local v4    # "piid":I
    .end local v5    # "apc":Landroid/media/AudioPlaybackConfiguration;
    monitor-exit v3

    .line 1715
    goto :goto_f5

    .line 1714
    :catchall_b3
    move-exception v1

    goto :goto_b7

    .line 1711
    .restart local v4    # "piid":I
    .restart local v5    # "apc":Landroid/media/AudioPlaybackConfiguration;
    :goto_b5
    monitor-exit v3

    goto :goto_f5

    .line 1714
    .end local v4    # "piid":I
    .end local v5    # "apc":Landroid/media/AudioPlaybackConfiguration;
    :goto_b7
    monitor-exit v3
    :try_end_b8
    .catchall {:try_start_86 .. :try_end_b8} :catchall_b3

    throw v1

    .line 1685
    .end local v0    # "extras":Landroid/os/PersistableBundle;
    .end local v2    # "eventValue":I
    :pswitch_b9
    sget-object v0, Lcom/android/server/audio/PlaybackActivityMonitor;->sEventLogger:Lcom/android/server/utils/EventLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Timeout for muting waiting for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/media/AudioDeviceAttributes;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", unmuting"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AS.PlaybackActivityMon"

    invoke-virtual {v0, v2, v1, v3}, Lcom/android/server/utils/EventLogger;->enqueueAndLog(Ljava/lang/String;ILjava/lang/String;)V

    .line 1688
    iget-object v0, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v0}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$fgetmPlayerLock(Lcom/android/server/audio/PlaybackActivityMonitor;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1689
    :try_start_e1
    iget-object v1, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v1}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$munmutePlayersExpectingDevice(Lcom/android/server/audio/PlaybackActivityMonitor;)V

    .line 1690
    monitor-exit v0
    :try_end_e7
    .catchall {:try_start_e1 .. :try_end_e7} :catchall_f6

    .line 1691
    iget-object v0, p0, Lcom/android/server/audio/PlaybackActivityMonitor$1;->this$0:Lcom/android/server/audio/PlaybackActivityMonitor;

    invoke-static {v0}, Lcom/android/server/audio/PlaybackActivityMonitor;->-$$Nest$fgetmMuteAwaitConnectionTimeoutCb(Lcom/android/server/audio/PlaybackActivityMonitor;)Ljava/util/function/Consumer;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/media/AudioDeviceAttributes;

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 1692
    nop

    .line 1747
    :cond_f5
    :goto_f5
    return-void

    .line 1690
    :catchall_f6
    move-exception v1

    :try_start_f7
    monitor-exit v0
    :try_end_f8
    .catchall {:try_start_f7 .. :try_end_f8} :catchall_f6

    throw v1

    nop

    :pswitch_data_fa
    .packed-switch 0x1
        :pswitch_b9
        :pswitch_6a
        :pswitch_8
    .end packed-switch
.end method
