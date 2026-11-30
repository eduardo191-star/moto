.class public Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;
.super Lcom/android/internal/telephony/uicc/UiccProfile;
.source "MtkUiccProfile.java"


# static fields
.field protected static final blacklist EVENT_BASE_ID:I = 0x64

.field private static final blacklist EVENT_GET_ATR_DONE:I = 0x66

.field private static final blacklist EVENT_ICC_FDN_CHANGED:I = 0x68

.field private static final blacklist EVENT_OPEN_CHANNEL_WITH_SW_DONE:I = 0x67

.field private static final blacklist EVENT_SIM_IO_EX_DONE:I = 0x65

.field static final blacklist UICCCARD_PROPERTY_RIL_UICC_TYPE:[Ljava/lang/String;


# instance fields
.field private blacklist mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field public final blacklist mMtkHandler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmFdnChangedRegistrants(Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 84
    const-string v0, "vendor.gsm.ril.uicctype.3"

    const-string v1, "vendor.gsm.ril.uicctype.4"

    const-string v2, "vendor.gsm.ril.uicctype"

    const-string v3, "vendor.gsm.ril.uicctype.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->UICCCARD_PROPERTY_RIL_UICC_TYPE:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/IccCardStatus;ILcom/android/internal/telephony/uicc/UiccCard;Ljava/lang/Object;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 12
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "ics"    # Lcom/android/internal/telephony/uicc/IccCardStatus;
    .param p4, "phoneId"    # I
    .param p5, "uiccCard"    # Lcom/android/internal/telephony/uicc/UiccCard;
    .param p6, "lock"    # Ljava/lang/Object;
    .param p7, "flags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 93
    invoke-direct/range {p0 .. p7}, Lcom/android/internal/telephony/uicc/UiccProfile;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/IccCardStatus;ILcom/android/internal/telephony/uicc/UiccCard;Ljava/lang/Object;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 82
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 113
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile$1;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mMtkHandler:Landroid/os/Handler;

    .line 95
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    if-eqz v0, :cond_30

    .line 96
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mMtkHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->unregisterForFdnChanged(Landroid/os/Handler;)V

    .line 97
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x68

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->registerForFdnChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 100
    :cond_30
    const-string v0, "MtkUiccProfile Creating, registerForFdnChanged"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 102
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;)Z
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;

    .line 74
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mDisposed:Z

    return v0
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;)Ljava/lang/Object;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;

    .line 74
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mLock:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method protected blacklist covertException(Ljava/lang/String;)Ljava/lang/Exception;
    .registers 4
    .param p1, "operation"    # Ljava/lang/String;

    .line 429
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Fail to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasIccCard = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->hasIccCard()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 430
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getIccCardType()Ljava/lang/String;
    .registers 3

    .line 438
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->UICCCARD_PROPERTY_RIL_UICC_TYPE:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->getPhoneId()I

    move-result v1

    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getIccStateReason(Lcom/android/internal/telephony/IccCardConstants$State;)Ljava/lang/String;
    .registers 4
    .param p1, "state"    # Lcom/android/internal/telephony/IccCardConstants$State;

    .line 179
    const-string v0, "getIccStateReason E"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 181
    sget-object v0, Lcom/android/internal/telephony/IccCardConstants$State;->NETWORK_LOCKED:Lcom/android/internal/telephony/IccCardConstants$State;

    if-ne v0, p1, :cond_4a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v0, :cond_4a

    .line 182
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile$2;->$SwitchMap$com$android$internal$telephony$uicc$IccCardApplicationStatus$PersoSubState:[I

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPersoSubState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_50

    .line 212
    const/4 v0, 0x0

    return-object v0

    .line 210
    :pswitch_20
    const-string v0, "SIM_C_PUK"

    return-object v0

    .line 208
    :pswitch_23
    const-string v0, "SIM_C"

    return-object v0

    .line 206
    :pswitch_26
    const-string v0, "NS_SP_PUK"

    return-object v0

    .line 204
    :pswitch_29
    const-string v0, "NS_SP"

    return-object v0

    .line 202
    :pswitch_2c
    const-string v0, "SIM_PUK"

    return-object v0

    .line 200
    :pswitch_2f
    const-string v0, "SERVICE_PROVIDER_PUK"

    return-object v0

    .line 198
    :pswitch_32
    const-string v0, "CORPORATE_PUK"

    return-object v0

    .line 196
    :pswitch_35
    const-string v0, "NETWORK_SUBSET_PUK"

    return-object v0

    .line 194
    :pswitch_38
    const-string v0, "NETWORK_PUK"

    return-object v0

    .line 192
    :pswitch_3b
    const-string v0, "SIM"

    return-object v0

    .line 190
    :pswitch_3e
    const-string v0, "SERVICE_PROVIDER"

    return-object v0

    .line 188
    :pswitch_41
    const-string v0, "CORPORATE"

    return-object v0

    .line 186
    :pswitch_44
    const-string v0, "NETWORK_SUBSET"

    return-object v0

    .line 184
    :pswitch_47
    const-string v0, "NETWORK"

    return-object v0

    .line 216
    :cond_4a
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->getIccStateReason(Lcom/android/internal/telephony/IccCardConstants$State;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
    .end packed-switch
.end method

.method protected blacklist getSubscriptionDisplayName(ILandroid/content/Context;)Ljava/lang/String;
    .registers 9
    .param p1, "subId"    # I
    .param p2, "context"    # Landroid/content/Context;

    .line 224
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->getSimOperatorNumeric(I)Ljava/lang/String;

    move-result-object v0

    .line 225
    .local v0, "simNumeric":Ljava/lang/String;
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v1

    .line 226
    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2, p2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorNameForDisplayName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 227
    .local v1, "simMvnoName":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, p1}, Landroid/telephony/TelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object v2

    .line 230
    .local v2, "simCarrierName":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getSubscriptionDisplayName- simNumeric: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", simMvnoName: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", simCarrierName: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 234
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->getState()Lcom/android/internal/telephony/IccCardConstants$State;

    move-result-object v3

    sget-object v4, Lcom/android/internal/telephony/IccCardConstants$State;->LOADED:Lcom/android/internal/telephony/IccCardConstants$State;

    if-ne v3, v4, :cond_247

    .line 235
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_57

    const-string v3, "carrier_a"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_57

    .line 236
    move-object v3, v1

    .local v3, "nameToSet":Ljava/lang/String;
    goto :goto_58

    .line 238
    .end local v3    # "nameToSet":Ljava/lang/String;
    :cond_57
    move-object v3, v2

    .line 242
    .restart local v3    # "nameToSet":Ljava/lang/String;
    :goto_58
    invoke-static {}, Lcom/moto/feature/Carrier;->isLATAM()Z

    move-result v4

    if-eqz v4, :cond_74

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_74

    .line 243
    move-object v3, v2

    .line 245
    const-string v4, "732101"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_74

    .line 246
    const-string v3, "Claro"

    .line 247
    const-string v4, "732101 EF_SPN fail,simCarrierName need to show - Claro"

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 254
    :cond_74
    const-string v4, "40107"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_84

    const-string v4, "40177"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8b

    .line 255
    :cond_84
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8b

    .line 256
    move-object v3, v2

    .line 258
    :cond_8b
    const-string v4, "21404"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b8

    const-string v4, "YOIGO"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b8

    .line 259
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_a2

    .line 260
    move-object v3, v2

    .line 262
    :cond_a2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "21404 nameToSet:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 267
    :cond_b8
    const-string v4, "44010"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_dd

    .line 268
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_c7

    .line 269
    move-object v3, v2

    .line 271
    :cond_c7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "44010 nameToSet:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 274
    :cond_dd
    const-string v4, "44051"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_102

    .line 275
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_ec

    .line 276
    move-object v3, v2

    .line 278
    :cond_ec
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "44051 nameToSet:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 283
    :cond_102
    const-string v4, "50501"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12c

    const-string v4, "BOOST"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12c

    .line 284
    const-string v3, "Boost"

    .line 285
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For MVNO Boost,  the nameToSet is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    goto/16 :goto_1a6

    .line 286
    :cond_12c
    const-string v4, "50503"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_155

    const-string v4, "Lebara"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_155

    .line 287
    const-string v3, "Lebara"

    .line 288
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For MVNO Lebara,  the nameToSet is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    goto :goto_1a6

    .line 289
    :cond_155
    const-string v4, "50519"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17e

    const-string v4, "Lycamobile"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17e

    .line 290
    const-string v3, "Lycamobile"

    .line 291
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For MVNO Lycamobile,  the nameToSet is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    goto :goto_1a6

    .line 292
    :cond_17e
    const-string v4, "50502"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a6

    const-string v4, "Amaysim"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1a6

    .line 293
    const-string v3, "Amaysim"

    .line 294
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For MVNO Amaysim,  the nameToSet is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 298
    :cond_1a6
    :goto_1a6
    const-string v4, "20416"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ce

    const-string v4, "Simpel"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ce

    .line 299
    const-string v3, "Simpel"

    .line 300
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For 20416  MVNO Simpel,  the nameToSet is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 304
    :cond_1ce
    const-string v4, "26207"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1f3

    .line 305
    move-object v3, v2

    .line 306
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For 26207, the nameToSet is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 310
    :cond_1f3
    const-string v4, "53005"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_221

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_221

    const-string v4, "Skinny"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_221

    .line 311
    const-string v3, "Skinny NZ"

    .line 312
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For 53005, the nameToSet for Skinny is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 316
    :cond_221
    const-string v4, "20810"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_249

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_249

    .line 317
    move-object v3, v2

    .line 318
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For 20810, the nameToSet is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    goto :goto_249

    .line 322
    .end local v3    # "nameToSet":Ljava/lang/String;
    :cond_247
    const-string v3, ""

    .line 324
    .restart local v3    # "nameToSet":Ljava/lang/String;
    :cond_249
    :goto_249
    return-object v3
.end method

.method public blacklist iccGetAtr(Landroid/os/Message;)V
    .registers 5
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 434
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x66

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getATR(Landroid/os/Message;)V

    .line 435
    return-void
.end method

.method protected blacklist isUdpateCarrierName(Ljava/lang/String;)Z
    .registers 4
    .param p1, "newCarrierName"    # Ljava/lang/String;

    .line 333
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 334
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->getState()Lcom/android/internal/telephony/IccCardConstants$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/IccCardConstants$State;->LOADED:Lcom/android/internal/telephony/IccCardConstants$State;

    if-ne v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 333
    :goto_11
    return v0
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UiccProfile"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UiccProfile"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    return-void
.end method

.method protected blacklist makeUiccApplication(Lcom/android/internal/telephony/uicc/UiccProfile;Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .registers 6
    .param p1, "uiccProfile"    # Lcom/android/internal/telephony/uicc/UiccProfile;
    .param p2, "as"    # Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;
    .param p3, "c"    # Landroid/content/Context;
    .param p4, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 109
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;-><init>(Lcom/android/internal/telephony/uicc/UiccProfile;Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method public blacklist queryIccNetworkLock(ILandroid/os/Message;)V
    .registers 8
    .param p1, "category"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryIccNetworkLock(): category =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 346
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->hasIccCard()Z

    move-result v0

    .line 347
    .local v0, "hasIccCard":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 348
    :try_start_1d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v2, :cond_29

    .line 349
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    invoke-virtual {v2, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->queryIccNetworkLock(ILandroid/os/Message;)V

    goto :goto_51

    .line 351
    :cond_29
    if-eqz p2, :cond_51

    .line 352
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v2

    .line 353
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Fail to queryIccNetworkLock, hasIccCard = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 354
    invoke-static {p2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v3

    iput-object v2, v3, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 355
    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    .line 356
    monitor-exit v1

    return-void

    .line 358
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_51
    :goto_51
    monitor-exit v1

    .line 359
    return-void

    .line 358
    :catchall_53
    move-exception v2

    monitor-exit v1
    :try_end_55
    .catchall {:try_start_1d .. :try_end_55} :catchall_53

    throw v2
.end method

.method protected blacklist registerCurrAppEvents()V
    .registers 5

    .line 151
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->registerCurrAppEvents()V

    .line 154
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    if-eqz v0, :cond_23

    .line 155
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mMtkHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1e

    .line 156
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x68

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->registerForFdnChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    goto :goto_23

    .line 159
    :cond_1e
    const-string v0, "registerCurrAppEvents, mMtkHandler is null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 163
    :cond_23
    :goto_23
    return-void
.end method

.method public blacklist registerForFdnChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 391
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 392
    :try_start_3
    new-instance v1, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 394
    .local v1, "r":Lcom/android/internal/telephony/Registrant;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    .line 396
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->getIccFdnEnabled()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 397
    invoke-virtual {v1}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant()V

    .line 399
    .end local v1    # "r":Lcom/android/internal/telephony/Registrant;
    :cond_16
    monitor-exit v0

    .line 400
    return-void

    .line 399
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method public blacklist repollIccStateForModemSmlChangeFeatrue(Z)V
    .registers 4
    .param p1, "needIntent"    # Z

    .line 416
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "repollIccStateForModemSmlChangeFeatrue, needIntent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 417
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 418
    .local v0, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    if-eqz v0, :cond_25

    .line 419
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->repollIccStateForModemSmlChangeFeatrue(IZ)V

    .line 421
    :cond_25
    return-void
.end method

.method public blacklist setIccNetworkLockEnabled(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .registers 22
    .param p1, "category"    # I
    .param p2, "lockop"    # I
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "data_imsi"    # Ljava/lang/String;
    .param p5, "gid1"    # Ljava/lang/String;
    .param p6, "gid2"    # Ljava/lang/String;
    .param p7, "onComplete"    # Landroid/os/Message;

    .line 367
    move-object v1, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SetIccNetworkEnabled(): category = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v10, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " lockop = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v11, p2

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 371
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->hasIccCard()Z

    move-result v12

    .line 372
    .local v12, "hasIccCard":Z
    iget-object v13, v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mLock:Ljava/lang/Object;

    monitor-enter v13

    .line 373
    :try_start_2b
    iget-object v0, v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v0, :cond_45

    .line 374
    iget-object v0, v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-object v2, v0

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    move v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-virtual/range {v2 .. v9}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->setIccNetworkLockEnabled(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_6d

    .line 376
    :cond_45
    if-eqz p7, :cond_6d

    .line 377
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v0

    .line 378
    .local v0, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fail to setIccNetworkLockEnabled, hasIccCard = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->log(Ljava/lang/String;)V

    .line 379
    invoke-static/range {p7 .. p7}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v2

    iput-object v0, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 380
    invoke-virtual/range {p7 .. p7}, Landroid/os/Message;->sendToTarget()V

    .line 381
    monitor-exit v13

    return-void

    .line 383
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_6d
    :goto_6d
    monitor-exit v13

    .line 384
    return-void

    .line 383
    :catchall_6f
    move-exception v0

    monitor-exit v13
    :try_end_71
    .catchall {:try_start_2b .. :try_end_71} :catchall_6f

    throw v0
.end method

.method protected blacklist unregisterCurrAppEvents()V
    .registers 3

    .line 167
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->unregisterCurrAppEvents()V

    .line 170
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    if-eqz v0, :cond_16

    .line 171
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mMtkHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->unregisterForFdnChanged(Landroid/os/Handler;)V

    .line 174
    :cond_16
    return-void
.end method

.method public blacklist unregisterForFdnChanged(Landroid/os/Handler;)V
    .registers 4
    .param p1, "h"    # Landroid/os/Handler;

    .line 404
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 405
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 406
    monitor-exit v0

    .line 407
    return-void

    .line 406
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method
