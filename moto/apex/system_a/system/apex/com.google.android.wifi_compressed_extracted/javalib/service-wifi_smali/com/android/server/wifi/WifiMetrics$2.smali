.class Lcom/android/server/wifi/WifiMetrics$2;
.super Ljava/lang/Object;
.source "WifiMetrics.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 1810
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$2;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenStateChanged(Z)V
    .registers 2

    .line 1813
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$2;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiMetrics;Z)V

    return-void
.end method
