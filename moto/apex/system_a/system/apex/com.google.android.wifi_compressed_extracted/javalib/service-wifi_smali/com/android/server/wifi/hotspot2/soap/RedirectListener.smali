.class public Lcom/android/server/wifi/hotspot2/soap/RedirectListener;
.super Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;
.source "RedirectListener.java"


# static fields
.field static final USER_TIMEOUT_MILLIS:I = 0x927c0


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mPath:Ljava/lang/String;

.field private mRedirectCallback:Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;

.field private final mServerUrl:Ljava/net/URL;

.field private mTimeOutTask:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$04MU8eTe1XMuKbTAF5NGtX6Psjo(Lcom/android/server/wifi/hotspot2/soap/RedirectListener;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$ANJ43O6qiFvoCIcMPv3R1iJUGrc(Lcom/android/server/wifi/hotspot2/soap/RedirectListener;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->lambda$startServer$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$BtrOh3-E80WIaxhG4XYIBLQ0zZk(Ljava/net/ServerSocket;)Ljava/net/ServerSocket;
    .registers 1

    .line 97
    invoke-virtual {p0}, Ljava/net/ServerSocket;->close()V

    .line 98
    new-instance p0, Ljava/net/ServerSocket;

    invoke-direct {p0}, Ljava/net/ServerSocket;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$rwynT5wfqSng8CdWal9OnI3kfZs(Lcom/android/server/wifi/hotspot2/soap/RedirectListener;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->lambda$stopServer$3()V

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;-><init>(Ljava/lang/String;I)V

    .line 75
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    .line 77
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "rnd"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v2, 0x24

    invoke-static {v0, v2}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mPath:Ljava/lang/String;

    .line 78
    new-instance v1, Ljava/net/URL;

    const-string v2, "http"

    invoke-virtual {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->getHostname()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, p2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mServerUrl:Ljava/net/URL;

    .line 79
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mHandler:Landroid/os/Handler;

    .line 80
    new-instance p1, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hotspot2/soap/RedirectListener;)V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mTimeOutTask:Ljava/lang/Runnable;

    return-void
.end method

.method public static createInstance(Landroid/os/Looper;)Lcom/android/server/wifi/hotspot2/soap/RedirectListener;
    .registers 5

    .line 92
    :try_start_0
    new-instance v0, Ljava/net/ServerSocket;

    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    .line 93
    new-instance v1, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v2

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;-><init>(Landroid/os/Looper;I)V

    .line 94
    new-instance p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda3;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda3;-><init>(Ljava/net/ServerSocket;)V

    invoke-virtual {v1, p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->setServerSocketFactory(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;)V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1c} :catch_1d

    return-object v1

    :catch_1d
    move-exception p0

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fails to create an instance: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PasspointRedirectListener"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mRedirectCallback:Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;

    invoke-interface {p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;->onRedirectTimedOut()V

    return-void
.end method

.method private synthetic lambda$startServer$2()V
    .registers 3

    .line 132
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->start()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unable to start redirect listener: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PasspointRedirectListener"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$stopServer$3()V
    .registers 1

    .line 154
    invoke-virtual {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->stop()V

    return-void
.end method


# virtual methods
.method public getServerUrl()Ljava/net/URL;
    .registers 1

    .line 173
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mServerUrl:Ljava/net/URL;

    return-object p0
.end method

.method public isServerAlive()Z
    .registers 1

    .line 164
    invoke-virtual {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->isAlive()Z

    move-result p0

    return p0
.end method

.method public serve(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$IHTTPSession;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;
    .registers 5

    .line 181
    invoke-interface {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$IHTTPSession;->getMethod()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    move-result-object v0

    sget-object v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->GET:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v2, ""

    if-ne v0, v1, :cond_2c

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mServerUrl:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$IHTTPSession;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    goto :goto_2c

    .line 185
    :cond_1b
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mTimeOutTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 186
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mRedirectCallback:Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;

    invoke-interface {p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;->onRedirectReceived()V

    .line 187
    invoke-static {v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->newFixedLengthResponse(Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object p0

    return-object p0

    .line 182
    :cond_2c
    :goto_2c
    sget-object p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_FOUND:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const-string p1, "text/html"

    invoke-static {p0, p1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object p0

    return-object p0
.end method

.method public startServer(Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;Landroid/os/Handler;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    if-nez p2, :cond_7

    return v0

    .line 124
    :cond_7
    invoke-virtual {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 125
    const-string p0, "PasspointRedirectListener"

    const-string p1, "redirect listener is already running"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 128
    :cond_15
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mRedirectCallback:Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;

    .line 130
    new-instance p1, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/soap/RedirectListener;)V

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 137
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mTimeOutTask:Ljava/lang/Runnable;

    const-wide/32 v0, 0x927c0

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p0, 0x1

    return p0
.end method

.method public stopServer(Landroid/os/Handler;)V
    .registers 4

    .line 147
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mTimeOutTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 148
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->mTimeOutTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_11
    if-nez p1, :cond_14

    goto :goto_22

    .line 153
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->isServerAlive()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 154
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hotspot2/soap/RedirectListener;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_22
    :goto_22
    return-void
.end method
