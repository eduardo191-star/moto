.class public Lcom/mediatek/internal/telephony/MtkNetworkResponse;
.super Lcom/android/internal/telephony/NetworkResponse;
.source "MtkNetworkResponse.java"


# instance fields
.field private blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 59
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/NetworkResponse;-><init>(Lcom/android/internal/telephony/RIL;)V

    .line 60
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 61
    return-void
.end method

.method private blacklist getSubId(I)I
    .registers 5
    .param p1, "phoneId"    # I

    .line 64
    const/4 v0, -0x1

    .line 65
    .local v0, "subId":I
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 66
    .local v1, "subIds":[I
    if-eqz v1, :cond_d

    array-length v2, v1

    if-lez v2, :cond_d

    .line 67
    const/4 v2, 0x0

    aget v0, v1, v2

    .line 69
    :cond_d
    return v0
.end method


# virtual methods
.method public blacklist getAvailableNetworksResponse(Landroid/hardware/radio/RadioResponseInfo;[Landroid/hardware/radio/network/OperatorInfo;)V
    .registers 13
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "networkInfos"    # [Landroid/hardware/radio/network/OperatorInfo;

    .line 75
    const/4 v0, -0x1

    .line 76
    .local v0, "mLac":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 77
    .local v1, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v1, :cond_1c

    .line 78
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v2

    .line 79
    .local v2, "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    iget-object v3, v2, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 80
    .local v3, "ss":Landroid/telephony/ServiceState;
    move-object v4, v2

    check-cast v4, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getLac()I

    move-result v0

    .line 82
    .end local v2    # "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    .end local v3    # "ss":Landroid/telephony/ServiceState;
    :cond_1c
    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_1f
    if-ge v4, v2, :cond_51

    aget-object v5, p2, v4

    .line 83
    .local v5, "info":Landroid/hardware/radio/network/OperatorInfo;
    iget-object v6, v5, Landroid/hardware/radio/network/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    .line 84
    .local v6, "mccmnc":Ljava/lang/String;
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v8, v8, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 85
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->getSubId(I)I

    move-result v8

    .line 84
    const/4 v9, 0x1

    invoke-virtual {v7, v8, v6, v9, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 87
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v8, v8, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 88
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/MtkNetworkResponse;->getSubId(I)I

    move-result v8

    .line 87
    invoke-virtual {v7, v8, v6, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 82
    .end local v5    # "info":Landroid/hardware/radio/network/OperatorInfo;
    .end local v6    # "mccmnc":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 91
    :cond_51
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/NetworkResponse;->getAvailableNetworksResponse(Landroid/hardware/radio/RadioResponseInfo;[Landroid/hardware/radio/network/OperatorInfo;)V

    .line 92
    return-void
.end method
