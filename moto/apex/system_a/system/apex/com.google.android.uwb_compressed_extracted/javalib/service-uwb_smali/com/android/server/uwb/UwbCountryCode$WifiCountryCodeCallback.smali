.class Lcom/android/server/uwb/UwbCountryCode$WifiCountryCodeCallback;
.super Ljava/lang/Object;
.source "UwbCountryCode.java"

# interfaces
.implements Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbCountryCode;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/UwbCountryCode;)V
    .registers 2

    .line 185
    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/UwbCountryCode;Lcom/android/server/uwb/UwbCountryCode-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode$WifiCountryCodeCallback;-><init>(Lcom/android/server/uwb/UwbCountryCode;)V

    return-void
.end method


# virtual methods
.method public onActiveCountryCodeChanged(Ljava/lang/String;)V
    .registers 2

    .line 187
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$msetWifiCountryCode(Lcom/android/server/uwb/UwbCountryCode;Ljava/lang/String;)V

    return-void
.end method

.method public onCountryCodeInactive()V
    .registers 2

    .line 191
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode$WifiCountryCodeCallback;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    const-string v0, ""

    invoke-static {p0, v0}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$msetWifiCountryCode(Lcom/android/server/uwb/UwbCountryCode;Ljava/lang/String;)V

    return-void
.end method
