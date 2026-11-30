.class public abstract Lcom/android/server/wifi/entitlement/http/HttpClient;
.super Ljava/lang/Object;
.source "HttpClient.java"


# static fields
.field static final GZIP:Ljava/lang/String; = "gzip"


# direct methods
.method private static createConnection(Lcom/android/server/wifi/entitlement/http/HttpRequest;)Ljavax/net/ssl/HttpsURLConnection;
    .registers 7

    .line 111
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->url()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->network()Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_16

    .line 114
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    goto :goto_1c

    .line 116
    :cond_16
    invoke-virtual {v1, v0}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    .line 120
    :goto_1c
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->requestProperties()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 121
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 122
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v5, v4}, Ljavax/net/ssl/HttpsURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    .line 127
    :cond_54
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->requestMethod()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 128
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->timeoutInSec()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v0, v2}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 129
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->timeoutInSec()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 130
    const-string v1, "POST"

    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->requestMethod()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_87

    const/4 p0, 0x1

    .line 131
    invoke-virtual {v0, p0}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V
    :try_end_87
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_87} :catch_88

    :cond_87
    return-object v0

    :catch_88
    move-exception p0

    .line 135
    new-instance v0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const/16 v1, 0x1e

    const-string v2, "Configure connection failed!"

    invoke-direct {v0, v1, v2, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static getContentType(Ljava/net/URLConnection;)I
    .registers 2

    .line 184
    const-string v0, "Content-Type"

    invoke-virtual {p0, v0}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 185
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 p0, -0x1

    return p0

    .line 188
    :cond_e
    invoke-static {p0}, Lcom/android/server/wifi/entitlement/http/HttpConstants;->getContentType(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static getHttpResponse(Ljavax/net/ssl/HttpsURLConnection;)Lcom/android/server/wifi/entitlement/http/HttpResponse;
    .registers 5

    .line 143
    invoke-static {}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->builder()Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    move-result-object v0

    .line 144
    invoke-static {p0}, Lcom/android/server/wifi/entitlement/http/HttpClient;->getContentType(Ljava/net/URLConnection;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setContentType(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    const/16 v1, 0x1f

    .line 146
    :try_start_d
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_3d

    .line 152
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setResponseCode(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    .line 153
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1f

    goto :goto_21

    .line 154
    :cond_1f
    const-string v2, ""

    :goto_21
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setResponseMessage(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_24} :catch_3b

    .line 160
    :try_start_24
    invoke-static {p0}, Lcom/android/server/wifi/entitlement/http/HttpClient;->readResponse(Ljava/net/URLConnection;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setBody(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2b} :catch_30

    .line 165
    invoke-virtual {v0}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->build()Lcom/android/server/wifi/entitlement/http/HttpResponse;

    move-result-object p0

    return-object p0

    :catch_30
    move-exception p0

    .line 162
    new-instance v0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const/16 v1, 0x20

    const-string v2, "Read response body/message failed!"

    invoke-direct {v0, v1, v2, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_3b
    move-exception p0

    goto :goto_4b

    .line 148
    :cond_3d
    :try_start_3d
    new-instance v0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const-string v3, "Retry-After"

    .line 149
    invoke-virtual {p0, v3}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "Invalid connection response"

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    throw v0
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_4b} :catch_3b

    .line 156
    :goto_4b
    new-instance v0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const-string v2, "Read response code failed!"

    invoke-direct {v0, v1, v2, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static readResponse(Ljava/net/URLConnection;)Ljava/lang/String;
    .registers 4

    .line 170
    invoke-virtual {p0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 176
    :try_start_4
    const-string v1, "gzip"

    const-string v2, "Content-Encoding"

    invoke-virtual {p0, v2}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1e

    .line 177
    invoke-static {v0}, Lcom/android/server/wifi/entitlement/http/StreamUtils;->inputStreamToGunzipString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_1c

    if-eqz v0, :cond_1b

    .line 180
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_1b
    return-object p0

    :catchall_1c
    move-exception p0

    goto :goto_28

    .line 179
    :cond_1e
    :try_start_1e
    invoke-static {v0}, Lcom/android/server/wifi/entitlement/http/StreamUtils;->inputStreamToStringSafe(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_1c

    if-eqz v0, :cond_27

    .line 180
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_27
    return-object p0

    :goto_28
    if-eqz v0, :cond_32

    .line 170
    :try_start_2a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    throw p0
.end method

.method public static request(Lcom/android/server/wifi/entitlement/http/HttpRequest;)Lcom/android/server/wifi/entitlement/http/HttpResponse;
    .registers 7

    .line 65
    const-string v0, "Connection error stream: "

    invoke-static {p0}, Lcom/android/server/wifi/entitlement/http/HttpClient;->createConnection(Lcom/android/server/wifi/entitlement/http/HttpRequest;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v1

    .line 67
    :try_start_6
    const-string v2, "POST"

    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->requestMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_81

    .line 68
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_1b} :catch_76
    .catchall {:try_start_6 .. :try_end_1b} :catchall_74

    .line 69
    :try_start_1b
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->postData()Lorg/json/JSONObject;

    move-result-object v3

    .line 74
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-nez v4, :cond_30

    .line 75
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->postDataJsonArray()Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_34

    :catchall_2e
    move-exception p0

    goto :goto_78

    .line 77
    :cond_30
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 81
    :goto_34
    const-string v4, "\\/"

    const-string v5, "/"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 82
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->requestProperties()Ljava/util/Map;

    move-result-object p0

    const-string v4, "Content-Encoding"

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_67

    .line 83
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_67

    const-string v4, "gzip"

    const/4 v5, 0x0

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_67

    .line 84
    invoke-static {v3}, Lcom/android/server/wifi/entitlement/http/HttpClient;->toGzipBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V

    goto :goto_70

    .line 86
    :cond_67
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_70
    .catchall {:try_start_1b .. :try_end_70} :catchall_2e

    .line 88
    :goto_70
    :try_start_70
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_73} :catch_76
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_81

    :catchall_74
    move-exception p0

    goto :goto_c4

    :catch_76
    move-exception p0

    goto :goto_8c

    .line 68
    :goto_78
    :try_start_78
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_7c

    goto :goto_80

    :catchall_7c
    move-exception v2

    :try_start_7d
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_80
    throw p0

    .line 90
    :cond_81
    :goto_81
    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->connect()V

    .line 91
    invoke-static {v1}, Lcom/android/server/wifi/entitlement/http/HttpClient;->getHttpResponse(Ljavax/net/ssl/HttpsURLConnection;)Lcom/android/server/wifi/entitlement/http/HttpResponse;

    move-result-object p0
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_88} :catch_76
    .catchall {:try_start_7d .. :try_end_88} :catchall_74

    .line 103
    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    return-object p0

    .line 94
    :goto_8c
    :try_start_8c
    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_90} :catch_a6
    .catchall {:try_start_8c .. :try_end_90} :catchall_74

    .line 95
    :try_start_90
    invoke-static {v2}, Lcom/android/server/wifi/entitlement/http/StreamUtils;->inputStreamToStringSafe(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_9a

    if-eqz v2, :cond_a8

    .line 96
    :try_start_96
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_99} :catch_a6
    .catchall {:try_start_96 .. :try_end_99} :catchall_74

    goto :goto_a8

    :catchall_9a
    move-exception v3

    if-eqz v2, :cond_a5

    .line 94
    :try_start_9d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_a1

    goto :goto_a5

    :catchall_a1
    move-exception v2

    :try_start_a2
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a5
    :goto_a5
    throw v3
    :try_end_a6
    .catch Ljava/io/IOException; {:try_start_a2 .. :try_end_a6} :catch_a6
    .catchall {:try_start_a2 .. :try_end_a6} :catchall_74

    .line 97
    :catch_a6
    :try_start_a6
    const-string v3, ""

    .line 99
    :cond_a8
    :goto_a8
    new-instance v2, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " IOException: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x1f

    invoke-direct {v2, v3, v0, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_c4
    .catchall {:try_start_a6 .. :try_end_c4} :catchall_74

    .line 103
    :goto_c4
    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 104
    throw p0
.end method

.method public static toGzipBytes(Ljava/lang/String;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 198
    new-instance v1, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 199
    :try_start_a
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/zip/GZIPOutputStream;->write([B)V
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_1b

    .line 200
    invoke-virtual {v1}, Ljava/util/zip/GZIPOutputStream;->close()V

    .line 201
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_1b
    move-exception p0

    .line 198
    :try_start_1c
    invoke-virtual {v1}, Ljava/util/zip/GZIPOutputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_24
    throw p0
.end method
