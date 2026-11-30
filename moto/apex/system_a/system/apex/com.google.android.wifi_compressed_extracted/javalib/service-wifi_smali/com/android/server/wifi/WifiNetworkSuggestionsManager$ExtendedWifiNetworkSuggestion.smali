.class public Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"


# instance fields
.field public anonymousIdentity:Ljava/lang/String;

.field public connectChoice:Ljava/lang/String;

.field public connectChoiceRssi:I

.field public isAutojoinEnabled:Z

.field public final perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

.field public final wns:Landroid/net/wifi/WifiNetworkSuggestion;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiNetworkSuggestion;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Z)V
    .registers 5

    .line 328
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 322
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->anonymousIdentity:Ljava/lang/String;

    .line 323
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    const/4 v0, 0x0

    .line 324
    iput v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    .line 329
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    .line 330
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 331
    iput-boolean p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    .line 332
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    const/4 p3, 0x1

    iput-boolean p3, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    .line 333
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iput-boolean p3, p0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    .line 334
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p3, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iput-object p3, p0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 335
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget p3, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iput p3, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 340
    iget p0, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    const/4 p3, -0x1

    if-ne p0, p3, :cond_2c

    goto :goto_3d

    .line 344
    :cond_2c
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget p3, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    iput p3, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 345
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz p0, :cond_3d

    .line 346
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget p1, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    invoke-virtual {p0, p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCarrierId(I)V

    :cond_3d
    :goto_3d
    return-void
.end method

.method public static fromWns(Landroid/net/wifi/WifiNetworkSuggestion;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Z)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;
    .registers 4

    .line 382
    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;-><init>(Landroid/net/wifi/WifiNetworkSuggestion;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Z)V

    return-object v0
.end method


# virtual methods
.method public createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;
    .registers 6

    .line 390
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    const/4 v1, 0x0

    .line 391
    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    .line 392
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    .line 393
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v2, :cond_2b

    .line 394
    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v2

    if-eqz v2, :cond_2b

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->anonymousIdentity:Ljava/lang/String;

    .line 395
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2b

    .line 396
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->anonymousIdentity:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 398
    :cond_2b
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoice(Ljava/lang/String;)V

    .line 399
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    iget p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    invoke-virtual {v2, p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoiceRssi(I)V

    if-eqz p1, :cond_6b

    .line 401
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result p0

    iput p0, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 404
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {p1, v2, v3, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->shouldDisableMacRandomization(Ljava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_6b

    .line 406
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Disabling MAC randomization on "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " due to CarrierConfig override"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    :cond_6b
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 360
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 363
    :cond_a
    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 364
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiNetworkSuggestion;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v3, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    if-ne v1, v3, :cond_2b

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    .line 366
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2b

    return v0

    :cond_2b
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 352
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSuggestion;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ", isAutoJoinEnabled="

    .line 372
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 373
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
