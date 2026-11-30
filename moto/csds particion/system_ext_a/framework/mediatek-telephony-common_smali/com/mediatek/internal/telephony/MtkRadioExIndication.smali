.class public Lcom/mediatek/internal/telephony/MtkRadioExIndication;
.super Lcom/mediatek/internal/telephony/MtkRadioExIndicationBase;
.source "MtkRadioExIndication.java"


# static fields
.field private static final blacklist ENG:Z

.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioInd"


# instance fields
.field private blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 122
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    return-void
.end method

.method constructor blacklist <init>(Lcom/android/internal/telephony/RIL;)V
    .registers 3
    .param p1, "ril"    # Lcom/android/internal/telephony/RIL;

    .line 129
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkRadioExIndicationBase;-><init>(Lcom/android/internal/telephony/RIL;)V

    .line 130
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 131
    return-void
.end method

.method private blacklist getSubId(I)I
    .registers 5
    .param p1, "phoneId"    # I

    .line 260
    const/4 v0, -0x1

    .line 261
    .local v0, "subId":I
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 262
    .local v1, "subIds":[I
    if-eqz v1, :cond_d

    array-length v2, v1

    if-lez v2, :cond_d

    .line 263
    const/4 v2, 0x0

    aget v0, v1, v2

    .line 265
    :cond_d
    return v0
.end method


# virtual methods
.method public blacklist bipProactiveCommand(ILjava/lang/String;)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "cmd"    # Ljava/lang/String;

    .line 842
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 844
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 845
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbf1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 848
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mBipProCmdRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_24

    .line 849
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mBipProCmdRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 851
    :cond_24
    return-void
.end method

.method public blacklist callAdditionalInfoInd(IILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .param p2, "ciType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 181
    .local p3, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 183
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 184
    .local v0, "notification":[Ljava/lang/String;
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 185
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_15
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 186
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 185
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 190
    .end local v1    # "i":I
    :cond_28
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc36

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 194
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallAdditionalInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_42

    .line 195
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallAdditionalInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 196
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 198
    :cond_42
    return-void
.end method

.method public blacklist cfuStatusNotify(ILvendor/mediatek/hardware/mtkradioex/V3_0/CfuStatusNotification;)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "cfuStatus"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/CfuStatusNotification;

    .line 135
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 137
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 138
    .local v0, "notification":[I
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CfuStatusNotification;->status:I

    aput v2, v0, v1

    .line 139
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CfuStatusNotification;->lineId:I

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 141
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbfe

    invoke-virtual {v1, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 143
    aget v1, v0, v2

    if-ne v1, v2, :cond_21

    .line 144
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCfuReturnValue:Ljava/lang/Object;

    .line 148
    :cond_21
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallForwardingInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_3c

    aget v1, v0, v2

    if-ne v1, v2, :cond_3c

    .line 150
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallForwardingInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 151
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 153
    :cond_3c
    return-void
.end method

.method public blacklist cipherIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "cipherNotify"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;

    .line 202
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 204
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    .line 205
    .local v0, "notification":[Ljava/lang/String;
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;->simCipherStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 206
    const/4 v1, 0x1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;->sessionStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 207
    const/4 v1, 0x2

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;->csStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 208
    const/4 v1, 0x3

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;->psStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 210
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbd0

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 212
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_36

    .line 213
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 214
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 217
    :cond_36
    return-void
.end method

.method public blacklist confSRVCC(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 925
    .local p2, "callIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 927
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc00

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 929
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 930
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 931
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 930
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 933
    .end local v1    # "i":I
    :cond_29
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mEconfSrvccRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 934
    return-void
.end method

.method public blacklist crssIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "crssNotification"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;

    .line 239
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 241
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;-><init>()V

    .line 242
    .local v0, "notification":Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;->code:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->code:I

    .line 243
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;->type:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->type:I

    .line 244
    iget-object v1, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;->alphaid:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->alphaid:Ljava/lang/String;

    .line 245
    iget-object v1, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;->number:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->number:Ljava/lang/String;

    .line 246
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;->cli_validity:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->cli_validity:I

    .line 248
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbd1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 250
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallRelatedSuppSvcRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v1, :cond_39

    .line 251
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallRelatedSuppSvcRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 252
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 254
    :cond_39
    return-void
.end method

.method public blacklist currentSignalStrengthWithWcdmaEcioInd(ILvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;

    .line 394
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 396
    new-instance v0, Landroid/telephony/SignalStrength;

    invoke-direct {v0}, Landroid/telephony/SignalStrength;-><init>()V

    .line 398
    .local v0, "ss":Landroid/telephony/SignalStrength;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc19

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 399
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "currentSignalStrengthWithWcdmaEcioInd SignalStrength="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 401
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSignalStrengthWithWcdmaEcioRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_41

    .line 402
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSignalStrengthWithWcdmaEcioRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 403
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 405
    :cond_41
    return-void
.end method

.method public blacklist dsbpStateChanged(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "dsbpState"    # I

    .line 1027
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1029
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc2a

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 1031
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dsbpStateChanged state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1032
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsbpStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_40

    .line 1033
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsbpStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    .line 1034
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 1033
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1036
    :cond_40
    return-void
.end method

.method public blacklist eccNumIndication(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "indicationType"    # I
    .param p2, "eccListWithCard"    # Ljava/lang/String;
    .param p3, "eccListNoCard"    # Ljava/lang/String;

    .line 257
    return-void
.end method

.method public blacklist esnMeidChangeInd(ILjava/lang/String;)V
    .registers 5
    .param p1, "indicationType"    # I
    .param p2, "esnMeid"    # Ljava/lang/String;

    .line 815
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 817
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 818
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbcf

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 821
    :cond_11
    return-void
.end method

.method public blacklist gmssRatChangedIndication(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 762
    .local p2, "gmsss":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 763
    const/4 v0, 0x0

    .line 764
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 765
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_23

    .line 766
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 765
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 768
    .end local v2    # "i":I
    :cond_23
    move-object v0, v1

    .line 770
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbbb

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 772
    return-void
.end method

.method public blacklist iccidChanged(ILjava/lang/String;)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "iccid"    # Ljava/lang/String;

    .line 1161
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1164
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1165
    invoke-static {p2}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1164
    const/16 v2, 0xc3f

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1168
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->cacheIccid(Ljava/lang/String;)V

    .line 1169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIccidRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_2d

    .line 1170
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIccidRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1172
    :cond_2d
    return-void
.end method

.method public blacklist incomingCallIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "inCallNotify"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;

    .line 158
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 160
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    .line 161
    .local v0, "notification":[Ljava/lang/String;
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;->callId:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 162
    const/4 v1, 0x1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;->number:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 163
    const/4 v1, 0x2

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;->type:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 164
    const/4 v1, 0x3

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;->callMode:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 165
    const/4 v1, 0x4

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;->seqNo:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 166
    const/4 v1, 0x5

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;->redirectNumber:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 169
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbc7

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 171
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mIncomingCallIndicationRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v1, :cond_40

    .line 172
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mIncomingCallIndicationRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 173
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 176
    :cond_40
    return-void
.end method

.method public blacklist iwlanRegistrationStateInd(II)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "state"    # I

    .line 1222
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1224
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc45

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1227
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 1228
    .local v0, "response":[I
    aput p2, v0, v1

    .line 1229
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mIWlanStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1230
    return-void
.end method

.method public blacklist mdChangedApnInd(II)V
    .registers 5
    .param p1, "indicationType"    # I
    .param p2, "apnClassType"    # I

    .line 809
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 810
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbcd

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 811
    :cond_11
    return-void
.end method

.method public blacklist meSmsStorageFullInd(I)V
    .registers 4
    .param p1, "indicationType"    # I

    .line 510
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 512
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbc3

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 514
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMeSmsFullRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v0, :cond_1e

    .line 515
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMeSmsFullRegistrant:Lcom/android/internal/telephony/Registrant;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant()V

    .line 517
    :cond_1e
    return-void
.end method

.method public blacklist mobileDataUsageInd(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1128
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1130
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1131
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 1132
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 1131
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1135
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc3d

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1137
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mMobileDataUsageRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_3c

    .line 1138
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mMobileDataUsageRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1141
    :cond_3c
    return-void
.end method

.method public blacklist networkInfoInd(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 886
    .local p2, "networkinfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 889
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "networkInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbd6

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogMore(ILjava/lang/String;)V

    .line 893
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 895
    .local v0, "ret":[Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkInfoRegistrant:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_43

    .line 896
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkInfoRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 898
    :cond_43
    return-void
.end method

.method public blacklist networkRejectCauseInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 320
    .local p2, "event":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 322
    const/4 v0, 0x0

    .line 323
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 325
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_23

    .line 326
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 325
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 328
    .end local v2    # "i":I
    :cond_23
    move-object v0, v1

    .line 330
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xc25

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 332
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkRejectRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-eqz v2, :cond_42

    .line 333
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkRejectRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 336
    :cond_42
    return-void
.end method

.method public blacklist nrCaBandChangeInd(ILjava/util/ArrayList;)V
    .registers 5
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1234
    .local p2, "bands":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc46

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1236
    return-void
.end method

.method public blacklist nrSysInfoInd(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1257
    .local p2, "nrSysInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1259
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1260
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 1261
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 1260
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1265
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc48

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1268
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mNrSysInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_40

    .line 1269
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mNrSysInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1271
    :cond_40
    return-void
.end method

.method public blacklist oemHookRaw(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)V"
        }
    .end annotation

    .line 971
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 973
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->arrayListToPrimitiveArray(Ljava/util/ArrayList;)[B

    move-result-object v0

    .line 975
    .local v0, "response":[B
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 976
    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    .line 975
    const/16 v3, 0x404

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogvRet(ILjava/lang/Object;)V

    .line 979
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mUnsolOemHookRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v1, :cond_28

    .line 980
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mUnsolOemHookRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 983
    :cond_28
    return-void
.end method

.method public blacklist on5GUWInfoInd(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1239
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1240
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1241
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 1242
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 1241
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1244
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc47

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1246
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->m5gUWInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_40

    .line 1247
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->m5gUWInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1249
    :cond_40
    return-void
.end method

.method public blacklist onCardDetectedInd(I)V
    .registers 5
    .param p1, "indicationType"    # I

    .line 489
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 491
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 492
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc35

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 495
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCardDetectedIndRegistrant:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_29

    .line 496
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCardDetectedIndRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_39

    .line 500
    :cond_29
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_34

    .line 501
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "Cache card detected event"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 503
    :cond_34
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIsCardDetected:Z

    .line 505
    :goto_39
    return-void
.end method

.method public blacklist onCellularQualityChangedInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1091
    .local p2, "indStgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1093
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc3c

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 1096
    :cond_11
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1097
    .local v0, "data":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_18
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2d

    .line 1098
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v0, v2

    .line 1097
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 1102
    .end local v2    # "i":I
    :cond_2d
    aget v1, v0, v1

    packed-switch v1, :pswitch_data_64

    .line 1119
    const/4 v1, 0x0

    .local v1, "CellularQualityType":I
    goto :goto_3e

    .line 1116
    .end local v1    # "CellularQualityType":I
    :pswitch_34
    const/4 v1, 0x7

    .line 1117
    .restart local v1    # "CellularQualityType":I
    goto :goto_3e

    .line 1113
    .end local v1    # "CellularQualityType":I
    :pswitch_36
    const/4 v1, 0x6

    .line 1114
    .restart local v1    # "CellularQualityType":I
    goto :goto_3e

    .line 1110
    .end local v1    # "CellularQualityType":I
    :pswitch_38
    const/4 v1, 0x2

    .line 1111
    .restart local v1    # "CellularQualityType":I
    goto :goto_3e

    .line 1107
    .end local v1    # "CellularQualityType":I
    :pswitch_3a
    const/4 v1, 0x5

    .line 1108
    .restart local v1    # "CellularQualityType":I
    goto :goto_3e

    .line 1104
    .end local v1    # "CellularQualityType":I
    :pswitch_3c
    const/4 v1, 0x0

    .line 1105
    .restart local v1    # "CellularQualityType":I
    nop

    .line 1123
    :goto_3e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RIL_UNSOL_IWLAN_CELLULAR_QUALITY_CHANGED_IND type:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " , value = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget v4, v0, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1125
    return-void

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_3a
        :pswitch_38
        :pswitch_36
        :pswitch_34
    .end packed-switch
.end method

.method public blacklist onDsdaChangedInd(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "mode"    # I

    .line 1039
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1041
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc3b

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 1043
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDsdaChangedInd: mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1044
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "vendor.radio.dsda.state"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1046
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsdaStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_58

    .line 1047
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsdaStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1049
    :cond_58
    return-void
.end method

.method public blacklist onImeiLock(I)V
    .registers 5
    .param p1, "indicationType"    # I

    .line 467
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 469
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbbf

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 471
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImeiLockRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_24

    .line 472
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImeiLockRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 475
    :cond_24
    return-void
.end method

.method public blacklist onImsiRefreshDone(I)V
    .registers 5
    .param p1, "indicationType"    # I

    .line 478
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 480
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbc0

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 482
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImsiRefreshDoneRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_24

    .line 483
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImsiRefreshDoneRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 486
    :cond_24
    return-void
.end method

.method public blacklist onMccMncChanged(ILjava/lang/String;)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "mccmnc"    # Ljava/lang/String;

    .line 417
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 420
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc18

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 423
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMccMncRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 424
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMccMncRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 426
    :cond_24
    return-void
.end method

.method public blacklist onMdDataRetryCountReset(I)V
    .registers 5
    .param p1, "indicationType"    # I

    .line 902
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 904
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 905
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbf3

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 908
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMdDataRetryCountResetRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_24

    .line 909
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMdDataRetryCountResetRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 912
    :cond_24
    return-void
.end method

.method public blacklist onNwLimitInd(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1144
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1146
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1147
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 1148
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 1147
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1151
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc3e

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1153
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mNwLimitRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_3c

    .line 1154
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mNwLimitRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1157
    :cond_3c
    return-void
.end method

.method public blacklist onPlmnDataInd(ILvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;)V
    .registers 15
    .param p1, "indicationType"    # I
    .param p2, "plmnMvnoInfo"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;

    .line 1176
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1178
    new-instance v0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    iget-object v3, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->gsmPlmn:Ljava/lang/String;

    iget-object v4, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->cdmaPlmn:Ljava/lang/String;

    iget-object v5, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->gsmSpn:Ljava/lang/String;

    iget-object v6, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->cdmaSpn:Ljava/lang/String;

    iget-object v7, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->gsmImsi:Ljava/lang/String;

    iget-object v8, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->cdmaImsi:Ljava/lang/String;

    iget-object v9, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->gid1:Ljava/lang/String;

    iget-object v10, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->pnn:Ljava/lang/String;

    iget-object v11, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;->impi:Ljava/lang/String;

    move-object v2, v0

    invoke-direct/range {v2 .. v11}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1183
    .local v0, "response":Lcom/mediatek/internal/telephony/data/PlmnMvnoData;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc40

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1186
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->notifyPlmnMvnoData(Lcom/mediatek/internal/telephony/data/PlmnMvnoData;)V

    .line 1187
    return-void
.end method

.method public blacklist onPseudoCellInfoInd(ILjava/util/ArrayList;)V
    .registers 14
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 548
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 550
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbc9

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 552
    :cond_11
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 553
    .local v0, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_18
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2d

    .line 554
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v0, v2

    .line 553
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 558
    .end local v2    # "i":I
    :cond_2d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "persist.vendor.radio.apc.mode%d"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 559
    .local v2, "property":Ljava/lang/String;
    const-string v3, "0"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 560
    .local v3, "propStr":Ljava/lang/String;
    const-string v4, "="

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 561
    .local v4, "index":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_74

    .line 562
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 563
    .local v5, "subStr":Ljava/lang/String;
    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 564
    .local v6, "settings":[Ljava/lang/String;
    aget-object v7, v6, v1

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 565
    .local v7, "mode":I
    const/4 v8, 0x1

    aget-object v9, v6, v8

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 566
    .local v9, "report":I
    if-ne v9, v8, :cond_66

    move v1, v8

    .line 567
    .local v1, "enable":Z
    :cond_66
    const/4 v8, 0x2

    aget-object v8, v6, v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 568
    .local v8, "interval":I
    new-instance v10, Lcom/mediatek/internal/telephony/PseudoCellInfo;

    invoke-direct {v10, v7, v1, v8, v0}, Lcom/mediatek/internal/telephony/PseudoCellInfo;-><init>(IZI[I)V

    move-object v1, v10

    .line 569
    .end local v5    # "subStr":Ljava/lang/String;
    .end local v6    # "settings":[Ljava/lang/String;
    .end local v7    # "mode":I
    .end local v8    # "interval":I
    .end local v9    # "report":I
    .local v1, "cellInfo":Lcom/mediatek/internal/telephony/PseudoCellInfo;
    goto :goto_7a

    .line 570
    .end local v1    # "cellInfo":Lcom/mediatek/internal/telephony/PseudoCellInfo;
    :cond_74
    new-instance v5, Lcom/mediatek/internal/telephony/PseudoCellInfo;

    invoke-direct {v5, v1, v1, v1, v0}, Lcom/mediatek/internal/telephony/PseudoCellInfo;-><init>(IZI[I)V

    move-object v1, v5

    .line 573
    .restart local v1    # "cellInfo":Lcom/mediatek/internal/telephony/PseudoCellInfo;
    :goto_7a
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkRIL;->mPseudoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v5, :cond_8d

    .line 574
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkRIL;->mPseudoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v6, Landroid/os/AsyncResult;

    const/4 v7, 0x0

    invoke-direct {v6, v7, v1, v7}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v5, v6}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 578
    :cond_8d
    new-instance v5, Landroid/content/Intent;

    const-string v6, "com.mediatek.phone.ACTION_APC_INFO_NOTIFY"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 579
    .local v5, "intent":Landroid/content/Intent;
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, v6, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    const-string v7, "phoneId"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 580
    const-string v6, "info"

    invoke-virtual {v5, v6, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 581
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, v6, Lcom/mediatek/internal/telephony/MtkRIL;->mMtkContext:Landroid/content/Context;

    invoke-virtual {v6, v5}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 583
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Broadcast for APC info:cellInfo="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/PseudoCellInfo;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 585
    return-void
.end method

.method public blacklist onRemoveRestrictEutran(I)V
    .registers 4
    .param p1, "indicationType"    # I

    .line 917
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 918
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 919
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbf4

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 921
    :cond_11
    return-void
.end method

.method public blacklist onRsuEvent(IILjava/lang/String;)V
    .registers 8
    .param p1, "type"    # I
    .param p2, "eventId"    # I
    .param p3, "eventString"    # Ljava/lang/String;

    .line 1190
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1191
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[RSU-SIMLOCK] onRsuEvent eventId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", eventString: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1193
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_33

    .line 1194
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc38

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 1197
    :cond_33
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 1198
    .local v0, "response":[I
    aput p2, v0, v1

    .line 1200
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_4b

    .line 1201
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1204
    :cond_4b
    return-void
.end method

.method public blacklist onRsuSimLockEvent(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "eventId"    # I

    .line 704
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 705
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[RSU-SIMLOCK] onRsuSimLockEvent eventId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 706
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_29

    .line 707
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc38

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 710
    :cond_29
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 711
    .local v0, "response":[I
    aput p2, v0, v1

    .line 713
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_41

    .line 714
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 717
    :cond_41
    return-void
.end method

.method public blacklist onSimHotSwapInd(IILjava/lang/String;)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "event"    # I
    .param p3, "info"    # Ljava/lang/String;

    .line 595
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 597
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_2c

    .line 598
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSimHotSwapInd event: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " info: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 601
    :cond_2c
    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_84

    .line 642
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "onSimHotSwapInd Invalid event!"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    goto :goto_83

    .line 621
    :pswitch_38
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimMissing:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 622
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimMissing:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_83

    .line 615
    :pswitch_4b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimRecovery:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 616
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimRecovery:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_83

    .line 609
    :pswitch_5e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugOut:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 610
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugOut:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_83

    .line 603
    :pswitch_71
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugIn:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 604
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugIn:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 645
    :cond_83
    :goto_83
    return-void

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_71
        :pswitch_5e
        :pswitch_4b
        :pswitch_38
    .end packed-switch
.end method

.method public blacklist onSimPowerChangedInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 655
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 657
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 658
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc34

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 661
    :cond_11
    const/4 v0, 0x0

    .line 662
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 663
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_19
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2e

    .line 664
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 663
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 666
    .end local v2    # "i":I
    :cond_2e
    move-object v0, v1

    .line 668
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPowerInfo:Ljava/lang/Object;

    .line 669
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPowerChanged:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-eqz v2, :cond_4a

    .line 670
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPowerChanged:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 672
    :cond_4a
    return-void
.end method

.method public blacklist onStkMenuReset(I)V
    .registers 5
    .param p1, "indicationType"    # I

    .line 872
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 874
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 875
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbff

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 878
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mStkSetupMenuResetRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_24

    .line 879
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mStkSetupMenuResetRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 882
    :cond_24
    return-void
.end method

.method public blacklist onTxPowerIndication(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 991
    .local p2, "txPower":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 992
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 993
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 994
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 993
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 997
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_35

    .line 998
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1001
    :cond_35
    return-void
.end method

.method public blacklist onTxPowerStatusIndication(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1009
    .local p2, "txPower":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1010
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1011
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 1012
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 1011
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1015
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerStatusRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_35

    .line 1016
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerStatusRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1019
    :cond_35
    return-void
.end method

.method public blacklist onVirtualSimOff(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "simInserted"    # I

    .line 442
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 444
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbbe

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 446
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOff:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_28

    .line 447
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOn:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    .line 448
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 447
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 450
    :cond_28
    return-void
.end method

.method public blacklist onVirtualSimOn(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "simInserted"    # I

    .line 431
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 433
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbbd

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 435
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOn:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_28

    .line 436
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOn:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    .line 437
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 436
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 439
    :cond_28
    return-void
.end method

.method public blacklist onVirtualSimStatusChanged(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "simInserted"    # I

    .line 453
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 455
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc39

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 457
    :cond_11
    const/4 v0, 0x0

    if-nez p2, :cond_2b

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOff:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_2b

    .line 458
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOff:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    .line 459
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, v0, v3, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 458
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_44

    .line 460
    :cond_2b
    const/4 v1, 0x1

    if-ne p2, v1, :cond_44

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOn:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_44

    .line 461
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mVirtualSimOn:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    .line 462
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, v0, v3, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 461
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 464
    :cond_44
    :goto_44
    return-void
.end method

.method public blacklist onVsimEventIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;)V
    .registers 9
    .param p1, "indicationType"    # I
    .param p2, "event"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;

    .line 938
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 946
    iget v0, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;->dataLength:I

    if-lez v0, :cond_10

    iget v0, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;->dataLength:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v1, v0, 0x4

    :cond_10
    move v0, v1

    .line 948
    .local v0, "length":I
    new-instance v1, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;->transactionId:I

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;->eventId:I

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, v4, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 950
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    shl-int v4, v5, v4

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(IIII)V

    .line 951
    .local v1, "indicationEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    if-lez v0, :cond_37

    .line 952
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;->dataLength:I

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 953
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;->data:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putBytes([B)I

    .line 956
    :cond_37
    sget-boolean v2, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v2, :cond_46

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 957
    invoke-virtual {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->toString()Ljava/lang/String;

    move-result-object v3

    .line 956
    const/16 v4, 0xc02

    invoke-virtual {v2, v4, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 959
    :cond_46
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mVsimIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v2, :cond_59

    .line 960
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mVsimIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 963
    :cond_59
    return-void
.end method

.method public blacklist pcoDataAfterAttached(ILvendor/mediatek/hardware/mtkradioex/V3_0/PcoDataAttachedInfo;)V
    .registers 5
    .param p1, "indicationType"    # I
    .param p2, "pco"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/PcoDataAttachedInfo;

    .line 866
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 867
    return-void
.end method

.method public blacklist phbReadyNotification(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "isPhbReady"    # I

    .line 824
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 826
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 827
    .local v0, "response":[I
    aput p2, v0, v1

    .line 830
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "phbReadyNotification: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xbd4

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogMore(ILjava/lang/String;)V

    .line 834
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mPhbReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_38

    .line 835
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mPhbReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 838
    :cond_38
    return-void
.end method

.method public blacklist plmnChangedIndication(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 726
    .local p2, "plmns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 727
    const/4 v0, 0x0

    .line 728
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 729
    .local v1, "response":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1f

    .line 730
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    .line 729
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 732
    .end local v2    # "i":I
    :cond_1f
    move-object v0, v1

    .line 734
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbb8

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 736
    return-void
.end method

.method public blacklist qualifiedNetworkTypesChangedInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1052
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1054
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1055
    .local v0, "response":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 1056
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 1055
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1060
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc3a

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1064
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mLatestQualifiedNetworkTypes:Landroid/util/SparseArray;

    monitor-enter v1

    .line 1065
    :try_start_2e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mLatestQualifiedNetworkTypes:Landroid/util/SparseArray;

    const/4 v3, 0x1

    aget v3, v0, v3

    invoke-virtual {v2, v3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1066
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mQualifiedNetworkTypesRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v2, :cond_4b

    .line 1067
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mQualifiedNetworkTypesRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1070
    :cond_4b
    monitor-exit v1

    .line 1071
    return-void

    .line 1070
    :catchall_4d
    move-exception v2

    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_2e .. :try_end_4f} :catchall_4d

    throw v2
.end method

.method public blacklist registrationSuspendedIndication(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 744
    .local p2, "sessionIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 745
    const/4 v0, 0x0

    .line 746
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 747
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_23

    .line 748
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 747
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 750
    .end local v2    # "i":I
    :cond_23
    move-object v0, v1

    .line 752
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbb9

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 754
    return-void
.end method

.method public blacklist resetAttachApnInd(I)V
    .registers 4
    .param p1, "indicationType"    # I

    .line 798
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 799
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbcc

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 800
    :cond_11
    return-void
.end method

.method public blacklist responseCsNetworkStateChangeInd(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 271
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 273
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "[UNSL]< UNSOL_RESPONSE_CS_NETWORK_STATE_CHANGED"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 275
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_2e

    .line 276
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    .line 277
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 276
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 279
    :cond_2e
    return-void
.end method

.method public blacklist responseFemtocellInfo(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 374
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 376
    const/4 v0, 0x0

    .line 377
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 378
    .local v1, "response":[Ljava/lang/String;
    move-object v0, v1

    .line 381
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbd5

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 384
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mFemtoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-eqz v2, :cond_32

    .line 385
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mFemtoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 387
    :cond_32
    return-void
.end method

.method public blacklist responseInvalidSimInd(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 359
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 360
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 361
    .local v0, "ret":[Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbc8

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 363
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mInvalidSimInfoRegistrant:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_30

    .line 364
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mInvalidSimInfoRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 366
    :cond_30
    return-void
.end method

.method public blacklist responseLteNetworkInfo(II)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "info"    # I

    .line 408
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[UNSL]< RIL_UNSOL_LTE_NETWORK_INFO "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 409
    return-void
.end method

.method public blacklist responseModulationInfoInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 340
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 342
    const/4 v0, 0x0

    .line 343
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 345
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_23

    .line 346
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 345
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 348
    .end local v2    # "i":I
    :cond_23
    move-object v0, v1

    .line 350
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbcb

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 352
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mModulationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-eqz v2, :cond_42

    .line 353
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mModulationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 355
    :cond_42
    return-void
.end method

.method public blacklist responseNetworkEventInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 301
    .local p2, "event":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 303
    const/4 v0, 0x0

    .line 304
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 306
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_23

    .line 307
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 306
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 309
    .end local v2    # "i":I
    :cond_23
    move-object v0, v1

    .line 311
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbca

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 313
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkEventRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-eqz v2, :cond_42

    .line 314
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkEventRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 317
    :cond_42
    return-void
.end method

.method public blacklist responsePsNetworkStateChangeInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 283
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 285
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "[UNSL]< UNSOL_RESPONSE_PS_NETWORK_STATE_CHANGED"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 287
    const/4 v0, 0x0

    .line 288
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 289
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_15
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2a

    .line 290
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 289
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 292
    .end local v2    # "i":I
    :cond_2a
    move-object v0, v1

    .line 293
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mPsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-eqz v2, :cond_42

    .line 294
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mPsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 297
    :cond_42
    return-void
.end method

.method public blacklist smlSlotLockInfoChangedInd(ILjava/util/ArrayList;)V
    .registers 8
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 676
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 678
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 679
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc2b

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 683
    :cond_11
    const/4 v0, 0x0

    .line 684
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 685
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_19
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2e

    .line 686
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 685
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 688
    .end local v2    # "i":I
    :cond_2e
    move-object v0, v1

    .line 690
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mSmlSlotLockInfo:Ljava/lang/Object;

    .line 691
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mSmlSlotLockInfoChanged:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-eqz v2, :cond_4a

    .line 692
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mSmlSlotLockInfoChanged:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 695
    :cond_4a
    return-void
.end method

.method public blacklist smsInfoExtInd(ILjava/lang/String;)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "info"    # Ljava/lang/String;

    .line 534
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 537
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc41

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 540
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsInfoExtRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 541
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsInfoExtRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 543
    :cond_24
    return-void
.end method

.method public blacklist smsReadyInd(I)V
    .registers 4
    .param p1, "indicationType"    # I

    .line 520
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 522
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbc4

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 524
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_23

    .line 525
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    goto :goto_33

    .line 528
    :cond_23
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->ENG:Z

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "Cache sms ready event"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 529
    :cond_2e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIsSmsReady:Z

    .line 531
    :goto_33
    return-void
.end method

.method public blacklist suppSvcNotifyEx(ILandroid/hardware/radio/V1_0/SuppSvcNotification;)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "suppSvcNotification"    # Landroid/hardware/radio/V1_0/SuppSvcNotification;

    .line 221
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 223
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;-><init>()V

    .line 224
    .local v0, "notification":Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;
    iget-boolean v1, p2, Landroid/hardware/radio/V1_0/SuppSvcNotification;->isMT:Z

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->notificationType:I

    .line 225
    iget v1, p2, Landroid/hardware/radio/V1_0/SuppSvcNotification;->code:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->code:I

    .line 226
    iget v1, p2, Landroid/hardware/radio/V1_0/SuppSvcNotification;->index:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->index:I

    .line 227
    iget v1, p2, Landroid/hardware/radio/V1_0/SuppSvcNotification;->type:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->type:I

    .line 228
    iget-object v1, p2, Landroid/hardware/radio/V1_0/SuppSvcNotification;->number:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->number:Ljava/lang/String;

    .line 230
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbd2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 233
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSsnExRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v1, :cond_39

    .line 234
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSsnExRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 236
    :cond_39
    return-void
.end method

.method public blacklist toeInfoInd(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p1, "indicationType"    # I
    .param p2, "longName"    # Ljava/lang/String;
    .param p3, "shortName"    # Ljava/lang/String;
    .param p4, "numeric"    # Ljava/lang/String;

    .line 1207
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 1209
    const/4 v0, 0x0

    .line 1210
    .local v0, "ret":Ljava/lang/Object;
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    .line 1211
    .local v2, "response":[Ljava/lang/String;
    aput-object p2, v2, v1

    .line 1212
    const/4 v1, 0x1

    aput-object p3, v2, v1

    .line 1213
    const/4 v1, 0x2

    aput-object p4, v2, v1

    .line 1214
    move-object v0, v2

    .line 1217
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xc42

    invoke-virtual {v1, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 1219
    return-void
.end method

.method public blacklist triggerOtaSP(I)V
    .registers 5
    .param p1, "indicationType"    # I

    .line 855
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 856
    .local v0, "testTriggerOtasp":[Ljava/lang/String;
    const/4 v1, 0x0

    const-string v2, "AT+CDV=*22899"

    aput-object v2, v0, v1

    .line 857
    const/4 v1, 0x1

    const-string v2, ""

    aput-object v2, v0, v1

    .line 858
    const/4 v1, 0x2

    const-string v2, "DESTRILD:C2K"

    aput-object v2, v0, v1

    .line 859
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->invokeOemRilRequestStrings([Ljava/lang/String;Landroid/os/Message;)V

    .line 860
    return-void
.end method

.method public blacklist worldModeChangedIndication(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 780
    .local p2, "modes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 781
    const/4 v0, 0x0

    .line 782
    .local v0, "ret":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 783
    .local v1, "response":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_23

    .line 784
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 783
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 786
    .end local v2    # "i":I
    :cond_23
    move-object v0, v1

    .line 788
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbce

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 790
    return-void
.end method
