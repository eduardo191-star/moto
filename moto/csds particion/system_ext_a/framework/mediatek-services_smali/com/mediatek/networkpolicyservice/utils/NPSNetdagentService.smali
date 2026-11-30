.class public Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;
.super Ljava/lang/Object;
.source "NPSNetdagentService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NPSNetdagentService"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInterfaceHash()Ljava/lang/String;
    .registers 4

    .line 146
    const/4 v0, 0x0

    .line 148
    .local v0, "h":Ljava/lang/String;
    :try_start_1
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getNetdagentAidlInstance()Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object v1

    .line 149
    .local v1, "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    if-nez v1, :cond_d

    .line 150
    const-string v2, "aidl: getInterfaceHash netdagentAidl is null"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 158
    .end local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    goto :goto_40

    .line 152
    .restart local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :cond_d
    invoke-interface {v1}, Lvendor/mediatek/hardware/netdagent/INetdagents;->getInterfaceHash()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "aidl: getInterfaceHash netdagentAidl, h: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->logd(Ljava/lang/String;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_28} :catch_29

    .line 154
    return-object v0

    .line 156
    .end local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :catch_29
    move-exception v1

    .line 157
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get netdagent service(hash) exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 161
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_40
    const-string v0, "0123456789012345678901234567890123456789"

    .line 162
    const-string v1, "hidl: getInterfaceHash netdagentAidl, default = 0123456789"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->logi(Ljava/lang/String;)V

    .line 163
    return-object v0
.end method

.method public static getInterfaceVersion()I
    .registers 5

    .line 114
    const/4 v0, 0x0

    .line 116
    .local v0, "ver":I
    const/4 v1, 0x0

    :try_start_2
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getNetdagentAidlInstance()Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object v2

    .line 117
    .local v2, "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    if-nez v2, :cond_e

    .line 118
    const-string v3, "aidl: getInterfaceVersion netdagentAidl is null"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 131
    .end local v2    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    goto :goto_5b

    .line 120
    .restart local v2    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :cond_e
    invoke-interface {v2}, Lvendor/mediatek/hardware/netdagent/INetdagents;->getInterfaceVersion()I

    move-result v3
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_12} :catch_44

    move v0, v3

    .line 121
    const-string v3, "aidl: getInterfaceVersion netdagentAidl, ver: "

    if-lez v0, :cond_2f

    .line 122
    :try_start_17
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->logd(Ljava/lang/String;)V

    .line 123
    const/high16 v1, 0x10000

    add-int/2addr v1, v0

    return v1

    .line 125
    :cond_2f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_43} :catch_44

    .line 126
    return v1

    .line 129
    .end local v2    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :catch_44
    move-exception v2

    .line 130
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get netdagent service(ver) exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 134
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_5b
    const/4 v0, 0x1

    .line 135
    const-string v2, "hidl: getInterfaceVersion netdagentAidl, default = 1"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->logi(Ljava/lang/String;)V

    .line 136
    if-lez v0, :cond_66

    shl-int/lit8 v1, v0, 0x10

    add-int/2addr v1, v0

    :cond_66
    return v1
.end method

.method private static getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 176
    const/4 v0, 0x3

    .line 183
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private static getNetdagentAidlInstance()Lvendor/mediatek/hardware/netdagent/INetdagents;
    .registers 3

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lvendor/mediatek/hardware/netdagent/INetdagents;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 65
    invoke-static {v0}, Lvendor/mediatek/hardware/netdagent/INetdagents$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object v0

    .line 67
    .local v0, "netdagentInstance":Lvendor/mediatek/hardware/netdagent/INetdagents;
    if-nez v0, :cond_3d

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "aidl: getNetdagentInstance, get"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lvendor/mediatek/hardware/netdagent/INetdagents;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "aidl service failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 71
    :cond_3d
    return-object v0
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSNetdagentService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSNetdagentService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    return-void
.end method

.method private static loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSNetdagentService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    return-void
.end method

.method private static logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSNetdagentService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    return-void
.end method

.method public static sendNetdagentCommand(Ljava/lang/String;)Z
    .registers 7
    .param p0, "cmd"    # Ljava/lang/String;

    .line 81
    const/4 v0, 0x0

    .line 84
    .local v0, "res":Z
    :try_start_1
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getNetdagentAidlInstance()Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object v1
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_5} :catch_63

    .line 85
    .local v1, "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    const-string v2, ", res: "

    if-nez v1, :cond_3f

    .line 86
    :try_start_9
    const-string v3, "aidl: netdagentAidl is null"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 93
    invoke-static {}, Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;->getService()Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;

    move-result-object v3

    .line 94
    .local v3, "netagent":Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;
    if-nez v3, :cond_1b

    .line 95
    const-string v2, "hidl: netagent is null"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 96
    const/4 v2, 0x0

    return v2

    .line 98
    :cond_1b
    invoke-interface {v3, p0}, Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;->dispatchNetdagentCmd(Ljava/lang/String;)Z

    move-result v4

    move v0, v4

    .line 99
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "hidl: Netdagent Command: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->logd(Ljava/lang/String;)V

    .line 102
    .end local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    .end local v3    # "netagent":Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;
    goto :goto_7a

    .line 88
    .restart local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :cond_3f
    invoke-interface {v1, p0}, Lvendor/mediatek/hardware/netdagent/INetdagents;->dispatchNetdagentCmd(Ljava/lang/String;)Z

    move-result v3

    move v0, v3

    .line 89
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "aidl: Netdagent Command: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->logd(Ljava/lang/String;)V
    :try_end_62
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_62} :catch_63

    .line 90
    return v0

    .line 100
    .end local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :catch_63
    move-exception v1

    .line 101
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get netdagent service(sendcmd) exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->loge(Ljava/lang/String;)V

    .line 103
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_7a
    return v0
.end method
