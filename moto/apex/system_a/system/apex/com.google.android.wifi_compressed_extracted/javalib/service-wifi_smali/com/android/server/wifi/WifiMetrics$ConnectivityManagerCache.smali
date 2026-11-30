.class Lcom/android/server/wifi/WifiMetrics$ConnectivityManagerCache;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mConnectivityManager:Landroid/net/ConnectivityManager;

.field final synthetic this$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 9709
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectivityManagerCache;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getConnectivityManager()Landroid/net/ConnectivityManager;
    .registers 3

    .line 9721
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectivityManagerCache;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_14

    .line 9722
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectivityManagerCache;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiMetrics;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectivityManagerCache;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 9724
    :cond_14
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectivityManagerCache;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-object p0
.end method
