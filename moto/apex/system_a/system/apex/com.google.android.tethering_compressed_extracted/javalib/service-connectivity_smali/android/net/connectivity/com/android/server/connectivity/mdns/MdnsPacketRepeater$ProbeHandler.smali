.class final Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;
.super Landroid/os/Handler;
.source "MdnsPacketRepeater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ProbeHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;Landroid/os/Looper;)V
    .registers 3

    .line 98
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    .line 99
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 15

    .line 104
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 105
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;

    .line 107
    invoke-interface {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;->getNumSends()I

    move-result v2

    if-lt v0, v2, :cond_1e

    .line 108
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

    move-result-object p1

    if-eqz p1, :cond_dc

    .line 109
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

    move-result-object p0

    invoke-interface {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;->onFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;)V

    return-void

    .line 114
    :cond_1e
    invoke-interface {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;->getPacket(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move-result-object v2

    .line 115
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmEnableDebugLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 116
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Sending packets for iteration "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " out of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-interface {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;->getNumSends()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " for ID "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p1, Landroid/os/Message;->what:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 116
    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 122
    :cond_57
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$sfgetALL_ADDRS()[Ljava/net/InetSocketAddress;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_5f
    if-ge v6, v4, :cond_8a

    aget-object v8, v3, v6

    .line 124
    :try_start_63
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmReplySender(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    move-result-object v9

    invoke-virtual {v9, v2, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->sendNow(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;)I

    move-result v8
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_6d} :catch_6f

    add-int/2addr v7, v8

    goto :goto_87

    :catch_6f
    move-exception v9

    .line 126
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Error sending packet to "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8, v9}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_87
    add-int/lit8 v6, v6, 0x1

    goto :goto_5f

    :cond_8a
    add-int/lit8 v2, v0, 0x1

    .line 132
    invoke-interface {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;->getNumSends()I

    move-result v3

    if-lt v2, v3, :cond_9a

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

    move-result-object v3

    if-eqz v3, :cond_cb

    .line 136
    :cond_9a
    invoke-interface {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;->getDelayMs(I)J

    move-result-wide v3

    .line 137
    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1, v2, v5, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 138
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmEnableDebugLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Z

    move-result p1

    if-eqz p1, :cond_cb

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Scheduled next packet in "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 142
    :cond_cb
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

    move-result-object p1

    if-eqz p1, :cond_dc

    .line 143
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$ProbeHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;->-$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;

    move-result-object p0

    invoke-interface {p0, v0, v1, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;->onSent(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;I)V

    :cond_dc
    return-void
.end method
