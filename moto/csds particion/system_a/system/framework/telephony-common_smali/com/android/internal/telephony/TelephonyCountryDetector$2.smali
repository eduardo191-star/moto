.class Lcom/android/internal/telephony/TelephonyCountryDetector$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "TelephonyCountryDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/TelephonyCountryDetector;->registerForWifiConnectivityStateChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/TelephonyCountryDetector;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/TelephonyCountryDetector;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 506
    iput-object p1, p0, Lcom/android/internal/telephony/TelephonyCountryDetector$2;->this$0:Lcom/android/internal/telephony/TelephonyCountryDetector;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onAvailable(Landroid/net/Network;)V
    .registers 4

    .line 509
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wifi network available: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/TelephonyCountryDetector;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 510
    iget-object p0, p0, Lcom/android/internal/telephony/TelephonyCountryDetector$2;->this$0:Lcom/android/internal/telephony/TelephonyCountryDetector;

    const/4 p1, 0x4

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/android/internal/telephony/TelephonyCountryDetector;->-$$Nest$msendRequestAsync(Lcom/android/internal/telephony/TelephonyCountryDetector;ILjava/lang/Object;)V

    return-void
.end method

.method public whitelist onLost(Landroid/net/Network;)V
    .registers 4

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wifi network lost: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/TelephonyCountryDetector;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 516
    iget-object p0, p0, Lcom/android/internal/telephony/TelephonyCountryDetector$2;->this$0:Lcom/android/internal/telephony/TelephonyCountryDetector;

    const/4 p1, 0x4

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/android/internal/telephony/TelephonyCountryDetector;->-$$Nest$msendRequestAsync(Lcom/android/internal/telephony/TelephonyCountryDetector;ILjava/lang/Object;)V

    return-void
.end method

.method public whitelist onUnavailable()V
    .registers 3

    .line 521
    const-string v0, "Wifi network unavailable"

    invoke-static {v0}, Lcom/android/internal/telephony/TelephonyCountryDetector;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 522
    iget-object p0, p0, Lcom/android/internal/telephony/TelephonyCountryDetector$2;->this$0:Lcom/android/internal/telephony/TelephonyCountryDetector;

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/internal/telephony/TelephonyCountryDetector;->-$$Nest$msendRequestAsync(Lcom/android/internal/telephony/TelephonyCountryDetector;ILjava/lang/Object;)V

    return-void
.end method
