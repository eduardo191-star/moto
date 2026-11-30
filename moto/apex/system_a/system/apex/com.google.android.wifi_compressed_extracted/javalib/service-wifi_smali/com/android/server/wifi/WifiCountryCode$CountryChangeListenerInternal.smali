.class Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;
.super Ljava/lang/Object;
.source "WifiCountryCode.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCountryCode$ChangeListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCountryCode;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiCountryCode;)V
    .registers 2

    .line 179
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiCountryCode-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;-><init>(Lcom/android/server/wifi/WifiCountryCode;)V

    return-void
.end method


# virtual methods
.method public onDriverCountryCodeChanged(Ljava/lang/String;)V
    .registers 4

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Receive onDriverCountryCodeChanged "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCountryCode"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fputmLastReceivedActiveDriverCountryCode(Lcom/android/server/wifi/WifiCountryCode;Ljava/lang/String;)V

    .line 185
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$misDriverSupportedRegChangedEvent(Lcom/android/server/wifi/WifiCountryCode;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_28

    :cond_27
    return-void

    .line 188
    :cond_28
    :goto_28
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mhandleCountryCodeChanged(Lcom/android/server/wifi/WifiCountryCode;Ljava/lang/String;)V

    return-void
.end method

.method public onSetCountryCodeSucceeded(Ljava/lang/String;)V
    .registers 4

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Receive onSetCountryCodeSucceeded "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCountryCode"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$misDriverSupportedRegChangedEvent(Lcom/android/server/wifi/WifiCountryCode;)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmLastReceivedActiveDriverCountryCode(Lcom/android/server/wifi/WifiCountryCode;)Ljava/lang/String;

    move-result-object v0

    .line 200
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_2f

    :cond_2e
    return-void

    .line 201
    :cond_2f
    :goto_2f
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiCountryCode;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNative;->countryCodeChanged(Ljava/lang/String;)V

    .line 202
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;->this$0:Lcom/android/server/wifi/WifiCountryCode;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->-$$Nest$mhandleCountryCodeChanged(Lcom/android/server/wifi/WifiCountryCode;Ljava/lang/String;)V

    return-void
.end method
