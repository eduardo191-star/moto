.class Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;
.super Landroid/os/Handler;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NsdHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/os/Looper;)V
    .registers 3

    .line 1115
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    .line 1116
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 1121
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 1122
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_da

    const/4 v3, 0x6

    if-eq v1, v3, :cond_d0

    const/16 v3, 0x9

    if-eq v1, v3, :cond_c0

    const/16 v2, 0xc

    if-eq v1, v2, :cond_b6

    const/16 v2, 0xf

    if-eq v1, v2, :cond_ac

    const/16 v2, 0x1b

    if-eq v1, v2, :cond_a2

    const/16 v2, 0x1f

    if-eq v1, v2, :cond_98

    packed-switch v1, :pswitch_data_e4

    packed-switch v1, :pswitch_data_f6

    .line 1160
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unhandled "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NsdService"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1147
    :pswitch_38
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleInjectProxyOffloadEngineResponse(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;)V

    return-void

    .line 1144
    :pswitch_42
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleUnregisterOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/android/net/nsd/IOffloadEngine;)V

    return-void

    .line 1142
    :pswitch_4c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleRegisterOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;)V

    return-void

    .line 1133
    :pswitch_56
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleStopResolution(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void

    .line 1141
    :pswitch_60
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p0, v1, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleMdnsDiscoveryManagerEvent(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/Object;)Z

    return-void

    .line 1152
    :pswitch_6a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleUnregisterClient(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;)V

    return-void

    .line 1150
    :pswitch_74
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleRegisterClient(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;)V

    return-void

    .line 1139
    :pswitch_7e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p0, v1, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleMDnsServiceEvent(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/Object;)Z

    return-void

    .line 1158
    :pswitch_88
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleDaemonStartup(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void

    .line 1154
    :pswitch_92
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleDaemonCleanup(Landroid/net/connectivity/com/android/server/NsdService;)V

    return-void

    .line 1137
    :cond_98
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleUnregisterServiceCallback(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void

    .line 1135
    :cond_a2
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleRegisterServiceCallback(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void

    .line 1131
    :cond_ac
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleResolveService(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void

    .line 1129
    :cond_b6
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleUnregisterService(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void

    .line 1127
    :cond_c0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v2, :cond_c7

    goto :goto_c8

    :cond_c7
    const/4 v2, 0x0

    :goto_c8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;

    invoke-static {p0, v0, v2, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleRegisterService(Landroid/net/connectivity/com/android/server/NsdService;IZLandroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;)V

    return-void

    .line 1125
    :cond_d0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleStopDiscovery(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void

    .line 1123
    :cond_da
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleDiscoverServices(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;)V

    return-void

    :pswitch_data_e4
    .packed-switch 0x12
        :pswitch_92
        :pswitch_88
        :pswitch_7e
        :pswitch_74
        :pswitch_6a
        :pswitch_60
        :pswitch_56
    .end packed-switch

    :pswitch_data_f6
    .packed-switch 0x21
        :pswitch_4c
        :pswitch_42
        :pswitch_38
    .end packed-switch
.end method

.method sendMessage(IIILjava/lang/Object;)V
    .registers 5

    .line 1166
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
