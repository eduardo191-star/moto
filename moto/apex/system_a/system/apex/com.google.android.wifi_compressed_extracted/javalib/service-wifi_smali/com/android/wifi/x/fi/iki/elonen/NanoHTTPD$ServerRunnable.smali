.class public Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private bindException:Ljava/io/IOException;

.field private hasBinded:Z

.field final synthetic this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

.field private final timeout:I


# direct methods
.method static bridge synthetic -$$Nest$fgetbindException(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;)Ljava/io/IOException;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->bindException:Ljava/io/IOException;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethasBinded(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->hasBinded:Z

    return p0
.end method

.method private constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;I)V
    .registers 3

    .line 1556
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1554
    iput-boolean p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->hasBinded:Z

    .line 1557
    iput p2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->timeout:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;ILcom/android/wifi/x/fi/iki/elonen/NanoHTTPD-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1563
    :try_start_0
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgetmyServerSocket(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Ljava/net/ServerSocket;

    move-result-object v0

    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgethostname(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_22

    new-instance v1, Ljava/net/InetSocketAddress;

    iget-object v2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgethostname(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgetmyPort(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    goto :goto_2d

    :catch_20
    move-exception v0

    goto :goto_6f

    :cond_22
    new-instance v1, Ljava/net/InetSocketAddress;

    iget-object v2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgetmyPort(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/net/InetSocketAddress;-><init>(I)V

    :goto_2d
    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V

    const/4 v0, 0x1

    .line 1564
    iput-boolean v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->hasBinded:Z
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_33} :catch_20

    .line 1571
    :cond_33
    :try_start_33
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgetmyServerSocket(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Ljava/net/ServerSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 1572
    iget v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->timeout:I

    if-lez v1, :cond_47

    .line 1573
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    goto :goto_47

    :catch_45
    move-exception v0

    goto :goto_57

    .line 1575
    :cond_47
    :goto_47
    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 1576
    iget-object v2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    iget-object v3, v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->asyncRunner:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;

    invoke-virtual {v2, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->createClientHandler(Ljava/net/Socket;Ljava/io/InputStream;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;

    move-result-object v0

    invoke-interface {v3, v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;->exec(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;)V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_56} :catch_45

    goto :goto_62

    .line 1578
    :goto_57
    invoke-static {}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$sfgetLOG()Ljava/util/logging/Logger;

    move-result-object v1

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v3, "Communication with the client broken"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1580
    :goto_62
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgetmyServerSocket(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Ljava/net/ServerSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_33

    return-void

    .line 1566
    :goto_6f
    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->bindException:Ljava/io/IOException;

    return-void
.end method
