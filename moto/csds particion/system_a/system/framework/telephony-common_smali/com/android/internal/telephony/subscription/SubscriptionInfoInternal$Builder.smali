.class public Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
.super Ljava/lang/Object;
.source "SubscriptionInfoInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAlertSoundDuration:I

.field private blacklist mAllowedNetworkTypesForReasons:Ljava/lang/String;

.field private blacklist mAreUiccApplicationsEnabled:I

.field private blacklist mCardId:I

.field private blacklist mCardString:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mCarrierConfigAccessRules:[B
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mCarrierId:I

.field private blacklist mCarrierName:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mCountryIso:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDataRoaming:I

.field private blacklist mDeviceToDeviceStatusSharingContacts:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDeviceToDeviceStatusSharingPreference:I

.field private blacklist mDisplayName:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDisplayNameSource:I

.field private blacklist mEhplmns:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mEnabledMobileDataPolicies:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mGroupOwner:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mGroupUuid:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mHplmns:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIccId:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIconTint:I

.field private blacklist mId:I

.field private blacklist mImsi:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIsAlertSpeechEnabled:I

.field private blacklist mIsAlertVibrationEnabled:I

.field private blacklist mIsAmberAlertEnabled:I

.field private blacklist mIsAreaInfoMessageEnabled:I

.field private blacklist mIsCrossSimCallingEnabled:I

.field private blacklist mIsEmbedded:I

.field private blacklist mIsEmergencyAlertEnabled:I

.field private blacklist mIsEnhanced4GModeEnabled:I

.field private blacklist mIsEtwsTestAlertEnabled:I

.field private blacklist mIsExtremeThreatAlertEnabled:I

.field private blacklist mIsGroupDisabled:Z

.field private blacklist mIsNrAdvancedCallingEnabled:I

.field private blacklist mIsOnlyNonTerrestrialNetwork:I

.field private blacklist mIsOpportunistic:I

.field private blacklist mIsOptOutDialogEnabled:I

.field private blacklist mIsRcsUceEnabled:I

.field private blacklist mIsRemovableEmbedded:I

.field private blacklist mIsSatelliteAttachEnabledForCarrier:I

.field private blacklist mIsSatelliteEnabled:I

.field private blacklist mIsSatelliteEntitlementStatus:I

.field private blacklist mIsSevereThreatAlertEnabled:I

.field private blacklist mIsTestAlertEnabled:I

.field private blacklist mIsVideoTelephonyEnabled:I

.field private blacklist mIsVoImsOptInEnabled:I

.field private blacklist mIsWifiCallingEnabled:I

.field private blacklist mIsWifiCallingEnabledForRoaming:I

.field private blacklist mLastUsedTPMessageReference:I

.field private blacklist mMcc:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mMnc:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mNativeAccessRules:[B
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mNumber:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mNumberFromCarrier:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mNumberFromIms:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPortIndex:I

.field private blacklist mProfileClass:I

.field private blacklist mRcsConfig:[B

.field private blacklist mReminderInterval:I

.field private blacklist mSatelliteEntitlementPlmns:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mServiceCapabilities:I

.field private blacklist mSimSlotIndex:I

.field private blacklist mTransferStatus:I

.field private blacklist mType:I

.field private blacklist mUsageSetting:I

.field private blacklist mUserId:I

.field private blacklist mWifiCallingMode:I

.field private blacklist mWifiCallingModeForRoaming:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAlertSoundDuration(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAlertSoundDuration:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAllowedNetworkTypesForReasons(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAllowedNetworkTypesForReasons:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAreUiccApplicationsEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAreUiccApplicationsEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCardId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCardString(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardString:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCarrierConfigAccessRules(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierConfigAccessRules:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCarrierId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCarrierName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountryIso(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCountryIso:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDataRoaming(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDataRoaming:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDeviceToDeviceStatusSharingContacts(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingContacts:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDeviceToDeviceStatusSharingPreference(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingPreference:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDisplayName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDisplayNameSource(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayNameSource:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEhplmns(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEhplmns:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEnabledMobileDataPolicies(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEnabledMobileDataPolicies:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGroupOwner(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupOwner:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGroupUuid(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupUuid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmHplmns(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mHplmns:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIccId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIccId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIconTint(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIconTint:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmImsi(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mImsi:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsAlertSpeechEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertSpeechEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsAlertVibrationEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertVibrationEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsAmberAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAmberAlertEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsAreaInfoMessageEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAreaInfoMessageEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsCrossSimCallingEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsCrossSimCallingEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsEmbedded(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmbedded:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsEmergencyAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmergencyAlertEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsEnhanced4GModeEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEnhanced4GModeEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsEtwsTestAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEtwsTestAlertEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsExtremeThreatAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsExtremeThreatAlertEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsGroupDisabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsGroupDisabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsNrAdvancedCallingEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsNrAdvancedCallingEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsOnlyNonTerrestrialNetwork(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOnlyNonTerrestrialNetwork:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsOpportunistic(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOpportunistic:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsOptOutDialogEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOptOutDialogEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsRcsUceEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRcsUceEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsRemovableEmbedded(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRemovableEmbedded:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSatelliteAttachEnabledForCarrier(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteAttachEnabledForCarrier:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSatelliteEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSatelliteEntitlementStatus(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEntitlementStatus:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSevereThreatAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSevereThreatAlertEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsTestAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsTestAlertEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsVideoTelephonyEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVideoTelephonyEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsVoImsOptInEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVoImsOptInEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsWifiCallingEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabled:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsWifiCallingEnabledForRoaming(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabledForRoaming:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLastUsedTPMessageReference(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mLastUsedTPMessageReference:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMcc(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMcc:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMnc(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMnc:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNativeAccessRules(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNativeAccessRules:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumber(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumber:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumberFromCarrier(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromCarrier:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumberFromIms(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromIms:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPortIndex(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mPortIndex:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmProfileClass(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mProfileClass:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRcsConfig(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mRcsConfig:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmReminderInterval(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mReminderInterval:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteEntitlementPlmns(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSatelliteEntitlementPlmns:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceCapabilities(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mServiceCapabilities:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSimSlotIndex(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSimSlotIndex:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTransferStatus(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mTransferStatus:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmType(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUsageSetting(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUsageSetting:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUserId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUserId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWifiCallingMode(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingMode:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWifiCallingModeForRoaming(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingModeForRoaming:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 6

    .line 1877
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1480
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mId:I

    .line 1485
    const-string v1, ""

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIccId:Ljava/lang/String;

    .line 1493
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSimSlotIndex:I

    .line 1499
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayName:Ljava/lang/String;

    .line 1506
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierName:Ljava/lang/String;

    .line 1512
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayNameSource:I

    const/4 v2, 0x0

    .line 1518
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIconTint:I

    .line 1523
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumber:Ljava/lang/String;

    .line 1531
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDataRoaming:I

    .line 1536
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMcc:Ljava/lang/String;

    .line 1542
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMnc:Ljava/lang/String;

    .line 1548
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEhplmns:Ljava/lang/String;

    .line 1554
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mHplmns:Ljava/lang/String;

    .line 1560
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmbedded:I

    .line 1565
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardString:Ljava/lang/String;

    .line 1572
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNativeAccessRules:[B

    .line 1579
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierConfigAccessRules:[B

    .line 1588
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRemovableEmbedded:I

    const/4 v3, 0x1

    .line 1593
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsExtremeThreatAlertEnabled:I

    .line 1598
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSevereThreatAlertEnabled:I

    .line 1603
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAmberAlertEnabled:I

    .line 1608
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmergencyAlertEnabled:I

    const/4 v4, 0x4

    .line 1613
    iput v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAlertSoundDuration:I

    .line 1618
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mReminderInterval:I

    .line 1623
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertVibrationEnabled:I

    .line 1628
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertSpeechEnabled:I

    .line 1633
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEtwsTestAlertEnabled:I

    .line 1638
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAreaInfoMessageEnabled:I

    .line 1643
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsTestAlertEnabled:I

    .line 1648
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOptOutDialogEnabled:I

    .line 1653
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEnhanced4GModeEnabled:I

    .line 1658
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVideoTelephonyEnabled:I

    .line 1663
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabled:I

    .line 1668
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingMode:I

    .line 1674
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingModeForRoaming:I

    .line 1680
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabledForRoaming:I

    .line 1685
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOpportunistic:I

    .line 1690
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupUuid:Ljava/lang/String;

    .line 1696
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCountryIso:Ljava/lang/String;

    .line 1704
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierId:I

    .line 1712
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mProfileClass:I

    .line 1718
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mType:I

    .line 1724
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupOwner:Ljava/lang/String;

    .line 1730
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEnabledMobileDataPolicies:Ljava/lang/String;

    .line 1736
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mImsi:Ljava/lang/String;

    .line 1742
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAreUiccApplicationsEnabled:I

    .line 1748
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRcsUceEnabled:I

    .line 1753
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsCrossSimCallingEnabled:I

    .line 1758
    new-array v4, v2, [B

    iput-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mRcsConfig:[B

    .line 1766
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAllowedNetworkTypesForReasons:Ljava/lang/String;

    .line 1771
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingPreference:I

    .line 1778
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVoImsOptInEnabled:I

    .line 1783
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingContacts:Ljava/lang/String;

    .line 1789
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsNrAdvancedCallingEnabled:I

    .line 1794
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromCarrier:Ljava/lang/String;

    .line 1800
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromIms:Ljava/lang/String;

    .line 1806
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mPortIndex:I

    .line 1811
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUsageSetting:I

    .line 1817
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mLastUsedTPMessageReference:I

    const/16 v0, -0x2710

    .line 1822
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUserId:I

    .line 1827
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEnabled:I

    .line 1832
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteAttachEnabledForCarrier:I

    .line 1837
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOnlyNonTerrestrialNetwork:I

    const/4 v0, -0x2

    .line 1843
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardId:I

    .line 1866
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEntitlementStatus:I

    .line 1871
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSatelliteEntitlementPlmns:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1885
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1480
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mId:I

    .line 1485
    const-string v1, ""

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIccId:Ljava/lang/String;

    .line 1493
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSimSlotIndex:I

    .line 1499
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayName:Ljava/lang/String;

    .line 1506
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierName:Ljava/lang/String;

    .line 1512
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayNameSource:I

    const/4 v2, 0x0

    .line 1518
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIconTint:I

    .line 1523
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumber:Ljava/lang/String;

    .line 1531
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDataRoaming:I

    .line 1536
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMcc:Ljava/lang/String;

    .line 1542
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMnc:Ljava/lang/String;

    .line 1548
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEhplmns:Ljava/lang/String;

    .line 1554
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mHplmns:Ljava/lang/String;

    .line 1560
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmbedded:I

    .line 1565
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardString:Ljava/lang/String;

    .line 1572
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNativeAccessRules:[B

    .line 1579
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierConfigAccessRules:[B

    .line 1588
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRemovableEmbedded:I

    const/4 v3, 0x1

    .line 1593
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsExtremeThreatAlertEnabled:I

    .line 1598
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSevereThreatAlertEnabled:I

    .line 1603
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAmberAlertEnabled:I

    .line 1608
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmergencyAlertEnabled:I

    const/4 v4, 0x4

    .line 1613
    iput v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAlertSoundDuration:I

    .line 1618
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mReminderInterval:I

    .line 1623
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertVibrationEnabled:I

    .line 1628
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertSpeechEnabled:I

    .line 1633
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEtwsTestAlertEnabled:I

    .line 1638
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAreaInfoMessageEnabled:I

    .line 1643
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsTestAlertEnabled:I

    .line 1648
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOptOutDialogEnabled:I

    .line 1653
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEnhanced4GModeEnabled:I

    .line 1658
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVideoTelephonyEnabled:I

    .line 1663
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabled:I

    .line 1668
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingMode:I

    .line 1674
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingModeForRoaming:I

    .line 1680
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabledForRoaming:I

    .line 1685
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOpportunistic:I

    .line 1690
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupUuid:Ljava/lang/String;

    .line 1696
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCountryIso:Ljava/lang/String;

    .line 1704
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierId:I

    .line 1712
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mProfileClass:I

    .line 1718
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mType:I

    .line 1724
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupOwner:Ljava/lang/String;

    .line 1730
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEnabledMobileDataPolicies:Ljava/lang/String;

    .line 1736
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mImsi:Ljava/lang/String;

    .line 1742
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAreUiccApplicationsEnabled:I

    .line 1748
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRcsUceEnabled:I

    .line 1753
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsCrossSimCallingEnabled:I

    .line 1758
    new-array v4, v2, [B

    iput-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mRcsConfig:[B

    .line 1766
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAllowedNetworkTypesForReasons:Ljava/lang/String;

    .line 1771
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingPreference:I

    .line 1778
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVoImsOptInEnabled:I

    .line 1783
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingContacts:Ljava/lang/String;

    .line 1789
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsNrAdvancedCallingEnabled:I

    .line 1794
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromCarrier:Ljava/lang/String;

    .line 1800
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromIms:Ljava/lang/String;

    .line 1806
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mPortIndex:I

    .line 1811
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUsageSetting:I

    .line 1817
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mLastUsedTPMessageReference:I

    const/16 v0, -0x2710

    .line 1822
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUserId:I

    .line 1827
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEnabled:I

    .line 1832
    iput v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteAttachEnabledForCarrier:I

    .line 1837
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOnlyNonTerrestrialNetwork:I

    const/4 v0, -0x2

    .line 1843
    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardId:I

    .line 1866
    iput v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEntitlementStatus:I

    .line 1871
    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSatelliteEntitlementPlmns:Ljava/lang/String;

    .line 1886
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mId:I

    .line 1887
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIccId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIccId:Ljava/lang/String;

    .line 1888
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmSimSlotIndex(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSimSlotIndex:I

    .line 1889
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmDisplayName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayName:Ljava/lang/String;

    .line 1890
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmCarrierName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierName:Ljava/lang/String;

    .line 1891
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmDisplayNameSource(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayNameSource:I

    .line 1892
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIconTint(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIconTint:I

    .line 1893
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmNumber(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumber:Ljava/lang/String;

    .line 1894
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmDataRoaming(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDataRoaming:I

    .line 1895
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmMcc(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMcc:Ljava/lang/String;

    .line 1896
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmMnc(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMnc:Ljava/lang/String;

    .line 1897
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmEhplmns(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEhplmns:Ljava/lang/String;

    .line 1898
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmHplmns(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mHplmns:Ljava/lang/String;

    .line 1899
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsEmbedded(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmbedded:I

    .line 1900
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmCardString(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardString:Ljava/lang/String;

    .line 1901
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmNativeAccessRules(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNativeAccessRules:[B

    .line 1902
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmCarrierConfigAccessRules(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierConfigAccessRules:[B

    .line 1903
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsRemovableEmbedded(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRemovableEmbedded:I

    .line 1904
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsExtremeThreatAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsExtremeThreatAlertEnabled:I

    .line 1905
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsSevereThreatAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSevereThreatAlertEnabled:I

    .line 1906
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsAmberAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAmberAlertEnabled:I

    .line 1907
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsEmergencyAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmergencyAlertEnabled:I

    .line 1908
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmAlertSoundDuration(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAlertSoundDuration:I

    .line 1909
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmReminderInterval(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mReminderInterval:I

    .line 1910
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsAlertVibrationEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertVibrationEnabled:I

    .line 1911
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsAlertSpeechEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertSpeechEnabled:I

    .line 1912
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsEtwsTestAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEtwsTestAlertEnabled:I

    .line 1913
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsAreaInfoMessageEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAreaInfoMessageEnabled:I

    .line 1914
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsTestAlertEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsTestAlertEnabled:I

    .line 1915
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsOptOutDialogEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOptOutDialogEnabled:I

    .line 1916
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsEnhanced4GModeEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEnhanced4GModeEnabled:I

    .line 1917
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsVideoTelephonyEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVideoTelephonyEnabled:I

    .line 1918
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsWifiCallingEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabled:I

    .line 1919
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmWifiCallingMode(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingMode:I

    .line 1920
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmWifiCallingModeForRoaming(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingModeForRoaming:I

    .line 1921
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsWifiCallingEnabledForRoaming(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabledForRoaming:I

    .line 1922
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsOpportunistic(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOpportunistic:I

    .line 1923
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmGroupUuid(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupUuid:Ljava/lang/String;

    .line 1924
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmCountryIso(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCountryIso:Ljava/lang/String;

    .line 1925
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmCarrierId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierId:I

    .line 1926
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmProfileClass(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mProfileClass:I

    .line 1927
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmType(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mType:I

    .line 1928
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmGroupOwner(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupOwner:Ljava/lang/String;

    .line 1929
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmEnabledMobileDataPolicies(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEnabledMobileDataPolicies:Ljava/lang/String;

    .line 1930
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmImsi(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mImsi:Ljava/lang/String;

    .line 1931
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmAreUiccApplicationsEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAreUiccApplicationsEnabled:I

    .line 1932
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsRcsUceEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRcsUceEnabled:I

    .line 1933
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsCrossSimCallingEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsCrossSimCallingEnabled:I

    .line 1934
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmRcsConfig(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mRcsConfig:[B

    .line 1935
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmAllowedNetworkTypesForReasons(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAllowedNetworkTypesForReasons:Ljava/lang/String;

    .line 1936
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmDeviceToDeviceStatusSharingPreference(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingPreference:I

    .line 1937
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsVoImsOptInEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVoImsOptInEnabled:I

    .line 1938
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmDeviceToDeviceStatusSharingContacts(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingContacts:Ljava/lang/String;

    .line 1939
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsNrAdvancedCallingEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsNrAdvancedCallingEnabled:I

    .line 1940
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmNumberFromCarrier(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromCarrier:Ljava/lang/String;

    .line 1941
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmNumberFromIms(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromIms:Ljava/lang/String;

    .line 1942
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmPortIndex(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mPortIndex:I

    .line 1943
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmUsageSetting(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUsageSetting:I

    .line 1944
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getLastUsedTPMessageReference()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mLastUsedTPMessageReference:I

    .line 1945
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmUserId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUserId:I

    .line 1946
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsSatelliteEnabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEnabled:I

    .line 1947
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsSatelliteAttachEnabledForCarrier(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteAttachEnabledForCarrier:I

    .line 1948
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsOnlyNonTerrestrialNetwork(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOnlyNonTerrestrialNetwork:I

    .line 1950
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmCardId(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardId:I

    .line 1951
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsGroupDisabled(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsGroupDisabled:Z

    .line 1952
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmServiceCapabilities(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mServiceCapabilities:I

    .line 1953
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmTransferStatus(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mTransferStatus:I

    .line 1954
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmIsSatelliteEntitlementStatus(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEntitlementStatus:I

    .line 1955
    invoke-static {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->-$$Nest$fgetmSatelliteEntitlementPlmns(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSatelliteEntitlementPlmns:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public blacklist build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .registers 2

    .line 2931
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)V

    return-object v0
.end method

.method public blacklist setAllowedNetworkTypesForReasons(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2681
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2682
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAllowedNetworkTypesForReasons:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setCardId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2858
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardId:I

    return-object p0
.end method

.method public blacklist setCardString(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2165
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2166
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCardString:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setCarrierConfigAccessRules([B)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2213
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2214
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierConfigAccessRules:[B

    return-object p0
.end method

.method public blacklist setCarrierId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2547
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierId:I

    return-object p0
.end method

.method public blacklist setCarrierName(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2024
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2025
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCarrierName:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setCellBroadcastAlertReminderInterval(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2

    .line 2329
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mReminderInterval:I

    return-object p0
.end method

.method public blacklist setCellBroadcastAlertSoundDuration(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2317
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAlertSoundDuration:I

    return-object p0
.end method

.method public blacklist setCellBroadcastAlertSpeechEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2357
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertSpeechEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastAlertVibrationEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2343
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAlertVibrationEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastAmberAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2290
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAmberAlertEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastAreaInfoMessageEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2385
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsAreaInfoMessageEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastEmergencyAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2304
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmergencyAlertEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastEtwsTestAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2371
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEtwsTestAlertEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastExtremeThreatAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2262
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsExtremeThreatAlertEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastOptOutDialogEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2413
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOptOutDialogEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastSevereThreatAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2276
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSevereThreatAlertEnabled:I

    return-object p0
.end method

.method public blacklist setCellBroadcastTestAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2399
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsTestAlertEnabled:I

    return-object p0
.end method

.method public blacklist setCountryIso(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2532
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2533
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mCountryIso:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setCrossSimCallingEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2651
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsCrossSimCallingEnabled:I

    return-object p0
.end method

.method public blacklist setDataRoaming(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2081
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDataRoaming:I

    return-object p0
.end method

.method public blacklist setDeviceToDeviceStatusSharingContacts(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2720
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2721
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingContacts:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setDeviceToDeviceStatusSharingPreference(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2

    .line 2694
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDeviceToDeviceStatusSharingPreference:I

    return-object p0
.end method

.method public blacklist setDisplayName(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2009
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2010
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayName:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setDisplayNameSource(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2039
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mDisplayNameSource:I

    return-object p0
.end method

.method public blacklist setEhplmns(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2122
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2123
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEhplmns:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setEmbedded(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2150
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEmbedded:I

    return-object p0
.end method

.method public blacklist setEnabledMobileDataPolicies(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2598
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2599
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mEnabledMobileDataPolicies:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setEnhanced4GModeEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2426
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsEnhanced4GModeEnabled:I

    return-object p0
.end method

.method public blacklist setGroupDisabled(Z)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2873
    iput-boolean p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsGroupDisabled:Z

    return-object p0
.end method

.method public blacklist setGroupOwner(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2585
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2586
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupOwner:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setGroupUuid(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2519
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2520
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mGroupUuid:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setHplmns(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2136
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2137
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mHplmns:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1980
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1981
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIccId:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setIconTint(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2052
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIconTint:I

    return-object p0
.end method

.method public blacklist setId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1967
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mId:I

    return-object p0
.end method

.method public blacklist setImsi(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2611
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2612
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mImsi:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setLastUsedTPMessageReference(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2796
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mLastUsedTPMessageReference:I

    return-object p0
.end method

.method public blacklist setMcc(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2094
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2095
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMcc:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setMnc(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2108
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2109
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mMnc:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setNativeAccessRules(Ljava/util/List;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;)",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;"
        }
    .end annotation

    .line 2195
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2196
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x0

    .line 2197
    new-array v0, v0, [Landroid/telephony/UiccAccessRule;

    .line 2198
    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/telephony/UiccAccessRule;

    .line 2197
    invoke-static {p1}, Landroid/telephony/UiccAccessRule;->encodeRules([Landroid/telephony/UiccAccessRule;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNativeAccessRules:[B

    :cond_18
    return-object p0
.end method

.method public blacklist setNativeAccessRules([B)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2180
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2181
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNativeAccessRules:[B

    return-object p0
.end method

.method public blacklist setNrAdvancedCallingEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2733
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsNrAdvancedCallingEnabled:I

    return-object p0
.end method

.method public blacklist setNumber(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2065
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2066
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumber:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setNumberFromCarrier(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2745
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2746
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromCarrier:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setNumberFromIms(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2758
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2759
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mNumberFromIms:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setOnlyNonTerrestrialNetwork(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2845
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOnlyNonTerrestrialNetwork:I

    return-object p0
.end method

.method public blacklist setOpportunistic(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2506
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsOpportunistic:I

    return-object p0
.end method

.method public blacklist setPortIndex(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2771
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mPortIndex:I

    return-object p0
.end method

.method public blacklist setProfileClass(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2561
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mProfileClass:I

    return-object p0
.end method

.method public blacklist setRcsConfig([B)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2663
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2664
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mRcsConfig:[B

    return-object p0
.end method

.method public blacklist setRcsUceEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2638
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRcsUceEnabled:I

    return-object p0
.end method

.method public blacklist setRemovableEmbedded(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2248
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRemovableEmbedded:I

    return-object p0
.end method

.method public blacklist setRemovableEmbedded(Z)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2231
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsRemovableEmbedded:I

    return-object p0
.end method

.method public blacklist setSatelliteAttachEnabledForCarrier(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2832
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteAttachEnabledForCarrier:I

    return-object p0
.end method

.method public blacklist setSatelliteEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2819
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEnabled:I

    return-object p0
.end method

.method public blacklist setSatelliteEntitlementPlmns(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2921
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSatelliteEntitlementPlmns:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setSatelliteEntitlementStatus(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2908
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsSatelliteEntitlementStatus:I

    return-object p0
.end method

.method public blacklist setServiceCapabilities(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2

    .line 2883
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mServiceCapabilities:I

    return-object p0
.end method

.method public blacklist setSimSlotIndex(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1995
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mSimSlotIndex:I

    return-object p0
.end method

.method public blacklist setTransferStatus(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2895
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mTransferStatus:I

    return-object p0
.end method

.method public blacklist setType(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2573
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mType:I

    return-object p0
.end method

.method public blacklist setUiccApplicationsEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2625
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mAreUiccApplicationsEnabled:I

    return-object p0
.end method

.method public blacklist setUsageSetting(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2783
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUsageSetting:I

    return-object p0
.end method

.method public blacklist setUserId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2808
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mUserId:I

    return-object p0
.end method

.method public blacklist setVideoTelephonyEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2439
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVideoTelephonyEnabled:I

    return-object p0
.end method

.method public blacklist setVoImsOptInEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2706
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsVoImsOptInEnabled:I

    return-object p0
.end method

.method public blacklist setWifiCallingEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2453
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabled:I

    return-object p0
.end method

.method public blacklist setWifiCallingEnabledForRoaming(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2494
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mIsWifiCallingEnabledForRoaming:I

    return-object p0
.end method

.method public blacklist setWifiCallingMode(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2466
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingMode:I

    return-object p0
.end method

.method public blacklist setWifiCallingModeForRoaming(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2480
    iput p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->mWifiCallingModeForRoaming:I

    return-object p0
.end method
