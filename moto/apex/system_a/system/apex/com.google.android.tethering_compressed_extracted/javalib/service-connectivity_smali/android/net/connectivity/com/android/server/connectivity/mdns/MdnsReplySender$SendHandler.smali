.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;
.super Landroid/os/Handler;
.source "MdnsReplySender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SendHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/os/Looper;)V
    .registers 3

    .line 266
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    .line 267
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 10

    .line 273
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->-$$Nest$fgetmMdnsFeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isKnownAnswerSuppressionEnabled()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 276
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/net/InetSocketAddress;

    .line 277
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->-$$Nest$fgetmSrcReplies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;

    goto :goto_21

    .line 279
    :cond_1d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;

    :goto_21
    if-nez p1, :cond_2f

    .line 283
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    const-string p1, "Unknown reply info."

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    return-void

    .line 287
    :cond_2f
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sending "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    .line 291
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-object v5, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->answers:Ljava/util/List;

    .line 293
    iget-object v7, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->additionalAnswers:Ljava/util/List;

    const v3, 0x8400

    move-object v6, v4

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(ILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 297
    :try_start_53
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->destination:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->sendNow(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;)I
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_5a} :catch_5b

    return-void

    :catch_5b
    move-exception v0

    move-object p1, v0

    .line 299
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$SendHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    const-string v0, "Error sending MDNS response"

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
