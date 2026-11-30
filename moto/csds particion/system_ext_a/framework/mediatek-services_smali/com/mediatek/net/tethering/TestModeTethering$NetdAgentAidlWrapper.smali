.class Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentAidlWrapper;
.super Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;
.source "TestModeTethering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/net/tethering/TestModeTethering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetdAgentAidlWrapper"
.end annotation


# instance fields
.field private final mNetdAgent:Lvendor/mediatek/hardware/netdagent/INetdagents;


# direct methods
.method public constructor <init>(Lvendor/mediatek/hardware/netdagent/INetdagents;)V
    .registers 3
    .param p1, "agent"    # Lvendor/mediatek/hardware/netdagent/INetdagents;

    .line 169
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;-><init>(Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper-IA;)V

    .line 170
    iput-object p1, p0, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentAidlWrapper;->mNetdAgent:Lvendor/mediatek/hardware/netdagent/INetdagents;

    .line 171
    return-void
.end method


# virtual methods
.method public dispatchNetdagentCmd(Ljava/lang/String;)Z
    .registers 5
    .param p1, "cmd"    # Ljava/lang/String;

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentAidlWrapper;->mNetdAgent:Lvendor/mediatek/hardware/netdagent/INetdagents;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/netdagent/INetdagents;->dispatchNetdagentCmd(Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 177
    :catch_7
    move-exception v0

    .line 178
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dispatchNetdagentCmd[AIDL]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MCSS-Tethering"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    const/4 v1, 0x0

    return v1
.end method
