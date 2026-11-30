.class public Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"

# interfaces
.implements Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$IHTTPSession;


# instance fields
.field private cookies:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;

.field private headers:Ljava/util/Map;

.field private final inputStream:Ljava/io/BufferedInputStream;

.field private method:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field private final outputStream:Ljava/io/OutputStream;

.field private parms:Ljava/util/Map;

.field private protocolVersion:Ljava/lang/String;

.field private queryParameterString:Ljava/lang/String;

.field private remoteIp:Ljava/lang/String;

.field private rlen:I

.field private splitbyte:I

.field private final tempFileManager:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;

.field final synthetic this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/net/InetAddress;)V
    .registers 6

    .line 575
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 576
    iput-object p2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->tempFileManager:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;

    .line 577
    new-instance p1, Ljava/io/BufferedInputStream;

    const/16 p2, 0x2000

    invoke-direct {p1, p3, p2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    .line 578
    iput-object p4, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    .line 579
    invoke-virtual {p5}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result p1

    if-nez p1, :cond_28

    invoke-virtual {p5}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result p1

    if-eqz p1, :cond_1f

    goto :goto_28

    :cond_1f
    invoke-virtual {p5}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2a

    :cond_28
    :goto_28
    const-string p1, "127.0.0.1"

    :goto_2a
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->remoteIp:Ljava/lang/String;

    .line 580
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    return-void
.end method

.method private decodeHeader(Ljava/io/BufferedReader;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V
    .registers 10

    .line 589
    :try_start_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 594
    :cond_7
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-direct {v1, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 595
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_a8

    .line 599
    const-string v0, "method"

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 601
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 605
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x3f

    .line 608
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_40

    add-int/lit8 v4, v2, 0x1

    .line 610
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->decodeParms(Ljava/lang/String;Ljava/util/Map;)V

    .line 611
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->decodePercent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_44

    .line 613
    :cond_40
    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->decodePercent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 620
    :goto_44
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 621
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->protocolVersion:Ljava/lang/String;

    goto :goto_60

    .line 623
    :cond_51
    const-string v0, "HTTP/1.1"

    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->protocolVersion:Ljava/lang/String;

    .line 624
    invoke-static {}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$sfgetLOG()Ljava/util/logging/Logger;

    move-result-object p0

    sget-object v0, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v1, "no protocol version specified, strange. Assuming HTTP/1.1."

    invoke-virtual {p0, v0, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 626
    :goto_60
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    :goto_64
    if-eqz p0, :cond_98

    .line 627
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_98

    const/16 v0, 0x3a

    .line 628
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_93

    .line 630
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p4, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    :cond_93
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    goto :goto_64

    .line 635
    :cond_98
    const-string p0, "uri"

    invoke-interface {p2, p0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 602
    :cond_9e
    new-instance p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;

    sget-object p1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->BAD_REQUEST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const-string p2, "BAD REQUEST: Missing URI. Usage: GET /example/file.html"

    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;Ljava/lang/String;)V

    throw p0

    .line 596
    :cond_a8
    new-instance p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;

    sget-object p1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->BAD_REQUEST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const-string p2, "BAD REQUEST: Syntax error. Usage: GET /example/file.html"

    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;Ljava/lang/String;)V

    throw p0
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b2} :catch_b2

    :catch_b2
    move-exception p0

    .line 637
    new-instance p1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;

    sget-object p2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->INTERNAL_ERROR:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "SERVER INTERNAL ERROR: IOException: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3, p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;Ljava/lang/String;Ljava/lang/Exception;)V

    throw p1
.end method

.method private decodeParms(Ljava/lang/String;Ljava/util/Map;)V
    .registers 6

    .line 744
    const-string v0, ""

    if-nez p1, :cond_7

    .line 745
    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->queryParameterString:Ljava/lang/String;

    return-void

    .line 749
    :cond_7
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->queryParameterString:Ljava/lang/String;

    .line 750
    new-instance p0, Ljava/util/StringTokenizer;

    const-string v1, "&"

    invoke-direct {p0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    :goto_10
    invoke-virtual {p0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_49

    .line 752
    invoke-virtual {p0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x3d

    .line 753
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_3d

    const/4 v2, 0x0

    .line 755
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->decodePercent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->decodePercent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 757
    :cond_3d
    invoke-static {p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->decodePercent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_49
    return-void
.end method

.method private findHeaderEnd([BI)I
    .registers 10

    const/4 p0, 0x0

    move v0, p0

    :goto_2
    add-int/lit8 v1, v0, 0x1

    if-ge v1, p2, :cond_2e

    .line 888
    aget-byte v2, p1, v0

    const/16 v3, 0xd

    const/16 v4, 0xa

    if-ne v2, v3, :cond_23

    aget-byte v5, p1, v1

    if-ne v5, v4, :cond_23

    add-int/lit8 v5, v0, 0x3

    if-ge v5, p2, :cond_23

    add-int/lit8 v6, v0, 0x2

    aget-byte v6, p1, v6

    if-ne v6, v3, :cond_23

    aget-byte v3, p1, v5

    if-ne v3, v4, :cond_23

    add-int/lit8 v0, v0, 0x4

    return v0

    :cond_23
    if-ne v2, v4, :cond_2c

    .line 893
    aget-byte v2, p1, v1

    if-ne v2, v4, :cond_2c

    add-int/lit8 v0, v0, 0x2

    return v0

    :cond_2c
    move v0, v1

    goto :goto_2

    :cond_2e
    return p0
.end method


# virtual methods
.method public execute()V
    .registers 11

    .line 764
    const-string v0, "text/plain"

    const-string v1, "connection"

    const-string v2, "NanoHttpd Shutdown"

    const/16 v3, 0x2000

    const/4 v4, 0x0

    .line 771
    :try_start_9
    new-array v5, v3, [B

    const/4 v6, 0x0

    .line 772
    iput v6, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->splitbyte:I

    .line 773
    iput v6, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->rlen:I

    .line 776
    iget-object v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v7, v3}, Ljava/io/BufferedInputStream;->mark(I)V
    :try_end_15
    .catch Ljava/net/SocketException; {:try_start_9 .. :try_end_15} :catch_45
    .catch Ljava/net/SocketTimeoutException; {:try_start_9 .. :try_end_15} :catch_42
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_15} :catch_3f
    .catch Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException; {:try_start_9 .. :try_end_15} :catch_3c
    .catchall {:try_start_9 .. :try_end_15} :catchall_39

    .line 778
    :try_start_15
    iget-object v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v7, v5, v6, v3}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v3
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1b} :catch_162
    .catchall {:try_start_15 .. :try_end_1b} :catchall_39

    const/4 v7, -0x1

    if-eq v3, v7, :cond_152

    :goto_1e
    if-lez v3, :cond_48

    .line 791
    :try_start_20
    iget v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->rlen:I

    add-int/2addr v7, v3

    iput v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->rlen:I

    .line 792
    invoke-direct {p0, v5, v7}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->findHeaderEnd([BI)I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->splitbyte:I

    if-lez v3, :cond_2e

    goto :goto_48

    .line 796
    :cond_2e
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    iget v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->rlen:I

    rsub-int v8, v7, 0x2000

    invoke-virtual {v3, v5, v7, v8}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v3

    goto :goto_1e

    :catchall_39
    move-exception v0

    goto/16 :goto_1ba

    :catch_3c
    move-exception v1

    goto/16 :goto_172

    :catch_3f
    move-exception v1

    goto/16 :goto_191

    :catch_42
    move-exception v0

    goto/16 :goto_1b8

    :catch_45
    move-exception v0

    goto/16 :goto_1b9

    .line 799
    :cond_48
    :goto_48
    iget v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->splitbyte:I

    iget v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->rlen:I

    if-ge v3, v7, :cond_5b

    .line 800
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->reset()V

    .line 801
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    iget v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->splitbyte:I

    int-to-long v7, v7

    invoke-virtual {v3, v7, v8}, Ljava/io/BufferedInputStream;->skip(J)J

    .line 804
    :cond_5b
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->parms:Ljava/util/Map;

    .line 805
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    if-nez v3, :cond_6e

    .line 806
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    goto :goto_71

    .line 808
    :cond_6e
    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 812
    :goto_71
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    new-instance v8, Ljava/io/ByteArrayInputStream;

    iget v9, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->rlen:I

    invoke-direct {v8, v5, v6, v9}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 815
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 816
    iget-object v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->parms:Ljava/util/Map;

    iget-object v8, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    invoke-direct {p0, v3, v5, v7, v8}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->decodeHeader(Ljava/io/BufferedReader;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    .line 818
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->remoteIp:Ljava/lang/String;

    if-eqz v3, :cond_a2

    .line 819
    iget-object v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    const-string v8, "remote-addr"

    invoke-interface {v7, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 820
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    const-string v7, "http-client-ip"

    iget-object v8, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->remoteIp:Ljava/lang/String;

    invoke-interface {v3, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 823
    :cond_a2
    const-string v3, "method"

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->lookup(Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->method:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    if-eqz v3, :cond_148

    .line 828
    const-string v3, "uri"

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->uri:Ljava/lang/String;

    .line 830
    new-instance v3, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;

    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    iget-object v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    invoke-direct {v3, v5, v7}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Ljava/util/Map;)V

    iput-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->cookies:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;

    .line 832
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 833
    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->protocolVersion:Ljava/lang/String;

    const-string v7, "HTTP/1.1"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v7, 0x1

    if-eqz v5, :cond_e6

    if-eqz v3, :cond_e4

    const-string v5, "(?i).*close.*"

    invoke-virtual {v3, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e6

    :cond_e4
    move v3, v7

    goto :goto_e7

    :cond_e6
    move v3, v6

    .line 840
    :goto_e7
    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-virtual {v5, p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->serve(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$IHTTPSession;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object v4

    if-eqz v4, :cond_13e

    .line 847
    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->headers:Ljava/util/Map;

    const-string v8, "accept-encoding"

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 848
    iget-object v8, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->cookies:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;

    invoke-virtual {v8, v4}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;->unloadQueue(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;)V

    .line 849
    iget-object v8, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->method:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    invoke-virtual {v4, v8}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->setRequestMethod(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;)V

    .line 850
    iget-object v8, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->this$0:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;

    invoke-virtual {v8, v4}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->useGzipWhenAccepted(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;)Z

    move-result v8

    if-eqz v8, :cond_116

    if-eqz v5, :cond_116

    const-string v8, "gzip"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_116

    move v6, v7

    :cond_116
    invoke-virtual {v4, v6}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->setGzipEncoding(Z)V

    .line 851
    invoke-virtual {v4, v3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->setKeepAlive(Z)V

    .line 852
    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v4, v5}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->send(Ljava/io/OutputStream;)V

    if-eqz v3, :cond_138

    .line 854
    const-string v3, "close"

    invoke-virtual {v4, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_12d
    .catch Ljava/net/SocketException; {:try_start_20 .. :try_end_12d} :catch_45
    .catch Ljava/net/SocketTimeoutException; {:try_start_20 .. :try_end_12d} :catch_42
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_12d} :catch_3f
    .catch Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException; {:try_start_20 .. :try_end_12d} :catch_3c
    .catchall {:try_start_20 .. :try_end_12d} :catchall_39

    if-nez v1, :cond_138

    .line 874
    invoke-static {v4}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 875
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->tempFileManager:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;

    invoke-interface {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;->clear()V

    return-void

    .line 855
    :cond_138
    :try_start_138
    new-instance v1, Ljava/net/SocketException;

    invoke-direct {v1, v2}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 845
    :cond_13e
    new-instance v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;

    sget-object v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->INTERNAL_ERROR:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const-string v3, "SERVER INTERNAL ERROR: Serve() returned a null response."

    invoke-direct {v1, v2, v3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;Ljava/lang/String;)V

    throw v1

    .line 825
    :cond_148
    new-instance v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;

    sget-object v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->BAD_REQUEST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const-string v3, "BAD REQUEST: Syntax error."

    invoke-direct {v1, v2, v3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;Ljava/lang/String;)V

    throw v1

    .line 786
    :cond_152
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 787
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 788
    new-instance v1, Ljava/net/SocketException;

    invoke-direct {v1, v2}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 780
    :catch_162
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->inputStream:Ljava/io/BufferedInputStream;

    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 781
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    invoke-static {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 782
    new-instance v1, Ljava/net/SocketException;

    invoke-direct {v1, v2}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_172
    .catch Ljava/net/SocketException; {:try_start_138 .. :try_end_172} :catch_45
    .catch Ljava/net/SocketTimeoutException; {:try_start_138 .. :try_end_172} :catch_42
    .catch Ljava/io/IOException; {:try_start_138 .. :try_end_172} :catch_3f
    .catch Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException; {:try_start_138 .. :try_end_172} :catch_3c
    .catchall {:try_start_138 .. :try_end_172} :catchall_39

    .line 870
    :goto_172
    :try_start_172
    invoke-virtual {v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;->getStatus()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object v0

    .line 871
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->send(Ljava/io/OutputStream;)V

    .line 872
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V
    :try_end_188
    .catchall {:try_start_172 .. :try_end_188} :catchall_39

    .line 874
    :goto_188
    invoke-static {v4}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 875
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->tempFileManager:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;

    invoke-interface {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;->clear()V

    goto :goto_1b7

    .line 866
    :goto_191
    :try_start_191
    sget-object v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->INTERNAL_ERROR:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SERVER INTERNAL ERROR: IOException: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->newFixedLengthResponse(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;

    move-result-object v0

    .line 867
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->send(Ljava/io/OutputStream;)V

    .line 868
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->outputStream:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    goto :goto_188

    :goto_1b7
    return-void

    .line 864
    :goto_1b8
    throw v0

    .line 859
    :goto_1b9
    throw v0
    :try_end_1ba
    .catchall {:try_start_191 .. :try_end_1ba} :catchall_39

    .line 874
    :goto_1ba
    invoke-static {v4}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    .line 875
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->tempFileManager:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;

    invoke-interface {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;->clear()V

    .line 876
    throw v0
.end method

.method public final getMethod()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;
    .registers 1

    .line 964
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->method:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    return-object p0
.end method

.method public final getUri()Ljava/lang/String;
    .registers 1

    .line 988
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$HTTPSession;->uri:Ljava/lang/String;

    return-object p0
.end method
