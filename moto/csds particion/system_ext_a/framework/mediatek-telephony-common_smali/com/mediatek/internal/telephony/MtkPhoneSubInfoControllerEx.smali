.class public Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;
.super Lcom/mediatek/internal/telephony/IMtkPhoneSubInfoEx$Stub;
.source "MtkPhoneSubInfoControllerEx.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "MtkPhoneSubInfoCtlEx"

.field private static final blacklist VDBG:Z = false


# instance fields
.field private final blacklist mAppOps:Landroid/app/AppOpsManager;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mPhone:[Lcom/android/internal/telephony/Phone;


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phone"    # [Lcom/android/internal/telephony/Phone;

    .line 74
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/IMtkPhoneSubInfoEx$Stub;-><init>()V

    .line 75
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mPhone:[Lcom/android/internal/telephony/Phone;

    .line 76
    const-string v0, "iphonesubinfoEx"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_10

    .line 77
    invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 79
    :cond_10
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v1, "appops"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mAppOps:Landroid/app/AppOpsManager;

    .line 81
    return-void
.end method

.method private blacklist checkReadPhoneState(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;

    .line 94
    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v2, p2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_8} :catch_9

    .line 97
    return v0

    .line 98
    :catch_9
    move-exception v1

    .line 99
    .local v1, "e":Ljava/lang/SecurityException;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v2, v3, p2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    .end local v1    # "e":Ljava/lang/SecurityException;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v2, 0x33

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v1, v2, v3, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    return v0
.end method

.method private blacklist getDefaultSubscription()I
    .registers 2

    .line 107
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultSubscription()I

    move-result v0

    return v0
.end method

.method private blacklist getIccRecords(I)Lcom/android/internal/telephony/uicc/IccRecords;
    .registers 7
    .param p1, "subId"    # I

    .line 122
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 123
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    const/4 v1, 0x0

    if-eqz v0, :cond_27

    .line 124
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getUiccCard()Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v2

    .line 126
    .local v2, "uiccCard":Lcom/android/internal/telephony/uicc/UiccCard;
    if-eqz v2, :cond_16

    .line 127
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/uicc/UiccCard;->getUiccPortForPhone(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v3

    goto :goto_17

    :cond_16
    move-object v3, v1

    .line 128
    .local v3, "uiccPort":Lcom/android/internal/telephony/uicc/UiccPort;
    :goto_17
    if-eqz v3, :cond_1f

    .line 129
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/uicc/UiccPort;->getApplication(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v4

    goto :goto_20

    :cond_1f
    move-object v4, v1

    .line 130
    .local v4, "uiccApp":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    :goto_20
    if-eqz v4, :cond_26

    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v1

    .line 131
    .local v1, "iccRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    :cond_26
    return-object v1

    .line 133
    .end local v1    # "iccRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    .end local v2    # "uiccCard":Lcom/android/internal/telephony/uicc/UiccCard;
    .end local v3    # "uiccPort":Lcom/android/internal/telephony/uicc/UiccPort;
    .end local v4    # "uiccApp":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    :cond_27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIccRecords phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 134
    return-object v1
.end method

.method private blacklist getPhone(I)Lcom/android/internal/telephony/Phone;
    .registers 4
    .param p1, "subId"    # I

    .line 114
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    .line 115
    .local v0, "phoneId":I
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v1

    if-nez v1, :cond_b

    .line 116
    const/4 v0, 0x0

    .line 118
    :cond_b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mPhone:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    return-object v1
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 84
    const-string v0, "MtkPhoneSubInfoCtlEx"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 88
    const-string v0, "MtkPhoneSubInfoCtlEx"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    return-void
.end method


# virtual methods
.method public blacklist getIsimDomainForSubscriber(I)Ljava/lang/String;
    .registers 6
    .param p1, "subId"    # I

    .line 200
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 201
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v3, "Requires READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 204
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object v2

    .line 205
    .local v2, "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    if-eqz v2, :cond_1b

    .line 206
    invoke-interface {v2}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimDomain()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 208
    :cond_1b
    return-object v1

    .line 211
    .end local v2    # "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    :cond_1c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIsimDomain phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 212
    return-object v1
.end method

.method public blacklist getIsimImpiForSubscriber(I)Ljava/lang/String;
    .registers 6
    .param p1, "subId"    # I

    .line 183
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 184
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v3, "Requires READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 187
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object v2

    .line 188
    .local v2, "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    if-eqz v2, :cond_1b

    .line 189
    invoke-interface {v2}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimImpi()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 191
    :cond_1b
    return-object v1

    .line 194
    .end local v2    # "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    :cond_1c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIsimImpi phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 195
    return-object v1
.end method

.method public blacklist getIsimImpuForSubscriber(I)[Ljava/lang/String;
    .registers 6
    .param p1, "subId"    # I

    .line 217
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 218
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v3, "Requires READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 221
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object v2

    .line 222
    .local v2, "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    if-eqz v2, :cond_1b

    .line 223
    invoke-interface {v2}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimImpu()[Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 225
    :cond_1b
    return-object v1

    .line 228
    .end local v2    # "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    :cond_1c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIsimImpu phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 229
    return-object v1
.end method

.method public blacklist getIsimIstForSubscriber(I)Ljava/lang/String;
    .registers 6
    .param p1, "subId"    # I

    .line 234
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 235
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v3, "Requires READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 238
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object v2

    .line 239
    .local v2, "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    if-eqz v2, :cond_1b

    .line 240
    invoke-interface {v2}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimIst()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 242
    :cond_1b
    return-object v1

    .line 245
    .end local v2    # "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    :cond_1c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIsimIst phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 246
    return-object v1
.end method

.method public blacklist getIsimPcscfForSubscriber(I)[Ljava/lang/String;
    .registers 6
    .param p1, "subId"    # I

    .line 251
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 252
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v3, "Requires READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 255
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object v2

    .line 256
    .local v2, "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    if-eqz v2, :cond_1b

    .line 257
    invoke-interface {v2}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimPcscf()[Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 259
    :cond_1b
    return-object v1

    .line 262
    .end local v2    # "isim":Lcom/android/internal/telephony/uicc/IsimRecords;
    :cond_1c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIsimPcscf phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 263
    return-object v1
.end method

.method public blacklist getLine1PhoneNumberForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "callingFeatureId"    # Ljava/lang/String;

    .line 276
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 277
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    const/4 v1, 0x0

    if-eqz v0, :cond_30

    .line 279
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v3, "getLine1PhoneNumber"

    invoke-static {v2, p1, p2, p3, v3}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneNumber(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 281
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getLine1PhoneNumber permission check fail:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 282
    return-object v1

    .line 284
    :cond_28
    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getLine1PhoneNumber()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 286
    :cond_30
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getLine1PhoneNumber phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 287
    return-object v1
.end method

.method public blacklist getMncLength()I
    .registers 2

    .line 164
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getMncLengthForSubscriber(I)I

    move-result v0

    return v0
.end method

.method public blacklist getMncLengthForSubscriber(I)I
    .registers 5
    .param p1, "subId"    # I

    .line 168
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v2, "Requires READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getIccRecords(I)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    .line 172
    .local v0, "iccRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eqz v0, :cond_14

    .line 173
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/IccRecords;->getMncLength()I

    move-result v1

    return v1

    .line 175
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMncLength iccRecords is null for Subscription:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 176
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist getUsimService(ILjava/lang/String;)Z
    .registers 4
    .param p1, "service"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;

    .line 139
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getUsimServiceForSubscriber(IILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist getUsimServiceForSubscriber(IILjava/lang/String;)Z
    .registers 8
    .param p1, "subId"    # I
    .param p2, "service"    # I
    .param p3, "callingPackage"    # Ljava/lang/String;

    .line 143
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 144
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 146
    const-string v2, "getUsimService"

    invoke-direct {p0, p3, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->checkReadPhoneState(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 147
    return v1

    .line 149
    :cond_10
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getUsimServiceTable()Lcom/android/internal/telephony/uicc/UsimServiceTable;

    move-result-object v2

    .line 151
    .local v2, "ust":Lcom/android/internal/telephony/uicc/UsimServiceTable;
    if-eqz v2, :cond_1b

    .line 152
    invoke-virtual {v2, p2}, Lcom/android/internal/telephony/uicc/UsimServiceTable;->isAvailable(I)Z

    move-result v1

    return v1

    .line 154
    :cond_1b
    const-string v3, "getUsimService fail due to UST is null."

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->log(Ljava/lang/String;)V

    .line 155
    return v1

    .line 158
    .end local v2    # "ust":Lcom/android/internal/telephony/uicc/UsimServiceTable;
    :cond_21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUsimService phone is null for Subscription:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkPhoneSubInfoControllerEx;->loge(Ljava/lang/String;)V

    .line 159
    return v1
.end method
