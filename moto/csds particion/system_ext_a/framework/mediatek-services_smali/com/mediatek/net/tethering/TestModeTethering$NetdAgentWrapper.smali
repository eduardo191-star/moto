.class abstract Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;
.super Ljava/lang/Object;
.source "TestModeTethering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/net/tethering/TestModeTethering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "NetdAgentWrapper"
.end annotation


# static fields
.field private static sInstance:Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;-><init>()V

    return-void
.end method

.method public static declared-synchronized getNetdAgentWrapper()Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;
    .registers 5

    const-class v0, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;

    monitor-enter v0

    .line 143
    :try_start_3
    sget-object v1, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;->sInstance:Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;

    if-nez v1, :cond_68

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lvendor/mediatek/hardware/netdagent/INetdagents;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/default"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 145
    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 144
    invoke-static {v1}, Lvendor/mediatek/hardware/netdagent/INetdagents$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object v1

    .line 146
    .local v1, "aidlInstance":Lvendor/mediatek/hardware/netdagent/INetdagents;
    if-eqz v1, :cond_2e

    .line 147
    new-instance v2, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentAidlWrapper;

    invoke-direct {v2, v1}, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentAidlWrapper;-><init>(Lvendor/mediatek/hardware/netdagent/INetdagents;)V

    sput-object v2, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;->sInstance:Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;

    goto :goto_68

    .line 149
    :cond_2e
    const-string v2, "MCSS-Tethering"

    const-string v3, "No AIDL found, try HIDL instead"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    invoke-static {}, Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;->getService()Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;

    move-result-object v2

    .line 151
    .local v2, "hidlInstance":Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;
    if-eqz v2, :cond_43

    .line 152
    new-instance v3, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentHidlWrapper;

    invoke-direct {v3, v2}, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentHidlWrapper;-><init>(Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;)V

    sput-object v3, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;->sInstance:Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;

    goto :goto_68

    .line 154
    :cond_43
    const-string v3, "MCSS-Tethering"

    const-string v4, "No AIDL or HIDL INetdAgent found"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_4a} :catch_4f
    .catchall {:try_start_3 .. :try_end_4a} :catchall_4d

    goto :goto_68

    .line 161
    .end local v1    # "aidlInstance":Lvendor/mediatek/hardware/netdagent/INetdagents;
    .end local v2    # "hidlInstance":Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;
    :goto_4b
    monitor-exit v0

    return-object v1

    :catchall_4d
    move-exception v1

    goto :goto_68

    .line 158
    :catch_4f
    move-exception v1

    .line 159
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_50
    const-string v2, "MCSS-Tethering"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNetdAgentWrapper: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_68
    .catchall {:try_start_50 .. :try_end_68} :catchall_4d

    .line 161
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_68
    :goto_68
    :try_start_68
    sget-object v1, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;->sInstance:Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;
    :try_end_6a
    .catchall {:try_start_68 .. :try_end_6a} :catchall_6b

    goto :goto_4b

    .line 142
    :catchall_6b
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public abstract dispatchNetdagentCmd(Ljava/lang/String;)Z
.end method
