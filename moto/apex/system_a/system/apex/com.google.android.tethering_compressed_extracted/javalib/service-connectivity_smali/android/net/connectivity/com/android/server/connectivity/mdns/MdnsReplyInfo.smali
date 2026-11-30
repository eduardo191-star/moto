.class public final Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;
.super Ljava/lang/Object;
.source "MdnsReplyInfo.java"


# instance fields
.field public final additionalAnswers:Ljava/util/List;

.field public final answers:Ljava/util/List;

.field public final destination:Ljava/net/InetSocketAddress;

.field public final knownAnswers:Ljava/util/List;

.field public final sendDelayMs:J

.field public final source:Ljava/net/InetSocketAddress;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;JLjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;Ljava/util/List;)V
    .registers 8

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->answers:Ljava/util/List;

    .line 48
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->additionalAnswers:Ljava/util/List;

    .line 49
    iput-wide p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->sendDelayMs:J

    .line 50
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->destination:Ljava/net/InetSocketAddress;

    .line 51
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->source:Ljava/net/InetSocketAddress;

    .line 52
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->knownAnswers:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{MdnsReplyInfo: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->source:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->destination:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", answers: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->answers:Ljava/util/List;

    .line 58
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", additionalAnswers: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->additionalAnswers:Ljava/util/List;

    .line 59
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", knownAnswers: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->knownAnswers:Ljava/util/List;

    .line 60
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sendDelayMs "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;->sendDelayMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
