.class public abstract Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"


# static fields
.field private static final BOUNDARY_PATTERN:Ljava/util/regex/Pattern;

.field private static final CHARSET_PATTERN:Ljava/util/regex/Pattern;

.field private static final CONTENT_DISPOSITION_ATTRIBUTE_PATTERN:Ljava/util/regex/Pattern;

.field private static final CONTENT_DISPOSITION_PATTERN:Ljava/util/regex/Pattern;

.field private static final CONTENT_TYPE_PATTERN:Ljava/util/regex/Pattern;

.field private static final LOG:Ljava/util/logging/Logger;


# instance fields
.field protected asyncRunner:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;

.field private final hostname:Ljava/lang/String;

.field private final myPort:I

.field private volatile myServerSocket:Ljava/net/ServerSocket;

.field private myThread:Ljava/lang/Thread;

.field private serverSocketFactory:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;

.field private tempFileManagerFactory:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;


# direct methods
.method static bridge synthetic -$$Nest$fgethostname(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->hostname:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmyPort(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myPort:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmyServerSocket(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Ljava/net/ServerSocket;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myServerSocket:Ljava/net/ServerSocket;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettempFileManagerFactory(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->tempFileManagerFactory:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG()Ljava/util/logging/Logger;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->LOG:Ljava/util/logging/Logger;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smsafeClose(Ljava/lang/Object;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->safeClose(Ljava/lang/Object;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 472
    const-string v0, "[ |\t]*(charset)[ |\t]*=[ |\t]*[\'|\"]?([^\"^\'^;]*)[\'|\"]?"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->CHARSET_PATTERN:Ljava/util/regex/Pattern;

    .line 476
    const-string v0, "[ |\t]*(boundary)[ |\t]*=[ |\t]*[\'|\"]?([^\"^\'^;]*)[\'|\"]?"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->BOUNDARY_PATTERN:Ljava/util/regex/Pattern;

    .line 523
    const-string v0, "([ |\t]*Content-Disposition[ |\t]*:)(.*)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->CONTENT_DISPOSITION_PATTERN:Ljava/util/regex/Pattern;

    .line 527
    const-string v0, "([ |\t]*content-type[ |\t]*:)(.*)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->CONTENT_TYPE_PATTERN:Ljava/util/regex/Pattern;

    .line 531
    const-string v0, "[ |\t]*([a-zA-Z]*)[ |\t]*=[ |\t]*[\'|\"]([^\"^\']*)[\'|\"]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->CONTENT_DISPOSITION_ATTRIBUTE_PATTERN:Ljava/util/regex/Pattern;

    .line 1659
    const-class v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->LOG:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 4

    .line 1821
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1789
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultServerSocketFactory;

    invoke-direct {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultServerSocketFactory;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->serverSocketFactory:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;

    .line 1822
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->hostname:Ljava/lang/String;

    .line 1823
    iput p2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myPort:I

    .line 1824
    new-instance p1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultTempFileManagerFactory;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultTempFileManagerFactory;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD-IA;)V

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->setTempFileManagerFactory(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;)V

    .line 1825
    new-instance p1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;

    invoke-direct {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->setAsyncRunner(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;)V

    return-void
.end method

.method protected static decodePercent(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1920
    :try_start_0
    const-string v0, "UTF8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    .line 1922
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->LOG:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v2, "Encoding not supported, ignored"

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/io/InputStream;J)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;
    .registers 11

    .line 1978
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/io/InputStream;J)V

    return-object v0
.end method

.method public static newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;
    .registers 7

    const/4 v0, 0x0

    if-nez p2, :cond_11

    .line 1986
    new-instance p2, Ljava/io/ByteArrayInputStream;

    new-array v0, v0, [B

    invoke-direct {p2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-wide/16 v0, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/io/InputStream;J)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object p0

    return-object p0

    .line 1990
    :cond_11
    :try_start_11
    const-string v1, "UTF-8"

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2
    :try_end_17
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_11 .. :try_end_17} :catch_18

    goto :goto_24

    :catch_18
    move-exception p2

    .line 1992
    sget-object v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->LOG:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v3, "encoding problem, responding nothing"

    invoke-virtual {v1, v2, v3, p2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1993
    new-array p2, v0, [B

    .line 1995
    :goto_24
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    array-length p2, p2

    int-to-long v1, p2

    invoke-static {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/io/InputStream;J)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object p0

    return-object p0
.end method

.method public static newFixedLengthResponse(Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;
    .registers 3

    .line 2003
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->OK:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const-string v1, "text/html"

    invoke-static {v0, v1, p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object p0

    return-object p0
.end method

.method private static final safeClose(Ljava/lang/Object;)V
    .registers 4

    if-eqz p0, :cond_32

    .line 1768
    :try_start_2
    instance-of v0, p0, Ljava/io/Closeable;

    if-eqz v0, :cond_c

    .line 1769
    check-cast p0, Ljava/io/Closeable;

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-void

    .line 1770
    :cond_c
    instance-of v0, p0, Ljava/net/Socket;

    if-eqz v0, :cond_16

    .line 1771
    check-cast p0, Ljava/net/Socket;

    invoke-virtual {p0}, Ljava/net/Socket;->close()V

    return-void

    .line 1772
    :cond_16
    instance-of v0, p0, Ljava/net/ServerSocket;

    if-eqz v0, :cond_20

    .line 1773
    check-cast p0, Ljava/net/ServerSocket;

    invoke-virtual {p0}, Ljava/net/ServerSocket;->close()V

    return-void

    .line 1775
    :cond_20
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown object to close"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_28} :catch_28

    :catch_28
    move-exception p0

    .line 1779
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->LOG:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v2, "Could not close"

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_32
    return-void
.end method


# virtual methods
.method protected createClientHandler(Ljava/net/Socket;Ljava/io/InputStream;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;
    .registers 5

    .line 1846
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p1, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Ljava/io/InputStream;Ljava/net/Socket;Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD-IA;)V

    return-object v0
.end method

.method protected createServerRunnable(I)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;
    .registers 4

    .line 1858
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;ILcom/android/wifi/x/fi/iki/elonen/NanoHTTPD-IA;)V

    return-object v0
.end method

.method public getHostname()Ljava/lang/String;
    .registers 1

    .line 1953
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->hostname:Ljava/lang/String;

    return-object p0
.end method

.method public getServerSocketFactory()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;
    .registers 1

    .line 1945
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->serverSocketFactory:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;

    return-object p0
.end method

.method public final isAlive()Z
    .registers 2

    .line 1941
    invoke-virtual {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->wasStarted()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myServerSocket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public abstract serve(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$IHTTPSession;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;
.end method

.method public setAsyncRunner(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;)V
    .registers 2

    .line 2064
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->asyncRunner:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;

    return-void
.end method

.method public setServerSocketFactory(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;)V
    .registers 2

    .line 1949
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->serverSocketFactory:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;

    return-void
.end method

.method public setTempFileManagerFactory(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;)V
    .registers 2

    .line 2074
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->tempFileManagerFactory:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;

    return-void
.end method

.method public start()V
    .registers 2

    const/16 v0, 0x1388

    .line 2084
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->start(I)V

    return-void
.end method

.method public start(I)V
    .registers 3

    const/4 v0, 0x1

    .line 2091
    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->start(IZ)V

    return-void
.end method

.method public start(IZ)V
    .registers 5

    .line 2105
    invoke-virtual {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->getServerSocketFactory()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;->create()Ljava/net/ServerSocket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myServerSocket:Ljava/net/ServerSocket;

    .line 2106
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myServerSocket:Ljava/net/ServerSocket;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 2108
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->createServerRunnable(I)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;

    move-result-object p1

    .line 2109
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myThread:Ljava/lang/Thread;

    .line 2110
    invoke-virtual {v0, p2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2111
    iget-object p2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myThread:Ljava/lang/Thread;

    const-string v0, "NanoHttpd Main Listener"

    invoke-virtual {p2, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 2112
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 2113
    :catchall_2a
    :goto_2a
    invoke-static {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->-$$Nest$fgethasBinded(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;)Z

    move-result p0

    if-nez p0, :cond_3c

    invoke-static {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->-$$Nest$fgetbindException(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;)Ljava/io/IOException;

    move-result-object p0

    if-nez p0, :cond_3c

    const-wide/16 v0, 0xa

    .line 2115
    :try_start_38
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_2a

    goto :goto_2a

    .line 2122
    :cond_3c
    invoke-static {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->-$$Nest$fgetbindException(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;)Ljava/io/IOException;

    move-result-object p0

    if-nez p0, :cond_43

    return-void

    .line 2123
    :cond_43
    invoke-static {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;->-$$Nest$fgetbindException(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerRunnable;)Ljava/io/IOException;

    move-result-object p0

    throw p0
.end method

.method public stop()V
    .registers 4

    .line 2132
    :try_start_0
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myServerSocket:Ljava/net/ServerSocket;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->safeClose(Ljava/lang/Object;)V

    .line 2133
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->asyncRunner:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;

    invoke-interface {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;->closeAll()V

    .line 2134
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myThread:Ljava/lang/Thread;

    if-eqz p0, :cond_11

    .line 2135
    invoke-virtual {p0}, Ljava/lang/Thread;->join()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    :cond_11
    return-void

    :catch_12
    move-exception p0

    .line 2138
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->LOG:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v2, "Could not stop all connections"

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected useGzipWhenAccepted(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;)Z
    .registers 2

    .line 1933
    invoke-virtual {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->getMimeType()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_18

    invoke-virtual {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->getMimeType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string p1, "text/"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public final wasStarted()Z
    .registers 2

    .line 2143
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myServerSocket:Ljava/net/ServerSocket;

    if-eqz v0, :cond_a

    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->myThread:Ljava/lang/Thread;

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method
