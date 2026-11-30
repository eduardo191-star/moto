.class public Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;
.super Ljava/lang/Object;
.source "HttpsServiceConnection.java"

# interfaces
.implements Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;


# instance fields
.field private mConnection:Ljavax/net/ssl/HttpsURLConnection;


# direct methods
.method public static synthetic $r8$lambda$_9IDCG3sAFpKDTIxKRbQ4bKtvtg(Ljava/util/Map;Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 69
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 70
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tDLbvKn3ZsiZ1FDvBjPcvuuVAN8(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 70
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;

    invoke-direct {v0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(Landroid/net/Network;Ljava/net/URL;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-virtual {p1, p2}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    const/16 p2, 0x1388

    .line 48
    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 49
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0, p2}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    return-void
.end method


# virtual methods
.method public disconnect()V
    .registers 1

    .line 59
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    return-void
.end method

.method public getErrorStream()Ljava/io/InputStream;
    .registers 1

    .line 117
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public getResponseCode()I
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p0

    return p0
.end method

.method public getResponseProperties()Ljava/util/List;
    .registers 4

    .line 64
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object p0

    .line 65
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 68
    new-instance v2, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;Ljava/util/List;)V

    invoke-interface {v0, v2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-object v1
.end method

.method public openInputStream()Ljava/io/InputStream;
    .registers 1

    .line 112
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public openOutputStream()Ljava/io/OutputStream;
    .registers 1

    .line 107
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    return-object p0
.end method

.method public setFixedLengthStreamingMode(I)V
    .registers 2

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setFixedLengthStreamingMode(I)V

    return-void
.end method

.method public setRequestMethod(Ljava/lang/String;)V
    .registers 2

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    return-void
.end method

.method public setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 85
    const-string v0, "Connection"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "close"

    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_12

    :cond_11
    return-void

    .line 86
    :cond_12
    :goto_12
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0, p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    .registers 2

    .line 142
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->mConnection:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    return-void
.end method
