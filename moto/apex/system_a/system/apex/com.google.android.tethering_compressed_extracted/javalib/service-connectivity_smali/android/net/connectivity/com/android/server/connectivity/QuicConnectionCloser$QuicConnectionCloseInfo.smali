.class Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;
.super Ljava/lang/Object;
.source "QuicConnectionCloser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "QuicConnectionCloseInfo"
.end annotation


# instance fields
.field public final cookie:J

.field public final dst:Ljava/net/InetSocketAddress;

.field public final netId:I

.field public final payload:[B

.field public final src:Ljava/net/InetSocketAddress;

.field public final uid:I


# direct methods
.method constructor <init>(IIJLjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;[B)V
    .registers 8

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->uid:I

    .line 118
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->netId:I

    .line 119
    iput-wide p3, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->cookie:J

    .line 120
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->src:Ljava/net/InetSocketAddress;

    .line 121
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->dst:Ljava/net/InetSocketAddress;

    .line 122
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->payload:[B

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QuicConnectionCloseInfo{uid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->uid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", netId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->netId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cookie: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->cookie:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", src: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->src:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", dst: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->dst:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", payload length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->payload:[B

    array-length p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
