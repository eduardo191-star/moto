.class Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;


# instance fields
.field private mListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNative-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;-><init>()V

    return-void
.end method


# virtual methods
.method public onCountryCodeChanged(Ljava/lang/String;)V
    .registers 4

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCountryCodeChanged: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;->mListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    if-eqz p0, :cond_1a

    .line 414
    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiCountryCode$ChangeListener;->onDriverCountryCodeChanged(Ljava/lang/String;)V

    :cond_1a
    return-void
.end method

.method public onSetCountryCodeSucceeded(Ljava/lang/String;)V
    .registers 4

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSetCountryCodeSucceeded: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;->mListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    if-eqz p0, :cond_1a

    .line 406
    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiCountryCode$ChangeListener;->onSetCountryCodeSucceeded(Ljava/lang/String;)V

    :cond_1a
    return-void
.end method

.method public setChangeListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V
    .registers 2

    .line 400
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;->mListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    return-void
.end method
