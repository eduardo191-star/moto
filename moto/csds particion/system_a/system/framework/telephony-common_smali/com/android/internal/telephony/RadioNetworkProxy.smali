.class public Lcom/android/internal/telephony/RadioNetworkProxy;
.super Lcom/android/internal/telephony/RadioServiceProxy;
.source "RadioNetworkProxy.java"


# instance fields
.field private volatile blacklist mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;


# direct methods
.method public static synthetic blacklist $r8$lambda$Zf5M-SwtBJ4xsKVGbN-bj3T7hzE(I)[Landroid/hardware/radio/network/RadioAccessSpecifier;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->lambda$setSystemSelectionChannels$0(I)[Landroid/hardware/radio/network/RadioAccessSpecifier;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$tyP24y5DXV8n15P-bT4oGSMec3M(I)[Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->lambda$startNetworkScan$1(I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$xep5kfGgIjtD_me1UqUFJh6LP5g(I)[Landroid/hardware/radio/network/RadioAccessSpecifier;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->lambda$startNetworkScan$2(I)[Landroid/hardware/radio/network/RadioAccessSpecifier;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/internal/telephony/RadioServiceProxy;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    return-void
.end method

.method private static synthetic blacklist lambda$setSystemSelectionChannels$0(I)[Landroid/hardware/radio/network/RadioAccessSpecifier;
    .registers 1

    .line 648
    new-array p0, p0, [Landroid/hardware/radio/network/RadioAccessSpecifier;

    return-object p0
.end method

.method private static synthetic blacklist lambda$startNetworkScan$1(I)[Ljava/lang/String;
    .registers 1

    .line 680
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method private static synthetic blacklist lambda$startNetworkScan$2(I)[Landroid/hardware/radio/network/RadioAccessSpecifier;
    .registers 1

    .line 695
    new-array p0, p0, [Landroid/hardware/radio/network/RadioAccessSpecifier;

    return-object p0
.end method


# virtual methods
.method public blacklist cancelEmergencyNetworkScan(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 845
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 846
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 847
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->cancelEmergencyNetworkScan(IZ)V

    :cond_12
    return-void
.end method

.method public blacklist clear()V
    .registers 2

    .line 98
    invoke-super {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->clear()V

    const/4 v0, 0x0

    .line 99
    iput-object v0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    return-void
.end method

.method public blacklist exitEmergencyMode(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 859
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 860
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 861
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->exitEmergencyMode(I)V

    :cond_12
    return-void
.end method

.method public blacklist getAidl()Landroid/hardware/radio/network/IRadioNetwork;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    return-object p0
.end method

.method public blacklist getAllowedNetworkTypesBitmap(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 117
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 118
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 119
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getAllowedNetworkTypesBitmap(I)V

    goto :goto_2a

    .line 120
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 121
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getAllowedNetworkTypesBitmap(I)V

    goto :goto_2a

    .line 123
    :cond_25
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getPreferredNetworkTypeBitmap(I)V

    :goto_2a
    return-void
.end method

.method public blacklist getAvailableBandModes(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 133
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 134
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 135
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getAvailableBandModes(I)V

    goto :goto_18

    .line 137
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getAvailableBandModes(I)V

    :goto_18
    return-void
.end method

.method public blacklist getAvailableNetworks(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 148
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 149
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getAvailableNetworks(I)V

    goto :goto_18

    .line 151
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getAvailableNetworks(I)V

    :goto_18
    return-void
.end method

.method public blacklist getBarringInfo(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 162
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 163
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getBarringInfo(I)V

    goto :goto_24

    .line 165
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_5/IRadio;->getBarringInfo(I)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist getCdmaRoamingPreference(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 175
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 176
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 177
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getCdmaRoamingPreference(I)V

    goto :goto_18

    .line 179
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getCdmaRoamingPreference(I)V

    :goto_18
    return-void
.end method

.method public blacklist getCellInfoList(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 189
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 190
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 191
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getCellInfoList(I)V

    goto :goto_2a

    .line 192
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 193
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getCellInfoList_1_6(I)V

    goto :goto_2a

    .line 195
    :cond_25
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getCellInfoList(I)V

    :goto_2a
    return-void
.end method

.method public blacklist getDataRegistrationState(ILcom/android/internal/telephony/HalVersion;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 208
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 209
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getDataRegistrationState(I)V

    goto :goto_50

    :cond_13
    if-eqz p2, :cond_1d

    .line 210
    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    .line 211
    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2f

    :cond_1d
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    .line 212
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 213
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getDataRegistrationState_1_6(I)V

    goto :goto_50

    :cond_2f
    if-eqz p2, :cond_39

    .line 214
    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    .line 215
    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p2

    if-eqz p2, :cond_4b

    :cond_39
    iget-object p2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    .line 216
    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p2

    if-eqz p2, :cond_4b

    .line 217
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_5/IRadio;->getDataRegistrationState_1_5(I)V

    goto :goto_50

    .line 219
    :cond_4b
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getDataRegistrationState(I)V

    :goto_50
    return-void
.end method

.method public blacklist getImsRegistrationState(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 229
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 230
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 231
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getImsRegistrationState(I)V

    goto :goto_18

    .line 233
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getImsRegistrationState(I)V

    :goto_18
    return-void
.end method

.method public blacklist getNetworkSelectionMode(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 244
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 245
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getNetworkSelectionMode(I)V

    goto :goto_18

    .line 247
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getNetworkSelectionMode(I)V

    :goto_18
    return-void
.end method

.method public blacklist getOperator(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 257
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 258
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 259
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getOperator(I)V

    goto :goto_18

    .line 261
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getOperator(I)V

    :goto_18
    return-void
.end method

.method public blacklist getSignalStrength(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 271
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 272
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 273
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getSignalStrength(I)V

    goto :goto_2a

    .line 274
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 275
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getSignalStrength_1_6(I)V

    goto :goto_2a

    .line 277
    :cond_25
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getSignalStrength_1_4(I)V

    :goto_2a
    return-void
.end method

.method public blacklist getSystemSelectionChannels(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 287
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 288
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 289
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getSystemSelectionChannels(I)V

    goto :goto_24

    .line 291
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getSystemSelectionChannels(I)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist getUsageSetting(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 781
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 782
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 783
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getUsageSetting(I)V

    :cond_12
    return-void
.end method

.method public blacklist getVoiceRadioTechnology(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 301
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 302
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 303
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getVoiceRadioTechnology(I)V

    goto :goto_18

    .line 305
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getVoiceRadioTechnology(I)V

    :goto_18
    return-void
.end method

.method public blacklist getVoiceRegistrationState(ILcom/android/internal/telephony/HalVersion;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 317
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 318
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 319
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->getVoiceRegistrationState(I)V

    goto :goto_50

    :cond_13
    if-eqz p2, :cond_1d

    .line 320
    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    .line 321
    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2f

    :cond_1d
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    .line 322
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 323
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    .line 324
    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getVoiceRegistrationState_1_6(I)V

    goto :goto_50

    :cond_2f
    if-eqz p2, :cond_39

    .line 325
    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    .line 326
    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p2

    if-eqz p2, :cond_4b

    :cond_39
    iget-object p2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    .line 327
    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p2

    if-eqz p2, :cond_4b

    .line 328
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    .line 329
    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_5/IRadio;->getVoiceRegistrationState_1_5(I)V

    goto :goto_50

    .line 331
    :cond_4b
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getVoiceRegistrationState(I)V

    :goto_50
    return-void
.end method

.method public blacklist isCellularIdentifierTransparencyEnabled(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 946
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 947
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 948
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->isCellularIdentifierTransparencyEnabled(I)V

    :cond_12
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    if-nez v0, :cond_a

    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public blacklist isN1ModeEnabled(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 903
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 904
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 905
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->isN1ModeEnabled(I)V

    :cond_12
    return-void
.end method

.method public blacklist isNrDualConnectivityEnabled(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 341
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 342
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 343
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->isNrDualConnectivityEnabled(I)V

    goto :goto_24

    .line 345
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->isNrDualConnectivityEnabled(I)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist isNullCipherAndIntegrityEnabled(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 889
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 890
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 891
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->isNullCipherAndIntegrityEnabled(I)V

    :cond_12
    return-void
.end method

.method public blacklist isSecurityAlgorithmsUpdatedEnabled(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 960
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 961
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 962
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->isSecurityAlgorithmsUpdatedEnabled(I)V

    :cond_12
    return-void
.end method

.method public blacklist responseAcknowledgement()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 355
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 356
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 357
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0}, Landroid/hardware/radio/network/IRadioNetwork;->responseAcknowledgement()V

    goto :goto_18

    .line 359
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0}, Landroid/hardware/radio/V1_4/IRadio;->responseAcknowledgement()V

    :goto_18
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Landroid/hardware/radio/network/IRadioNetwork;)Lcom/android/internal/telephony/HalVersion;
    .registers 7

    .line 71
    const-string v0, "RadioNetworkProxy"

    .line 73
    :try_start_2
    invoke-interface {p2}, Landroid/hardware/radio/network/IRadioNetwork;->getInterfaceVersion()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/RIL;->getServiceHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object p1
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_a} :catch_b

    goto :goto_20

    :catch_b
    move-exception v1

    .line 75
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :goto_20
    iput-object p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 78
    iput-object p2, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    const/4 p1, 0x1

    .line 79
    iput-boolean p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mIsAidl:Z

    .line 81
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AIDL initialized mHalVersion="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object p0
.end method

.method public blacklist setAllowedNetworkTypesBitmap(II)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 371
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2c

    .line 372
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 373
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    .line 374
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessFamilyAidl(I)I

    move-result p2

    .line 373
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setAllowedNetworkTypesBitmap(II)V

    goto :goto_2c

    .line 376
    :cond_21
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    .line 377
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessFamily(I)I

    move-result p2

    .line 376
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->setAllowedNetworkTypesBitmap(II)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public blacklist setBandMode(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 401
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 402
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 403
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setBandMode(II)V

    goto :goto_18

    .line 405
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setBandMode(II)V

    :goto_18
    return-void
.end method

.method public blacklist setBarringPassword(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 419
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 420
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 421
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/network/IRadioNetwork;->setBarringPassword(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 423
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_4/IRadio;->setBarringPassword(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist setCdmaRoamingPreference(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 434
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 435
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 436
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setCdmaRoamingPreference(II)V

    goto :goto_18

    .line 438
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setCdmaRoamingPreference(II)V

    :goto_18
    return-void
.end method

.method public blacklist setCellInfoListRate(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 449
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 450
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 451
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setCellInfoListRate(II)V

    goto :goto_18

    .line 453
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setCellInfoListRate(II)V

    :goto_18
    return-void
.end method

.method public blacklist setCellularIdentifierTransparencyEnabled(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 933
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 934
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 935
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setCellularIdentifierTransparencyEnabled(IZ)V

    :cond_12
    return-void
.end method

.method public blacklist setEmergencyMode(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 810
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 811
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 812
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setEmergencyMode(II)V

    :cond_12
    return-void
.end method

.method public blacklist setIndicationFilter(II)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 464
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 465
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 466
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    and-int/lit8 p2, p2, 0x7f

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setIndicationFilter(II)V

    goto :goto_30

    .line 467
    :cond_15
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 468
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    and-int/lit8 p2, p2, 0x7f

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_5/IRadio;->setIndicationFilter_1_5(II)V

    goto :goto_30

    .line 471
    :cond_29
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    and-int/lit8 p2, p2, 0x1f

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setIndicationFilter_1_2(II)V

    :goto_30
    return-void
.end method

.method public blacklist setLinkCapacityReportingCriteria(IIII[I[II)V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    move-object v0, p0

    .line 493
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    .line 494
    :cond_8
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 495
    iget-object v2, v0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    .line 497
    invoke-static/range {p7 .. p7}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetworkAidl(I)I

    move-result v9

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    .line 495
    invoke-interface/range {v2 .. v9}, Landroid/hardware/radio/network/IRadioNetwork;->setLinkCapacityReportingCriteria(IIII[I[II)V

    goto :goto_5d

    .line 498
    :cond_1f
    iget-object v1, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v2, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 499
    iget-object v0, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    move-object v1, v0

    check-cast v1, Landroid/hardware/radio/V1_5/IRadio;

    .line 501
    invoke-static {p5}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v6

    .line 502
    invoke-static/range {p6 .. p6}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v7

    .line 503
    invoke-static/range {p7 .. p7}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetwork(I)I

    move-result v8

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 499
    invoke-interface/range {v1 .. v8}, Landroid/hardware/radio/V1_5/IRadio;->setLinkCapacityReportingCriteria_1_5(IIIILjava/util/ArrayList;Ljava/util/ArrayList;I)V

    goto :goto_5d

    :cond_42
    const/4 v1, 0x6

    move/from16 v2, p7

    if-eq v2, v1, :cond_5e

    .line 508
    iget-object v0, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    .line 510
    invoke-static {p5}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v7

    .line 511
    invoke-static/range {p6 .. p6}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v8

    .line 512
    invoke-static/range {p7 .. p7}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetwork(I)I

    move-result v9

    move-object v2, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    .line 508
    invoke-interface/range {v2 .. v9}, Landroid/hardware/radio/V1_4/IRadio;->setLinkCapacityReportingCriteria(IIIILjava/util/ArrayList;Ljava/util/ArrayList;I)V

    :goto_5d
    return-void

    .line 506
    :cond_5e
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NGRAN unsupported on IRadio version: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist setLocationUpdates(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 524
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 525
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 526
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setLocationUpdates(IZ)V

    goto :goto_18

    .line 528
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setLocationUpdates(IZ)V

    :goto_18
    return-void
.end method

.method public blacklist setN1ModeEnabled(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 918
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 919
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 920
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setN1ModeEnabled(IZ)V

    :cond_12
    return-void
.end method

.method public blacklist setNetworkSelectionModeAutomatic(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 538
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 539
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 540
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->setNetworkSelectionModeAutomatic(I)V

    goto :goto_18

    .line 542
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->setNetworkSelectionModeAutomatic(I)V

    :goto_18
    return-void
.end method

.method public blacklist setNetworkSelectionModeManual(ILjava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 555
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 556
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 557
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    .line 558
    invoke-static {p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetworkAidl(I)I

    move-result p3

    .line 557
    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/network/IRadioNetwork;->setNetworkSelectionModeManual(ILjava/lang/String;I)V

    goto :goto_32

    .line 559
    :cond_17
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 560
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    .line 561
    invoke-static {p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessNetworks(I)I

    move-result p3

    .line 560
    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_5/IRadio;->setNetworkSelectionModeManual_1_5(ILjava/lang/String;I)V

    goto :goto_32

    .line 563
    :cond_2d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setNetworkSelectionModeManual(ILjava/lang/String;)V

    :goto_32
    return-void
.end method

.method public blacklist setNrDualConnectivityState(IB)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 575
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 576
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 577
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setNrDualConnectivityState(IB)V

    goto :goto_24

    .line 579
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->setNrDualConnectivityState(IB)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist setNullCipherAndIntegrityEnabled(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 875
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 876
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 877
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setNullCipherAndIntegrityEnabled(IZ)V

    :cond_12
    return-void
.end method

.method public blacklist setPreferredNetworkTypeBitmap(II)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 389
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_1a

    .line 390
    :cond_11
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    .line 391
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessFamily(I)I

    move-result p2

    .line 390
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setPreferredNetworkTypeBitmap(II)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method public blacklist setSecurityAlgorithmsUpdatedEnabled(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 976
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 977
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 978
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setSecurityAlgorithmsUpdatedEnabled(IZ)V

    :cond_12
    return-void
.end method

.method public blacklist setSignalStrengthReportingCriteria(ILjava/util/List;)V
    .registers 10
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/telephony/SignalThresholdInfo;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 592
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 593
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 595
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/hardware/radio/network/SignalThresholdInfo;

    const/4 v1, 0x0

    .line 596
    :goto_14
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 598
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SignalThresholdInfo;

    .line 597
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertToHalSignalThresholdInfoAidl(Landroid/telephony/SignalThresholdInfo;)Landroid/hardware/radio/network/SignalThresholdInfo;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 600
    :cond_29
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/network/IRadioNetwork;->setSignalStrengthReportingCriteria(I[Landroid/hardware/radio/network/SignalThresholdInfo;)V

    goto :goto_8c

    .line 601
    :cond_2f
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 602
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SignalThresholdInfo;

    .line 603
    iget-object v1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast v1, Landroid/hardware/radio/V1_5/IRadio;

    .line 605
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertToHalSignalThresholdInfo(Landroid/telephony/SignalThresholdInfo;)Landroid/hardware/radio/V1_5/SignalThresholdInfo;

    move-result-object v2

    .line 607
    invoke-virtual {v0}, Landroid/telephony/SignalThresholdInfo;->getRadioAccessNetworkType()I

    move-result v0

    .line 606
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetwork(I)I

    move-result v0

    .line 604
    invoke-interface {v1, p1, v2, v0}, Landroid/hardware/radio/V1_5/IRadio;->setSignalStrengthReportingCriteria_1_5(ILandroid/hardware/radio/V1_5/SignalThresholdInfo;I)V

    goto :goto_3d

    .line 610
    :cond_5d
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_61
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SignalThresholdInfo;

    .line 611
    iget-object v1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    .line 612
    invoke-virtual {v0}, Landroid/telephony/SignalThresholdInfo;->getHysteresisMs()I

    move-result v3

    .line 613
    invoke-virtual {v0}, Landroid/telephony/SignalThresholdInfo;->getHysteresisDb()I

    move-result v4

    .line 614
    invoke-virtual {v0}, Landroid/telephony/SignalThresholdInfo;->getThresholds()[I

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v5

    .line 616
    invoke-virtual {v0}, Landroid/telephony/SignalThresholdInfo;->getRadioAccessNetworkType()I

    move-result v0

    .line 615
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetwork(I)I

    move-result v6

    move v2, p1

    .line 611
    invoke-interface/range {v1 .. v6}, Landroid/hardware/radio/V1_4/IRadio;->setSignalStrengthReportingCriteria(IIILjava/util/ArrayList;I)V

    goto :goto_61

    :cond_8c
    :goto_8c
    return-void
.end method

.method public blacklist setSuppServiceNotifications(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 628
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 629
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 630
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setSuppServiceNotifications(IZ)V

    goto :goto_18

    .line 632
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setSuppServiceNotifications(IZ)V

    :goto_18
    return-void
.end method

.method public blacklist setSystemSelectionChannels(ILjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/telephony/RadioAccessSpecifier;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 644
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 645
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 646
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 647
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda3;-><init>()V

    .line 648
    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroid/hardware/radio/network/RadioAccessSpecifier;

    .line 646
    invoke-interface {p0, p1, v0, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setSystemSelectionChannels(IZ[Landroid/hardware/radio/network/RadioAccessSpecifier;)V

    goto :goto_8c

    .line 649
    :cond_31
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 650
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    .line 651
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda4;-><init>()V

    .line 652
    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda5;-><init>()V

    .line 653
    invoke-static {v1}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    .line 650
    invoke-interface {p0, p1, v0, p2}, Landroid/hardware/radio/V1_5/IRadio;->setSystemSelectionChannels_1_5(IZLjava/util/ArrayList;)V

    goto :goto_8c

    .line 655
    :cond_65
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 656
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda6;-><init>()V

    .line 657
    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda5;-><init>()V

    .line 658
    invoke-static {v1}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    .line 655
    invoke-interface {p0, p1, v0, p2}, Landroid/hardware/radio/V1_4/IRadio;->setSystemSelectionChannels(IZLjava/util/ArrayList;)V

    :goto_8c
    return-void
.end method

.method public blacklist setUsageSetting(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 795
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 796
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 797
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->setUsageSetting(II)V

    :cond_12
    return-void
.end method

.method public blacklist startNetworkScan(ILandroid/telephony/NetworkScanRequest;Lcom/android/internal/telephony/HalVersion;Landroid/os/Message;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 671
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 672
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_85

    .line 673
    new-instance p3, Landroid/hardware/radio/network/NetworkScanRequest;

    invoke-direct {p3}, Landroid/hardware/radio/network/NetworkScanRequest;-><init>()V

    .line 675
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getScanType()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/network/NetworkScanRequest;->type:I

    .line 676
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getSearchPeriodicity()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/network/NetworkScanRequest;->interval:I

    .line 677
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getMaxSearchTime()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/network/NetworkScanRequest;->maxSearchTime:I

    .line 678
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getIncrementalResultsPeriodicity()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/network/NetworkScanRequest;->incrementalResultsPeriodicity:I

    .line 679
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getIncrementalResults()Z

    move-result v0

    iput-boolean v0, p3, Landroid/hardware/radio/network/NetworkScanRequest;->incrementalResults:Z

    .line 680
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getPlmns()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p3, Landroid/hardware/radio/network/NetworkScanRequest;->mccMncs:[Ljava/lang/String;

    .line 681
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 683
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getSpecifiers()[Landroid/telephony/RadioAccessSpecifier;

    move-result-object p2

    array-length v4, p2

    :goto_52
    if-ge v3, v4, :cond_6d

    aget-object v5, p2, v3

    .line 685
    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessSpecifierAidl(Landroid/telephony/RadioAccessSpecifier;)Landroid/hardware/radio/network/RadioAccessSpecifier;

    move-result-object v5

    if-nez v5, :cond_67

    .line 688
    invoke-static {v1}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object p0

    .line 687
    invoke-static {p4, v2, p0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 689
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 692
    :cond_67
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_52

    .line 694
    :cond_6d
    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance p4, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda1;

    invoke-direct {p4}, Lcom/android/internal/telephony/RadioNetworkProxy$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p2, p4}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroid/hardware/radio/network/RadioAccessSpecifier;

    iput-object p2, p3, Landroid/hardware/radio/network/NetworkScanRequest;->specifiers:[Landroid/hardware/radio/network/RadioAccessSpecifier;

    .line 696
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p3}, Landroid/hardware/radio/network/IRadioNetwork;->startNetworkScan(ILandroid/hardware/radio/network/NetworkScanRequest;)V

    goto/16 :goto_142

    :cond_85
    if-eqz p3, :cond_8f

    .line 697
    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    .line 698
    invoke-virtual {p3, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p3

    if-eqz p3, :cond_ef

    :cond_8f
    iget-object p3, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    .line 699
    invoke-virtual {p3, v0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p3

    if-eqz p3, :cond_ef

    .line 700
    new-instance p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;

    invoke-direct {p3}, Landroid/hardware/radio/V1_5/NetworkScanRequest;-><init>()V

    .line 702
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getScanType()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;->type:I

    .line 703
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getSearchPeriodicity()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;->interval:I

    .line 704
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getMaxSearchTime()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;->maxSearchTime:I

    .line 705
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getIncrementalResultsPeriodicity()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;->incrementalResultsPeriodicity:I

    .line 706
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getIncrementalResults()Z

    move-result v0

    iput-boolean v0, p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;->incrementalResults:Z

    .line 707
    iget-object v0, p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;->mccMncs:Ljava/util/ArrayList;

    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getPlmns()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 708
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getSpecifiers()[Landroid/telephony/RadioAccessSpecifier;

    move-result-object p2

    array-length v0, p2

    :goto_ca
    if-ge v3, v0, :cond_e7

    aget-object v4, p2, v3

    .line 710
    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessSpecifier15(Landroid/telephony/RadioAccessSpecifier;)Landroid/hardware/radio/V1_5/RadioAccessSpecifier;

    move-result-object v4

    if-nez v4, :cond_df

    .line 713
    invoke-static {v1}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object p0

    .line 712
    invoke-static {p4, v2, p0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 714
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 717
    :cond_df
    iget-object v5, p3, Landroid/hardware/radio/V1_5/NetworkScanRequest;->specifiers:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_ca

    .line 719
    :cond_e7
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    invoke-interface {p0, p1, p3}, Landroid/hardware/radio/V1_5/IRadio;->startNetworkScan_1_5(ILandroid/hardware/radio/V1_5/NetworkScanRequest;)V

    goto :goto_142

    .line 722
    :cond_ef
    new-instance p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;

    invoke-direct {p3}, Landroid/hardware/radio/V1_2/NetworkScanRequest;-><init>()V

    .line 724
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getScanType()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;->type:I

    .line 725
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getSearchPeriodicity()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;->interval:I

    .line 726
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getMaxSearchTime()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;->maxSearchTime:I

    .line 727
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getIncrementalResultsPeriodicity()I

    move-result v0

    iput v0, p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;->incrementalResultsPeriodicity:I

    .line 728
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getIncrementalResults()Z

    move-result v0

    iput-boolean v0, p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;->incrementalResults:Z

    .line 729
    iget-object v0, p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;->mccMncs:Ljava/util/ArrayList;

    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getPlmns()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 731
    invoke-virtual {p2}, Landroid/telephony/NetworkScanRequest;->getSpecifiers()[Landroid/telephony/RadioAccessSpecifier;

    move-result-object p2

    array-length v0, p2

    :goto_120
    if-ge v3, v0, :cond_13d

    aget-object v4, p2, v3

    .line 733
    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessSpecifier11(Landroid/telephony/RadioAccessSpecifier;)Landroid/hardware/radio/V1_1/RadioAccessSpecifier;

    move-result-object v4

    if-nez v4, :cond_135

    .line 736
    invoke-static {v1}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object p0

    .line 735
    invoke-static {p4, v2, p0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 737
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 740
    :cond_135
    iget-object v5, p3, Landroid/hardware/radio/V1_2/NetworkScanRequest;->specifiers:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_120

    .line 742
    :cond_13d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p3}, Landroid/hardware/radio/V1_4/IRadio;->startNetworkScan_1_4(ILandroid/hardware/radio/V1_2/NetworkScanRequest;)V

    :goto_142
    return-void
.end method

.method public blacklist stopNetworkScan(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 752
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 753
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 754
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1}, Landroid/hardware/radio/network/IRadioNetwork;->stopNetworkScan(I)V

    goto :goto_18

    .line 756
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->stopNetworkScan(I)V

    :goto_18
    return-void
.end method

.method public blacklist supplyNetworkDepersonalization(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 767
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 768
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 769
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->supplyNetworkDepersonalization(ILjava/lang/String;)V

    goto :goto_18

    .line 771
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->supplyNetworkDepersonalization(ILjava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist triggerEmergencyNetworkScan(ILandroid/hardware/radio/network/EmergencyNetworkScanTrigger;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 827
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 828
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 829
    iget-object p0, p0, Lcom/android/internal/telephony/RadioNetworkProxy;->mNetworkProxy:Landroid/hardware/radio/network/IRadioNetwork;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/network/IRadioNetwork;->triggerEmergencyNetworkScan(ILandroid/hardware/radio/network/EmergencyNetworkScanTrigger;)V

    :cond_12
    return-void
.end method
