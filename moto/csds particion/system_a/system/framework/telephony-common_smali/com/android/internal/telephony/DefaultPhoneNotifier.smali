.class public Lcom/android/internal/telephony/DefaultPhoneNotifier;
.super Ljava/lang/Object;
.source "DefaultPhoneNotifier.java"

# interfaces
.implements Lcom/android/internal/telephony/PhoneNotifier;


# instance fields
.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 4
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    const-string v0, "telephony_registry"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyRegistryManager;

    iput-object p1, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 70
    iput-object p2, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    return-void
.end method

.method public static blacklist convertPreciseCallState(Lcom/android/internal/telephony/Call$State;)I
    .registers 2

    .line 334
    sget-object v0, Lcom/android/internal/telephony/DefaultPhoneNotifier$1;->$SwitchMap$com$android$internal$telephony$Call$State:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_1e

    const/4 p0, 0x0

    return p0

    :pswitch_d
    const/16 p0, 0x8

    return p0

    :pswitch_10
    const/4 p0, 0x7

    return p0

    :pswitch_12
    const/4 p0, 0x6

    return p0

    :pswitch_14
    const/4 p0, 0x5

    return p0

    :pswitch_16
    const/4 p0, 0x4

    return p0

    :pswitch_18
    const/4 p0, 0x3

    return p0

    :pswitch_1a
    const/4 p0, 0x2

    return p0

    :pswitch_1c
    const/4 p0, 0x1

    return p0

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method


# virtual methods
.method public blacklist notifyAllowedNetworkTypesChanged(Lcom/android/internal/telephony/Phone;IJ)V
    .registers 11

    .line 295
    iget-object v0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 296
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    move v3, p2

    move-wide v4, p3

    .line 295
    invoke-virtual/range {v0 .. v5}, Landroid/telephony/TelephonyRegistryManager;->notifyAllowedNetworkTypesChanged(IIIJ)V

    return-void
.end method

.method public blacklist notifyBarringInfoChanged(Lcom/android/internal/telephony/Phone;Landroid/telephony/BarringInfo;)V
    .registers 4

    .line 275
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyBarringInfoChanged(IILandroid/telephony/BarringInfo;)V

    return-void
.end method

.method public blacklist notifyCallForwardingChanged(Lcom/android/internal/telephony/Phone;)V
    .registers 5

    .line 127
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyCallForwardingChanged: subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", isCFActive="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getCallForwardingIndicator()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 128
    const-string v2, "DefaultPhoneNotifier"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 132
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getCallForwardingIndicator()Z

    move-result p1

    .line 131
    invoke-virtual {p0, v0, p1}, Landroid/telephony/TelephonyRegistryManager;->notifyCallForwardingChanged(IZ)V

    return-void
.end method

.method public blacklist notifyCallQualityChanged(Lcom/android/internal/telephony/Phone;Landroid/telephony/CallQuality;I)V
    .registers 5

    .line 256
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/telephony/TelephonyRegistryManager;->notifyCallQualityChanged(IILandroid/telephony/CallQuality;I)V

    return-void
.end method

.method public blacklist notifyCallbackModeStarted(Lcom/android/internal/telephony/Phone;I)V
    .registers 4

    .line 313
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 314
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 313
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyCallBackModeStarted(III)V

    return-void
.end method

.method public blacklist notifyCallbackModeStopped(Lcom/android/internal/telephony/Phone;II)V
    .registers 5

    .line 320
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 321
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 320
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/telephony/TelephonyRegistryManager;->notifyCallbackModeStopped(IIII)V

    return-void
.end method

.method public blacklist notifyCarrierRoamingNtnModeChanged(Lcom/android/internal/telephony/Phone;Z)V
    .registers 3

    .line 326
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyCarrierRoamingNtnModeChanged(IZ)V

    return-void
.end method

