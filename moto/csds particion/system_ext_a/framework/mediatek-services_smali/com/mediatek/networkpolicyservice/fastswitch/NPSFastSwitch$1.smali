.class Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$1;
.super Landroid/os/RemoteCallbackList;
.source "NPSFastSwitch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/RemoteCallbackList<",
        "Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 82
    invoke-direct {p0}, Landroid/os/RemoteCallbackList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onCallbackDied(Landroid/os/IInterface;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 82
    check-cast p1, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;

    invoke-virtual {p0, p1, p2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$1;->onCallbackDied(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Ljava/lang/Object;)V

    return-void
.end method

.method public onCallbackDied(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Ljava/lang/Object;)V
    .registers 9
    .param p1, "l"    # Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .param p2, "cookie"    # Ljava/lang/Object;

    .line 85
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 90
    const/4 v1, 0x1

    .line 91
    .local v1, "s":Z
    :try_start_6
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 92
    .local v2, "b":Landroid/os/Bundle;
    const-string v3, "apkcapability"

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v3, "apkpid"

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v3, "apkuid"

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-string v3, "interfacename"

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v3, "requestsource"

    const-string v4, "fwservice"

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_63

    .line 98
    const/4 v1, 0x0

    goto :goto_82

    .line 100
    :cond_63
    new-instance v3, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/String;

    .line 101
    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {v3, v4, v5, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 106
    .local v3, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    const/4 v4, 0x0

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->stopMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 109
    .end local v3    # "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :goto_82
    if-eqz p1, :cond_99

    .line 110
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerSource()Landroid/util/ArrayMap;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    :cond_99
    if-eqz p2, :cond_d7

    .line 115
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidVersions()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidListeners()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidOperFlag()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    :cond_d7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCallbackDied: l-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", pid-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", send-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", size("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;

    move-result-object v4

    .line 123
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsListenerSource()Landroid/util/ArrayMap;

    move-result-object v4

    .line 124
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidVersions()Landroid/util/ArrayMap;

    move-result-object v4

    .line 125
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;

    move-result-object v4

    .line 126
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidListeners()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsPidOperFlag()Landroid/util/ArrayMap;

    move-result-object v4

    .line 127
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 122
    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 128
    .end local v1    # "s":Z
    .end local v2    # "b":Landroid/os/Bundle;
    monitor-exit v0

    .line 129
    return-void

    .line 128
    :catchall_1ae
    move-exception v1

    monitor-exit v0
    :try_end_1b0
    .catchall {:try_start_6 .. :try_end_1b0} :catchall_1ae

    throw v1
.end method
