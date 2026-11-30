.class Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;
.super Ljava/lang/Thread;
.source "MtkDataNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->enableVolteIotFirewall(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

.field final synthetic blacklist val$enable:Z

.field final synthetic blacklist val$ifc:Ljava/lang/String;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/data/MtkDataNetwork;
    .param p2, "arg0"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 353
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    iput-boolean p3, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->val$enable:Z

    iput-object p4, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->val$ifc:Ljava/lang/String;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 6

    .line 356
    :try_start_0
    const-string v0, ""

    .line 357
    .local v0, "cmd":Ljava/lang/String;
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->val$enable:Z

    if-eqz v1, :cond_14

    .line 358
    const-string v1, "netdagent firewall set_volte_nsiot_firewall %s"

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->val$ifc:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    goto :goto_21

    .line 360
    :cond_14
    const-string v1, "netdagent firewall clear_volte_nsiot_firewall %s"

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->val$ifc:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 362
    :goto_21
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cmd:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->-$$Nest$mlogDbg(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;)V

    .line 363
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->-$$Nest$mgetNetdagentAidlInstance(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;)Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object v1

    .line 364
    .local v1, "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    if-nez v1, :cond_5b

    .line 365
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    const-string v3, "aidl: netdagentAidl is null"

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->-$$Nest$mlogDbg(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;)V

    .line 372
    invoke-static {}, Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;->getService()Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;

    move-result-object v2

    .line 373
    .local v2, "agent":Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;
    if-nez v2, :cond_56

    .line 374
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    const-string v4, "agnent is null"

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->-$$Nest$mlogDbg(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;)V

    .line 375
    return-void

    .line 377
    :cond_56
    invoke-interface {v2, v0}, Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;->dispatchNetdagentCmd(Ljava/lang/String;)Z

    .line 380
    nop

    .end local v0    # "cmd":Ljava/lang/String;
    .end local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    .end local v2    # "agent":Lvendor/mediatek/hardware/netdagent/V1_0/INetdagent;
    goto :goto_7f

    .line 367
    .restart local v0    # "cmd":Ljava/lang/String;
    .restart local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :cond_5b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    const-string v3, "aidl: netdagentAidl setIotFirewall"

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->-$$Nest$mlogDbg(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;)V

    .line 368
    invoke-interface {v1, v0}, Lvendor/mediatek/hardware/netdagent/INetdagents;->dispatchNetdagentCmd(Ljava/lang/String;)Z
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_65} :catch_66

    .line 369
    return-void

    .line 378
    .end local v0    # "cmd":Ljava/lang/String;
    .end local v1    # "netdagentAidl":Lvendor/mediatek/hardware/netdagent/INetdagents;
    :catch_66
    move-exception v0

    .line 379
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enableVolteIotFirewall:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->-$$Nest$mlogDbg(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;)V

    .line 381
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_7f
    return-void
.end method
