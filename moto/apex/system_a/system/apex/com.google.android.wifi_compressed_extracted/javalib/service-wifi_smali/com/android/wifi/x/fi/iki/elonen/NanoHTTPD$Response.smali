.class public Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private chunkedTransfer:Z

.field private contentLength:J

.field private data:Ljava/io/InputStream;

.field private encodeAsGzip:Z

.field private final header:Ljava/util/Map;

.field private keepAlive:Z

.field private mimeType:Ljava/lang/String;

.field private requestMethod:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field private status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;


# direct methods
.method protected constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;Ljava/lang/String;Ljava/io/InputStream;J)V
    .registers 7

    .line 1310
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1291
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    .line 1311
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;

    .line 1312
    iput-object p2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->mimeType:Ljava/lang/String;

    const-wide/16 p1, 0x0

    const/4 v0, 0x0

    if-nez p3, :cond_1f

    .line 1314
    new-instance p3, Ljava/io/ByteArrayInputStream;

    new-array p4, v0, [B

    invoke-direct {p3, p4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object p3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->data:Ljava/io/InputStream;

    .line 1315
    iput-wide p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->contentLength:J

    goto :goto_23

    .line 1317
    :cond_1f
    iput-object p3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->data:Ljava/io/InputStream;

    .line 1318
    iput-wide p4, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->contentLength:J

    .line 1320
    :goto_23
    iget-wide p3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->contentLength:J

    cmp-long p1, p3, p1

    const/4 p2, 0x1

    if-gez p1, :cond_2b

    move v0, p2

    :cond_2b
    iput-boolean v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->chunkedTransfer:Z

    .line 1321
    iput-boolean p2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->keepAlive:Z

    return-void
.end method

.method private static headerAlreadySent(Ljava/util/Map;Ljava/lang/String;)Z
    .registers 4

    .line 1373
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1374
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    or-int/2addr v0, v1

    goto :goto_9

    :cond_1b
    return v0
.end method

.method private sendBody(Ljava/io/OutputStream;J)V
    .registers 10

    const/16 v0, 0x4000

    .line 1473
    new-array v0, v0, [B

    const-wide/16 v1, -0x1

    cmp-long v1, p2, v1

    const/4 v2, 0x0

    if-nez v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    move v1, v2

    :cond_e
    :goto_e
    const-wide/16 v3, 0x0

    cmp-long v3, p2, v3

    if-gtz v3, :cond_16

    if-eqz v1, :cond_28

    :cond_16
    const-wide/16 v3, 0x4000

    if-eqz v1, :cond_1b

    goto :goto_1f

    .line 1476
    :cond_1b
    invoke-static {p2, p3, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 1477
    :goto_1f
    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->data:Ljava/io/InputStream;

    long-to-int v3, v3

    invoke-virtual {v5, v0, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-gtz v3, :cond_29

    :cond_28
    return-void

    .line 1481
    :cond_29
    invoke-virtual {p1, v0, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    if-nez v1, :cond_e

    int-to-long v3, v3

    sub-long/2addr p2, v3

    goto :goto_e
.end method

.method private sendBodyWithCorrectEncoding(Ljava/io/OutputStream;J)V
    .registers 6

    .line 1449
    iget-boolean v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->encodeAsGzip:Z

    if-eqz v0, :cond_12

    .line 1450
    new-instance p2, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {p2, p1}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-wide/16 v0, -0x1

    .line 1451
    invoke-direct {p0, p2, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->sendBody(Ljava/io/OutputStream;J)V

    .line 1452
    invoke-virtual {p2}, Ljava/util/zip/GZIPOutputStream;->finish()V

    return-void

    .line 1454
    :cond_12
    invoke-direct {p0, p1, p2, p3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->sendBody(Ljava/io/OutputStream;J)V

    return-void
.end method

.method private sendBodyWithCorrectTransferAndEncoding(Ljava/io/OutputStream;J)V
    .registers 6

    .line 1439
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->requestMethod:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->HEAD:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    if-eq v0, v1, :cond_18

    iget-boolean v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->chunkedTransfer:Z

    if-eqz v0, :cond_18

    .line 1440
    new-instance p2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$ChunkedOutputStream;

    invoke-direct {p2, p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$ChunkedOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-wide/16 v0, -0x1

    .line 1441
    invoke-direct {p0, p2, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->sendBodyWithCorrectEncoding(Ljava/io/OutputStream;J)V

    .line 1442
    invoke-virtual {p2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$ChunkedOutputStream;->finish()V

    return-void

    .line 1444
    :cond_18
    invoke-direct {p0, p1, p2, p3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->sendBodyWithCorrectEncoding(Ljava/io/OutputStream;J)V

    return-void
.end method

.method protected static sendContentLengthHeaderIfNotAlreadyPresent(Ljava/io/PrintWriter;Ljava/util/Map;J)J
    .registers 7

    .line 1489
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1490
    const-string v2, "content-length"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1492
    :try_start_1c
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_26
    .catch Ljava/lang/NumberFormatException; {:try_start_1c .. :try_end_26} :catch_27

    return-wide p0

    :catch_27
    return-wide p2

    .line 1499
    :cond_28
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Content-Length: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "\r\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return-wide p2
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 1326
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->data:Ljava/io/InputStream;

    if-eqz p0, :cond_7

    .line 1327
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_7
    return-void
.end method

.method public getHeader(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1343
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1344
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1345
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_25
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMimeType()Ljava/lang/String;
    .registers 1

    .line 1352
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->mimeType:Ljava/lang/String;

    return-object p0
.end method

.method protected send(Ljava/io/OutputStream;)V
    .registers 11

    .line 1383
    const-string v0, "Date: "

    const-string v1, "Content-Type: "

    const-string v2, "HTTP/1.1 "

    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->mimeType:Ljava/lang/String;

    .line 1384
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "E, d MMM yyyy HH:mm:ss \'GMT\'"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1385
    const-string v5, "GMT"

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 1388
    :try_start_1a
    iget-object v5, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;

    if-eqz v5, :cond_13a

    .line 1391
    new-instance v5, Ljava/io/PrintWriter;

    new-instance v6, Ljava/io/BufferedWriter;

    new-instance v7, Ljava/io/OutputStreamWriter;

    const-string v8, "UTF-8"

    invoke-direct {v7, p1, v8}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;Z)V

    .line 1392
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;

    invoke-interface {v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \r\n"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_4a} :catch_142

    .line 1394
    const-string v2, "\r\n"

    if-eqz v3, :cond_60

    .line 1395
    :try_start_4e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1398
    :cond_60
    iget-object v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    if-eqz v1, :cond_6c

    const-string v3, "Date"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_87

    .line 1399
    :cond_6c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1402
    :cond_87
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    if-eqz v0, :cond_c2

    .line 1403
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_93
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1404
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1405
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_93

    .line 1409
    :cond_c2
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    const-string v1, "connection"

    invoke-static {v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->headerAlreadySent(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ec

    .line 1410
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Connection: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->keepAlive:Z

    if-eqz v1, :cond_dd

    const-string v1, "keep-alive"

    goto :goto_df

    :cond_dd
    const-string v1, "close"

    :goto_df
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1413
    :cond_ec
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    const-string v1, "content-length"

    invoke-static {v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->headerAlreadySent(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f8

    .line 1414
    iput-boolean v7, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->encodeAsGzip:Z

    .line 1417
    :cond_f8
    iget-boolean v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->encodeAsGzip:Z

    if-eqz v0, :cond_105

    .line 1418
    const-string v0, "Content-Encoding: gzip\r\n"

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1419
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->setChunkedTransfer(Z)V

    .line 1422
    :cond_105
    iget-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->data:Ljava/io/InputStream;

    if-eqz v0, :cond_10c

    iget-wide v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->contentLength:J

    goto :goto_10e

    :cond_10c
    const-wide/16 v0, 0x0

    .line 1423
    :goto_10e
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->requestMethod:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v4, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->HEAD:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    if-eq v3, v4, :cond_11e

    iget-boolean v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->chunkedTransfer:Z

    if-eqz v3, :cond_11e

    .line 1424
    const-string v3, "Transfer-Encoding: chunked\r\n"

    invoke-virtual {v5, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_128

    .line 1425
    :cond_11e
    iget-boolean v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->encodeAsGzip:Z

    if-nez v3, :cond_128

    .line 1426
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->header:Ljava/util/Map;

    invoke-static {v5, v3, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->sendContentLengthHeaderIfNotAlreadyPresent(Ljava/io/PrintWriter;Ljava/util/Map;J)J

    move-result-wide v0

    .line 1428
    :cond_128
    :goto_128
    invoke-virtual {v5, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1429
    invoke-virtual {v5}, Ljava/io/PrintWriter;->flush()V

    .line 1430
    invoke-direct {p0, p1, v0, v1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->sendBodyWithCorrectTransferAndEncoding(Ljava/io/OutputStream;J)V

    .line 1431
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 1432
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->data:Ljava/io/InputStream;

    invoke-static {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$smsafeClose(Ljava/lang/Object;)V

    return-void

    .line 1389
    :cond_13a
    new-instance p0, Ljava/lang/Error;

    const-string p1, "sendResponse(): Status can\'t be null."

    invoke-direct {p0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_142
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_142} :catch_142

    :catch_142
    move-exception p0

    .line 1434
    invoke-static {}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;->-$$Nest$sfgetLOG()Ljava/util/logging/Logger;

    move-result-object p1

    sget-object v0, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v1, "Could not send response to the client"

    invoke-virtual {p1, v0, v1, p0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public setChunkedTransfer(Z)V
    .registers 2

    .line 1504
    iput-boolean p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->chunkedTransfer:Z

    return-void
.end method

.method public setGzipEncoding(Z)V
    .registers 2

    .line 1364
    iput-boolean p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->encodeAsGzip:Z

    return-void
.end method

.method public setKeepAlive(Z)V
    .registers 2

    .line 1368
    iput-boolean p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->keepAlive:Z

    return-void
.end method

.method public setRequestMethod(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;)V
    .registers 2

    .line 1516
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;->requestMethod:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    return-void
.end method
