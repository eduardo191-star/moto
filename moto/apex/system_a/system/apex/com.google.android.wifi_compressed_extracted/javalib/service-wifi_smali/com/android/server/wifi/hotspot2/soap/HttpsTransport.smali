.class public Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;
.super Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;
.source "HttpsTransport.java"


# instance fields
.field private mNetwork:Landroid/net/Network;

.field private mServiceConnection:Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;

.field private mUrl:Ljava/net/URL;


# direct methods
.method private constructor <init>(Landroid/net/Network;Ljava/net/URL;)V
    .registers 4

    .line 37
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;-><init>(Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->mNetwork:Landroid/net/Network;

    .line 39
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->mUrl:Ljava/net/URL;

    return-void
.end method

.method public static createInstance(Landroid/net/Network;Ljava/net/URL;)Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;
    .registers 3

    .line 50
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;-><init>(Landroid/net/Network;Ljava/net/URL;)V

    return-object v0
.end method


# virtual methods
.method public getServiceConnection()Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;
    .registers 4

    .line 55
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->mServiceConnection:Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;

    if-nez v0, :cond_f

    .line 56
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->mNetwork:Landroid/net/Network;

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->mUrl:Ljava/net/URL;

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;-><init>(Landroid/net/Network;Ljava/net/URL;)V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->mServiceConnection:Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;

    .line 58
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->mServiceConnection:Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;

    return-object p0
.end method
