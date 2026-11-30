.class public Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;
.super Ljava/lang/Object;
.source "MultiInternetWifiNetworkFactory.java"


# instance fields
.field public final isFromForegroundApp:Z

.field public final isFromForegroundAppOrService:Z

.field public final isFromSetting:Z

.field public final networkRequest:Landroid/net/NetworkRequest;

.field public final networkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;


# direct methods
.method constructor <init>(Landroid/net/NetworkRequest;Landroid/net/wifi/WifiNetworkSpecifier;ZZZ)V
    .registers 6

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->networkRequest:Landroid/net/NetworkRequest;

    .line 82
    iput-object p2, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->networkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 83
    iput-boolean p3, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->isFromSetting:Z

    .line 84
    iput-boolean p4, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->isFromForegroundApp:Z

    .line 85
    iput-boolean p5, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->isFromForegroundAppOrService:Z

    return-void
.end method
