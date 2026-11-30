.class Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$1;
.super Landroid/os/RemoteCallbackList;
.source "NetworkPolicyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/RemoteCallbackList<",
        "Lcom/mediatek/networkpolicymanager/INOSListener;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 110
    invoke-direct {p0}, Landroid/os/RemoteCallbackList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic whitelist onCallbackDied(Landroid/os/IInterface;Ljava/lang/Object;)V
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

    .line 110
    check-cast p1, Lcom/mediatek/networkpolicymanager/INOSListener;

    invoke-virtual {p0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$1;->onCallbackDied(Lcom/mediatek/networkpolicymanager/INOSListener;Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist onCallbackDied(Lcom/mediatek/networkpolicymanager/INOSListener;Ljava/lang/Object;)V
    .registers 10
    .param p1, "l"    # Lcom/mediatek/networkpolicymanager/INOSListener;
    .param p2, "cookie"    # Ljava/lang/Object;

    .line 113
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 114
    const/4 v1, 0x1

    .line 115
    .local v1, "s":Z
    :try_start_6
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 116
    .local v2, "b":Landroid/os/Bundle;
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 117
    .local v3, "ifname":Ljava/lang/String;
    const-string v4, "apkcapability"

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const-string v4, "apkpid"

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;

    move-result-object v5

    .line 119
    invoke-virtual {v5, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 118
    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    const-string v4, "apkuid"

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;

    move-result-object v5

    move-object v6, p2

    check-cast v6, Ljava/lang/Integer;

    .line 121
    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 120
    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    const-string v4, "interfacename"

    .line 123
    const-string v5, "default"

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_58

    const/4 v5, 0x0

    goto :goto_59

    :cond_58
    move-object v5, v3

    .line 122
    :goto_59
    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    const-string v4, "requestsource"

    const-string v5, "platformprotect"

    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_72

    .line 126
    const/4 v1, 0x0

    goto :goto_8a

    .line 128
    :cond_72
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v5

    move-object v6, p2

    check-cast v6, Ljava/lang/Integer;

    .line 129
    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5, v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->stopMonitor(ILandroid/os/Bundle;)V

    .line 132
    :goto_8a
    if-eqz p1, :cond_a1

    .line 133
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerHashSet()Ljava/util/HashSet;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 137
    :cond_a1
    if-eqz p2, :cond_d5

    .line 138
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidVersions()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidOperFlag()Landroid/util/ArrayMap;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    :cond_d5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCallbackDied: FW l-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", pid-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object v5, p2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", s-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", size("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;

    move-result-object v5

    .line 145
    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;

    move-result-object v5

    .line 146
    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidVersions()Landroid/util/ArrayMap;

    move-result-object v5

    .line 147
    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerHashSet()Ljava/util/HashSet;

    move-result-object v5

    .line 148
    invoke-virtual {v5}, Ljava/util/HashSet;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsPidOperFlag()Landroid/util/ArrayMap;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 144
    invoke-static {v4}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 150
    .end local v1    # "s":Z
    .end local v2    # "b":Landroid/os/Bundle;
    .end local v3    # "ifname":Ljava/lang/String;
    monitor-exit v0

    .line 151
    return-void

    .line 150
    :catchall_19a
    move-exception v1

    monitor-exit v0
    :try_end_19c
    .catchall {:try_start_6 .. :try_end_19c} :catchall_19a

    throw v1
.end method