.method public blacklist notifyCellInfo(Lcom/android/internal/telephony/Phone;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    .line 163
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 164
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyCellInfoChanged(ILjava/util/List;)V

    return-void
.end method

.method public blacklist notifyCellLocation(Lcom/android/internal/telephony/Phone;Landroid/telephony/CellIdentity;)V
    .registers 3

    .line 157
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 158
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyCellLocation(ILandroid/telephony/CellIdentity;)V

    return-void
.end method

.method public blacklist notifyDataActivationStateChanged(Lcom/android/internal/telephony/Phone;I)V
    .registers 4

    .line 209
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 210
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 209
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyDataActivationStateChanged(III)V

    return-void
.end method

.method public blacklist notifyDataActivity(Lcom/android/internal/telephony/Phone;)V
    .registers 4

    .line 138
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 140
    iget-object v1, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->notifyDataActivityChangedWithSlot()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 141
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 142
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 143
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getDataActivityState()I

    move-result p1

    .line 142
    invoke-virtual {p0, v1, v0, p1}, Landroid/telephony/TelephonyRegistryManager;->notifyDataActivityChanged(III)V

    goto :goto_23

    .line 145
    :cond_1a
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getDataActivityState()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/telephony/TelephonyRegistryManager;->notifyDataActivityChanged(II)V

    :goto_23
    return-void
.end method

.method public blacklist notifyDataConnection(Lcom/android/internal/telephony/Phone;Landroid/telephony/PreciseDataConnectionState;)V
    .registers 4

    .line 151
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 152
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 151
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyDataConnectionForSubscriber(IILandroid/telephony/PreciseDataConnectionState;)V

    return-void
.end method

.method public blacklist notifyDataEnabled(Lcom/android/internal/telephony/Phone;ZI)V
    .registers 5

    .line 288
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/telephony/TelephonyRegistryManager;->notifyDataEnabled(IIZI)V

    return-void
.end method

.method public blacklist notifyDisconnectCause(Lcom/android/internal/telephony/Phone;II)V
    .registers 5

    .line 193
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/telephony/TelephonyRegistryManager;->notifyDisconnectCause(IIII)V

    return-void
.end method

.method public blacklist notifyDisplayInfoChanged(Lcom/android/internal/telephony/Phone;Landroid/telephony/TelephonyDisplayInfo;)V
    .registers 4

    .line 227
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyDisplayInfoChanged(IILandroid/telephony/TelephonyDisplayInfo;)V

    return-void
.end method

.method public blacklist notifyEmergencyNumberList(Lcom/android/internal/telephony/Phone;)V
    .registers 3

    .line 244
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/telephony/TelephonyRegistryManager;->notifyEmergencyNumberList(II)V

    return-void
.end method

.method public blacklist notifyImsDisconnectCause(Lcom/android/internal/telephony/Phone;Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 199
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyImsDisconnectCause(ILandroid/telephony/ims/ImsReasonInfo;)V

    return-void
.end method

.method public blacklist notifyLinkCapacityEstimateChanged(Lcom/android/internal/telephony/Phone;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Ljava/util/List<",
            "Landroid/telephony/LinkCapacityEstimate;",
            ">;)V"
        }
    .end annotation

    .line 302
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 303
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 302
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyLinkCapacityEstimateChanged(IILjava/util/List;)V

    return-void
.end method

.method public blacklist notifyMediaQualityStatusChanged(Lcom/android/internal/telephony/Phone;Landroid/telephony/ims/MediaQualityStatus;)V
    .registers 4

    .line 262
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 263
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 262
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyMediaQualityStatusChanged(IILandroid/telephony/ims/MediaQualityStatus;)V

    return-void
.end method

.method public blacklist notifyMessageWaitingChanged(Lcom/android/internal/telephony/Phone;)V
    .registers 4

    .line 119
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 120
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 121
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 122
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getMessageWaitingIndicator()Z

    move-result p1

    .line 121
    invoke-virtual {p0, v0, v1, p1}, Landroid/telephony/TelephonyRegistryManager;->notifyMessageWaitingChanged(IIZ)V

    return-void
.end method

.method public blacklist notifyOutgoingEmergencySms(Lcom/android/internal/telephony/Phone;Landroid/telephony/emergency/EmergencyNumber;)V
    .registers 4

    .line 249
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 250
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 249
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyOutgoingEmergencySms(IILandroid/telephony/emergency/EmergencyNumber;)V

    return-void
.end method

.method public blacklist notifyPhoneCapabilityChanged(Landroid/telephony/PhoneCapability;)V
    .registers 2

    .line 233
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyRegistryManager;->notifyPhoneCapabilityChanged(Landroid/telephony/PhoneCapability;)V

    return-void
.end method

.method public blacklist notifyPhoneState(Lcom/android/internal/telephony/Phone;)V
    .registers 6

    .line 75
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 76
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 77
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    if-eqz v0, :cond_1d

    .line 79
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getEarliestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v3

    if-eqz v3, :cond_1d

    .line 80
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getEarliestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    .line 82
    :cond_1d
    const-string v0, ""

    :goto_1f
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 83
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConstantConversions;->convertCallState(Lcom/android/internal/telephony/PhoneConstants$State;)I

    move-result p1

    .line 82
    invoke-virtual {p0, v2, v1, p1, v0}, Landroid/telephony/TelephonyRegistryManager;->notifyCallStateChanged(IIILjava/lang/String;)V

    return-void
.end method

.method public blacklist notifyPhysicalChannelConfig(Lcom/android/internal/telephony/Phone;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Ljava/util/List<",
            "Landroid/telephony/PhysicalChannelConfig;",
            ">;)V"
        }
    .end annotation

    .line 282
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 283
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 282
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyPhysicalChannelConfigForSubscriber(IILjava/util/List;)V

    return-void
.end method

.method public blacklist notifyPreciseCallState(Lcom/android/internal/telephony/Phone;[Ljava/lang/String;[I[I)V
    .registers 15

    .line 179
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    .line 180
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v1

    .line 181
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    if-eqz v0, :cond_3e

    if-eqz v1, :cond_3e

    if-eqz v2, :cond_3e

    .line 184
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/DefaultPhoneNotifier;->convertPreciseCallState(Lcom/android/internal/telephony/Call$State;)I

    move-result v0

    .line 185
    invoke-virtual {v1}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/DefaultPhoneNotifier;->convertPreciseCallState(Lcom/android/internal/telephony/Call$State;)I

    move-result v1

    .line 186
    invoke-virtual {v2}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/DefaultPhoneNotifier;->convertPreciseCallState(Lcom/android/internal/telephony/Call$State;)I

    move-result v2

    filled-new-array {v0, v1, v2}, [I

    move-result-object v6

    .line 187
    iget-object v3, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v5

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    invoke-virtual/range {v3 .. v9}, Landroid/telephony/TelephonyRegistryManager;->notifyPreciseCallState(II[I[Ljava/lang/String;[I[I)V

    :cond_3e
    return-void
.end method

.method public blacklist notifyRadioPowerStateChanged(Lcom/android/internal/telephony/Phone;I)V
    .registers 4

    .line 238
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyRadioPowerStateChanged(III)V

    return-void
.end method

.method public blacklist notifyRegistrationFailed(Lcom/android/internal/telephony/Phone;Landroid/telephony/CellIdentity;Ljava/lang/String;III)V
    .registers 15
    .param p2    # Landroid/telephony/CellIdentity;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 269
    iget-object v0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Landroid/telephony/TelephonyRegistryManager;->notifyRegistrationFailed(IILandroid/telephony/CellIdentity;Ljava/lang/String;III)V

    return-void
.end method

.method public blacklist notifyServiceState(Lcom/android/internal/telephony/Phone;)V
    .registers 4

    .line 88
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/internal/telephony/DefaultPhoneNotifier;->notifyServiceStateForSubId(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)V

    return-void
.end method

.method public blacklist notifyServiceStateForSubId(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)V
    .registers 7

    .line 93
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyServiceStateForSubId: mRegistryMgr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " ss="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " sender="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " phondId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " subId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DefaultPhoneNotifier"

    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_46

    .line 98
    new-instance p2, Landroid/telephony/ServiceState;

    invoke-direct {p2}, Landroid/telephony/ServiceState;-><init>()V

    .line 99
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->setStateOutOfService()V

    .line 101
    :cond_46
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p0, v0, p3, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyServiceStateChanged(IILandroid/telephony/ServiceState;)V

    return-void
.end method

.method public blacklist notifySignalStrength(Lcom/android/internal/telephony/Phone;)V
    .registers 4

    .line 106
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 107
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 113
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    .line 114
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object p1

    .line 113
    invoke-virtual {p0, v0, v1, p1}, Landroid/telephony/TelephonyRegistryManager;->notifySignalStrengthChanged(IILandroid/telephony/SignalStrength;)V

    return-void
.end method

.method public blacklist notifySimultaneousCellularCallingSubscriptionsChanged(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 308
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyRegistryManager;->notifySimultaneousCellularCallingSubscriptionsChanged(Ljava/util/Set;)V

    return-void
.end method

.method public blacklist notifySrvccStateChanged(Lcom/android/internal/telephony/Phone;I)V
    .registers 3

    .line 204
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifySrvccStateChanged(II)V

    return-void
.end method

.method public blacklist notifyUserMobileDataStateChanged(Lcom/android/internal/telephony/Phone;Z)V
    .registers 4

    .line 221
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 222
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 221
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyUserMobileDataStateChanged(IIZ)V

    return-void
.end method

.method public blacklist notifyVoiceActivationStateChanged(Lcom/android/internal/telephony/Phone;I)V
    .registers 4

    .line 215
    iget-object p0, p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;->mTelephonyRegistryMgr:Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 216
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 215
    invoke-virtual {p0, v0, p1, p2}, Landroid/telephony/TelephonyRegistryManager;->notifyVoiceActivationStateChanged(III)V

    return-void
.end method
