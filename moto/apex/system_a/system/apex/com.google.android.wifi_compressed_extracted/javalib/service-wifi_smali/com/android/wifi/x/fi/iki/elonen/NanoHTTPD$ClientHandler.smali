.class public Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final acceptSocket:Ljava/net/Socket;

.field private final inputStream:Ljava/io/InputStream;

.field final synthetic this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Ljava/io/InputStream;Ljava/net/Socket;)V
    .registers 4

    .line 171
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput-object p2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->inputStream:Ljava/io/InputStream;

    .line 173
    iput-object p3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->acceptSocket:Ljava/net/Socket;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Ljava/io/InputStream;Ljava/net/Socket;Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Ljava/io/InputStream;Ljava/net/Socket;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 177
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->inputStream:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 178
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->acceptSocket:Ljava/net/Socket;

    invoke-static {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    return-void
.end method

.method public run()V
    .registers 9

    const/4 v1, 0x0

    .line 185
    :try_start_1
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->acceptSocket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_7} :catch_49
    .catchall {:try_start_1 .. :try_end_7} :catchall_47

    .line 186
    :try_start_7
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$fgettempFileManagerFactory(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;->create()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;

    move-result-object v4

    .line 187
    new-instance v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;

    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->inputStream:Ljava/io/InputStream;

    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->acceptSocket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/net/InetAddress;)V

    .line 188
    :goto_20
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->acceptSocket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_32

    .line 189
    invoke-virtual {v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->execute()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_2b} :catch_2f
    .catchall {:try_start_7 .. :try_end_2b} :catchall_2c

    goto :goto_20

    :catchall_2c
    move-exception v0

    move-object v1, v6

    goto :goto_6d

    :catch_2f
    move-exception v0

    move-object v1, v6

    goto :goto_4a

    .line 203
    :cond_32
    invoke-static {v6}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 204
    :goto_35
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->inputStream:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 205
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->acceptSocket:Ljava/net/Socket;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 206
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    iget-object v0, v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->asyncRunner:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;

    invoke-interface {v0, p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;->closed(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;)V

    return-void

    :catchall_47
    move-exception v0

    goto :goto_6d

    :catch_49
    move-exception v0

    .line 199
    :goto_4a
    :try_start_4a
    instance-of v2, v0, Ljava/net/SocketException;

    if-eqz v2, :cond_5a

    const-string v2, "NanoHttpd Shutdown"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_69

    :cond_5a
    instance-of v2, v0, Ljava/net/SocketTimeoutException;

    if-nez v2, :cond_69

    .line 200
    invoke-static {}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$sfgetLOG()Ljava/util/logging/Logger;

    move-result-object v2

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v4, "Communication with the client broken"

    invoke-virtual {v2, v3, v4, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_69
    .catchall {:try_start_4a .. :try_end_69} :catchall_47

    .line 203
    :cond_69
    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    goto :goto_35

    :goto_6d
    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 204
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->inputStream:Ljava/io/InputStream;

    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 205
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->acceptSocket:Ljava/net/Socket;

    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 206
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    iget-object v1, v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->asyncRunner:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;

    invoke-interface {v1, p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;->closed(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;)V

    .line 207
    throw v0
.end method
