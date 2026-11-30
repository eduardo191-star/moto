.class Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$2;
.super Ljava/lang/Object;
.source "NPSFastSwitch.java"

# interfaces
.implements Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNativeFastSwitchServiceDied()V
    .registers 6

    .line 163
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 164
    :try_start_5
    const-string v1, "[FastSwitch]: onNativeFastSwitchServiceDied, notify and clear listeners"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 165
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfputsInited(Z)V

    .line 166
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 167
    .local v1, "n":I
    const/4 v2, 0x1

    if-ge v1, v2, :cond_20

    .line 168
    const-string v2, "[FastSwitch]: onNativeFastSwitchServiceDied, No IFastSwitchListener"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 169
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_8a

    return-void

    .line 173
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v1, :cond_7d

    .line 174
    :try_start_23
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: onNativeFastSwitchServiceDied: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v4

    .line 175
    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 174
    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 176
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;

    .line 177
    invoke-interface {v3}, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;->onNativeFastSwitchServiceDied()V
    :try_end_62
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_62} :catch_65
    .catchall {:try_start_23 .. :try_end_62} :catchall_8a

    .line 173
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 179
    .end local v2    # "i":I
    :catch_65
    move-exception v2

    .line 180
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_66
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: onNativeFastSwitchServiceDied fail: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_7e

    .line 181
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_7d
    nop

    .line 182
    :goto_7e
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 183
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smremoveAllIFastSwitchListenerFromRemoteCallbackList()V

    .line 184
    .end local v1    # "n":I
    monitor-exit v0

    .line 185
    return-void

    .line 184
    :catchall_8a
    move-exception v1

    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_66 .. :try_end_8c} :catchall_8a

    throw v1
.end method
