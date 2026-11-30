.class public abstract Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;
.super Lcom/android/wifi/x/org/ksoap2/transport/Transport;
.source "HttpTransportSE.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, v0, p1}, Lcom/android/wifi/x/org/ksoap2/transport/Transport;-><init>(Ljava/net/Proxy;Ljava/lang/String;)V

    return-void
.end method

.method private getUnZippedInputStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .registers 2

    .line 350
    :try_start_0
    check-cast p1, Ljava/util/zip/GZIPInputStream;
    :try_end_2
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_2} :catch_3

    return-object p1

    .line 352
    :catch_3
    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, p1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    return-object p0
.end method

.method private readDebug(Ljava/io/InputStream;ILjava/io/File;)Ljava/io/InputStream;
    .registers 9

    if-eqz p3, :cond_8

    .line 314
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    goto :goto_13

    .line 317
    :cond_8
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    if-lez p2, :cond_d

    goto :goto_f

    :cond_d
    const/high16 p2, 0x40000

    :goto_f
    invoke-direct {v0, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    move-object p2, v0

    :goto_13
    const/16 v0, 0x100

    .line 320
    new-array v1, v0, [B

    :goto_17
    const/4 v2, 0x0

    .line 323
    invoke-virtual {p1, v1, v2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_44

    .line 330
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 331
    instance-of v0, p2, Ljava/io/ByteArrayOutputStream;

    if-eqz v0, :cond_2c

    .line 332
    check-cast p2, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 335
    :cond_2c
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, v1}, Ljava/lang/String;-><init>([B)V

    iput-object p2, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->responseDump:Ljava/lang/String;

    .line 336
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    if-eqz p3, :cond_3e

    .line 339
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object p0

    .line 341
    :cond_3e
    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object p0

    .line 327
    :cond_44
    invoke-virtual {p2, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_17
.end method


# virtual methods
.method public call(Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/util/List;)Ljava/util/List;
    .registers 5

    const/4 v0, 0x0

    .line 119
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->call(Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/util/List;Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public call(Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/util/List;Ljava/io/File;)Ljava/util/List;
    .registers 21

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v0, p3

    move-object/from16 v3, p4

    if-nez p1, :cond_d

    .line 148
    const-string v4, "\"\""

    goto :goto_f

    :cond_d
    move-object/from16 v4, p1

    .line 151
    :goto_f
    const-string v5, "UTF-8"

    invoke-virtual {v1, v2, v5}, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->createRequestData(Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/lang/String;)[B

    move-result-object v5

    .line 153
    iget-boolean v6, v1, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->debug:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_20

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v5}, Ljava/lang/String;-><init>([B)V

    goto :goto_21

    :cond_20
    move-object v6, v7

    :goto_21
    iput-object v6, v1, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->requestDump:Ljava/lang/String;

    .line 154
    iput-object v7, v1, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->responseDump:Ljava/lang/String;

    .line 156
    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->getServiceConnection()Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;

    move-result-object v6

    .line 158
    const-string v8, "User-Agent"

    const-string v9, "ksoap2-android/2.6.0+"

    invoke-interface {v6, v8, v9}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget v8, v2, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->version:I

    const/16 v9, 0x78

    if-eq v8, v9, :cond_3b

    .line 163
    const-string v8, "SOAPAction"

    invoke-interface {v6, v8, v4}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    :cond_3b
    iget v4, v2, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->version:I

    const-string v8, "Content-Type"

    if-ne v4, v9, :cond_47

    .line 167
    const-string v4, "application/soap+xml;charset=utf-8"

    invoke-interface {v6, v8, v4}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4c

    .line 169
    :cond_47
    const-string v4, "text/xml;charset=utf-8"

    invoke-interface {v6, v8, v4}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    :goto_4c
    const-string v4, "Accept-Encoding"

    const-string v9, "gzip"

    invoke-interface {v6, v4, v9}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    if-eqz v0, :cond_71

    move v10, v4

    .line 179
    :goto_57
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_71

    .line 180
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;

    .line 181
    invoke-virtual {v11}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v6, v12, v11}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_57

    .line 185
    :cond_71
    const-string v0, "POST"

    invoke-interface {v6, v0}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 186
    invoke-virtual {v1, v5, v6, v2}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->sendData([BLcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;)V

    .line 194
    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->getResponseCode()I

    move-result v0

    .line 197
    :try_start_7d
    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->getResponseProperties()Ljava/util/List;

    move-result-object v10
    :try_end_81
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_81} :catch_12c

    move v11, v4

    move v12, v11

    const/16 v13, 0x2000

    .line 199
    :goto_85
    :try_start_85
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v14

    if-ge v4, v14, :cond_ed

    .line 200
    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;

    .line 202
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_98

    goto :goto_e9

    .line 207
    :cond_98
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v15

    const-string v5, "content-length"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ba

    .line 208
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v5
    :try_end_a8
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_a8} :catch_b3

    if-eqz v5, :cond_ba

    .line 210
    :try_start_aa
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13
    :try_end_b2
    .catch Ljava/lang/NumberFormatException; {:try_start_aa .. :try_end_b2} :catch_b8
    .catch Ljava/io/IOException; {:try_start_aa .. :try_end_b2} :catch_b3

    goto :goto_ba

    :catch_b3
    move-exception v0

    move v4, v11

    move v5, v13

    goto/16 :goto_131

    :catch_b8
    const/16 v13, 0x2000

    .line 220
    :cond_ba
    :goto_ba
    :try_start_ba
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    const/4 v15, 0x1

    if-eqz v5, :cond_d2

    .line 221
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v5

    const-string v7, "xml"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_d2

    move v12, v15

    .line 228
    :cond_d2
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v5

    const-string v7, "Content-Encoding"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e9

    .line 229
    invoke-virtual {v14}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e9

    move v11, v15

    :cond_e9
    :goto_e9
    add-int/lit8 v4, v4, 0x1

    const/4 v7, 0x0

    goto :goto_85

    :cond_ed
    const/16 v4, 0xc8

    if-eq v0, v4, :cond_10d

    const/16 v4, 0xca

    if-ne v0, v4, :cond_f6

    goto :goto_10d

    .line 237
    :cond_f6
    new-instance v4, Lcom/android/wifi/x/org/ksoap2/transport/HttpResponseException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HTTP request failed, HTTP status: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v0, v10}, Lcom/android/wifi/x/org/ksoap2/transport/HttpResponseException;-><init>(Ljava/lang/String;ILjava/util/List;)V

    throw v4

    :cond_10d
    :goto_10d
    if-lez v13, :cond_12a

    if-eqz v11, :cond_11f

    .line 243
    new-instance v0, Ljava/io/BufferedInputStream;

    .line 244
    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->openInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v0, v4, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 243
    invoke-direct {v1, v0}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->getUnZippedInputStream(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v7

    goto :goto_162

    .line 246
    :cond_11f
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->openInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v0, v4, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_128
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_128} :catch_b3

    move-object v7, v0

    goto :goto_162

    :cond_12a
    const/4 v7, 0x0

    goto :goto_162

    :catch_12c
    move-exception v0

    move v12, v4

    const/16 v5, 0x2000

    const/4 v10, 0x0

    :goto_131
    if-lez v5, :cond_14d

    if-eqz v4, :cond_143

    .line 252
    new-instance v4, Ljava/io/BufferedInputStream;

    .line 253
    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v4, v7, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 252
    invoke-direct {v1, v4}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->getUnZippedInputStream(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v7

    goto :goto_14e

    .line 255
    :cond_143
    new-instance v7, Ljava/io/BufferedInputStream;

    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v7, v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    goto :goto_14e

    :cond_14d
    const/4 v7, 0x0

    .line 259
    :goto_14e
    instance-of v4, v0, Lcom/android/wifi/x/org/ksoap2/transport/HttpResponseException;

    if-eqz v4, :cond_161

    if-nez v12, :cond_161

    .line 261
    iget-boolean v2, v1, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->debug:Z

    if-eqz v2, :cond_15d

    if-eqz v7, :cond_15d

    .line 263
    invoke-direct {v1, v7, v5, v3}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->readDebug(Ljava/io/InputStream;ILjava/io/File;)Ljava/io/InputStream;

    .line 268
    :cond_15d
    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->disconnect()V

    .line 269
    throw v0

    :cond_161
    move v13, v5

    .line 274
    :goto_162
    iget-boolean v0, v1, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->debug:Z

    if-eqz v0, :cond_16a

    .line 275
    invoke-direct {v1, v7, v13, v3}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->readDebug(Ljava/io/InputStream;ILjava/io/File;)Ljava/io/InputStream;

    move-result-object v7

    :cond_16a
    if-eqz v7, :cond_16f

    .line 279
    invoke-virtual {v1, v2, v7, v10}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->parseResponse(Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/io/InputStream;Ljava/util/List;)V

    .line 288
    :cond_16f
    invoke-interface {v6}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->disconnect()V

    return-object v10
.end method

.method public call(Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;)V
    .registers 4

    const/4 v0, 0x0

    .line 114
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->call(Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/util/List;)Ljava/util/List;

    return-void
.end method

.method public abstract getServiceConnection()Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;
.end method

.method protected parseResponse(Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/io/InputStream;Ljava/util/List;)V
    .registers 4

    .line 306
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->parseResponse(Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/io/InputStream;)V

    return-void
.end method

.method protected sendData([BLcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;)V
    .registers 4

    .line 295
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, ""

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p3, p1

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p3, "Content-Length"

    invoke-interface {p2, p3, p0}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    array-length p0, p1

    invoke-interface {p2, p0}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->setFixedLengthStreamingMode(I)V

    .line 298
    invoke-interface {p2}, Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;->openOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    const/4 p2, 0x0

    .line 299
    array-length p3, p1

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 300
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 301
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void
.end method
