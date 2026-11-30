.class public Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;
.super Lcom/android/internal/telephony/uicc/UiccCardApplication;
.source "MtkUiccCardApplication.java"


# static fields
.field public static final blacklist CAT_CORPORATE:I = 0x3

.field public static final blacklist CAT_NETOWRK_SUBSET:I = 0x1

.field public static final blacklist CAT_NETWOEK:I = 0x0

.field public static final blacklist CAT_NS_SP:I = 0x5

.field public static final blacklist CAT_SERVICE_PROVIDER:I = 0x2

.field public static final blacklist CAT_SIM:I = 0x4

.field public static final blacklist CAT_SIM_C:I = 0x6

.field private static final blacklist DBG:Z = true

.field private static final blacklist EVENT_CHANGE_NETWORK_LOCK_DONE:I = 0x66

.field private static final blacklist EVENT_QUERY_NETWORK_LOCK_DONE:I = 0x65

.field private static final blacklist LOG_TAG_EX:Ljava/lang/String; = "MtkUiccCardApp"

.field public static final blacklist OP_ADD:I = 0x2

.field public static final blacklist OP_LOCK:I = 0x1

.field public static final blacklist OP_PERMANENT_UNLOCK:I = 0x4

.field public static final blacklist OP_REMOVE:I = 0x3

.field public static final blacklist OP_UNLOCK:I

.field static final blacklist UICCCARDAPPLICATION_PROPERTY_RIL_UICC_TYPE:[Ljava/lang/String;


# instance fields
.field private blacklist mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private blacklist mHandlerEx:Landroid/os/Handler;

.field protected blacklist mIccType:Ljava/lang/String;

.field protected blacklist mPhoneId:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 91
    const-string v0, "vendor.gsm.ril.uicctype.3"

    const-string v1, "vendor.gsm.ril.uicctype.4"

    const-string v2, "vendor.gsm.ril.uicctype"

    const-string v3, "vendor.gsm.ril.uicctype.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->UICCCARDAPPLICATION_PROPERTY_RIL_UICC_TYPE:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/uicc/UiccProfile;Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 6
    .param p1, "uiccProfile"    # Lcom/android/internal/telephony/uicc/UiccProfile;
    .param p2, "as"    # Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;
    .param p3, "c"    # Landroid/content/Context;
    .param p4, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 106
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/uicc/UiccCardApplication;-><init>(Lcom/android/internal/telephony/uicc/UiccProfile;Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccType:Ljava/lang/String;

    .line 122
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication$1;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mHandlerEx:Landroid/os/Handler;

    .line 230
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 109
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->getPhoneId()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mPhoneId:I

    .line 111
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;)Z
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    .line 68
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mDestroyed:Z

    return v0
.end method

.method private blacklist notifyFdnChangedRegistrants()V
    .registers 2

    .line 246
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mDestroyed:Z

    if-eqz v0, :cond_5

    .line 247
    return-void

    .line 250
    :cond_5
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 251
    return-void
.end method


# virtual methods
.method public blacklist getIccCardType()Ljava/lang/String;
    .registers 3

    .line 254
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccType:Ljava/lang/String;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccType:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 255
    :cond_e
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->UICCCARDAPPLICATION_PROPERTY_RIL_UICC_TYPE:[Ljava/lang/String;

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mPhoneId:I

    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccType:Ljava/lang/String;

    .line 258
    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getIccCardType(): mIccType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLog(Ljava/lang/String;)V

    .line 259
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccType:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getIccFdnAvailable()Z
    .registers 6

    .line 265
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 266
    const-string v0, "isFdnExist mIccRecords == null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLoge(Ljava/lang/String;)V

    .line 267
    return v1

    .line 270
    :cond_b
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->NOT_EXIST_IN_USIM:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    .line 272
    .local v0, "iccSerStatus":Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;
    const/4 v2, 0x0

    .line 273
    .local v2, "isPhbReady":Z
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    instance-of v3, v3, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    if-eqz v3, :cond_27

    .line 274
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    check-cast v3, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    sget-object v4, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->FDN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getSIMServiceStatus(Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;)Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    move-result-object v0

    .line 276
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    check-cast v3, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isPhbReady()Z

    move-result v2

    goto :goto_42

    .line 277
    :cond_27
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    instance-of v3, v3, Lcom/android/internal/telephony/uicc/RuimRecords;

    if-eqz v3, :cond_40

    .line 278
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    check-cast v3, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    sget-object v4, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->FDN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->getSIMServiceStatus(Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;)Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    move-result-object v0

    .line 280
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    check-cast v3, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->isPhbReady()Z

    move-result v2

    goto :goto_42

    .line 282
    :cond_40
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->NOT_EXIST_IN_USIM:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    .line 285
    :goto_42
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getIccFdnAvailable status iccSerStatus:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->log(Ljava/lang/String;)V

    .line 289
    sget-object v3, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->ACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    if-ne v0, v3, :cond_5f

    if-eqz v2, :cond_5f

    const/4 v1, 0x1

    :cond_5f
    return v1
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UiccCardApplication"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UiccCardApplication"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    return-void
.end method

.method protected blacklist mtkLog(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkUiccCardApp"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    return-void
.end method

.method protected blacklist mtkLoge(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkUiccCardApp"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    return-void
.end method

.method protected blacklist onChangeFdnDone(Landroid/os/AsyncResult;)V
    .registers 3
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 115
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->onChangeFdnDone(Landroid/os/AsyncResult;)V

    .line 116
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_f

    .line 117
    const-string v0, "notifyFdnChangedRegistrants"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLog(Ljava/lang/String;)V

    .line 118
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->notifyFdnChangedRegistrants()V

    .line 120
    :cond_f
    return-void
.end method

.method protected blacklist onCreateCsimFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;
    .registers 4

    .line 321
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkCsimFileHandler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mAid:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-direct {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkCsimFileHandler;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method protected blacklist onCreateIsimFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;
    .registers 4

    .line 325
    new-instance v0, Lcom/android/internal/telephony/uicc/IsimFileHandler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mAid:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-direct {v0, p0, v1, v2}, Lcom/android/internal/telephony/uicc/IsimFileHandler;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method protected blacklist onCreateIsimUiccRecords(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)Lcom/android/internal/telephony/uicc/IccRecords;
    .registers 4
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 305
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    invoke-direct {v0, p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method protected blacklist onCreateRuimFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;
    .registers 4

    .line 313
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkRuimFileHandler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mAid:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-direct {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimFileHandler;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method protected blacklist onCreateRuimRecords(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)Lcom/android/internal/telephony/uicc/IccRecords;
    .registers 4
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 301
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-direct {v0, p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method protected blacklist onCreateSIMFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;
    .registers 4

    .line 309
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mAid:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-direct {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method protected blacklist onCreateSimRecords(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)Lcom/android/internal/telephony/uicc/IccRecords;
    .registers 4
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 297
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-direct {v0, p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method protected blacklist onCreateUsimFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;
    .registers 4

    .line 317
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkUsimFileHandler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mAid:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-direct {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUsimFileHandler;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method public blacklist queryIccNetworkLock(ILandroid/os/Message;)V
    .registers 6
    .param p1, "category"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryIccNetworkLock(): category =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLog(Ljava/lang/String;)V

    .line 187
    packed-switch p1, :pswitch_data_44

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryIccNetworkLock unknown category = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkUiccCardApp"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_42

    .line 195
    :pswitch_32
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mHandlerEx:Landroid/os/Handler;

    .line 196
    const/16 v2, 0x65

    invoke-virtual {v1, v2, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 195
    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->queryNetworkLock(ILandroid/os/Message;)V

    .line 197
    nop

    .line 202
    :goto_42
    return-void

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_32
        :pswitch_32
        :pswitch_32
        :pswitch_32
        :pswitch_32
        :pswitch_32
        :pswitch_32
    .end packed-switch
.end method

.method public blacklist registerForFdnChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 233
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 234
    :try_start_3
    new-instance v1, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 235
    .local v1, "r":Lcom/android/internal/telephony/Registrant;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    .line 236
    .end local v1    # "r":Lcom/android/internal/telephony/Registrant;
    monitor-exit v0

    .line 237
    return-void

    .line 236
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public blacklist setIccNetworkLockEnabled(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .registers 20
    .param p1, "category"    # I
    .param p2, "lockop"    # I
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "data_imsi"    # Ljava/lang/String;
    .param p5, "gid1"    # Ljava/lang/String;
    .param p6, "gid2"    # Ljava/lang/String;
    .param p7, "onComplete"    # Landroid/os/Message;

    .line 210
    move-object v0, p0

    move v9, p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SetIccNetworkEnabled(): category = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move v10, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lockop = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mtkLog(Ljava/lang/String;)V

    .line 213
    packed-switch v9, :pswitch_data_5e

    .line 223
    move-object/from16 v11, p7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SetIccNetworkEnabled unknown operation"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkUiccCardApp"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5c

    .line 219
    :pswitch_41
    iget-object v1, v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mHandlerEx:Landroid/os/Handler;

    .line 220
    const/16 v3, 0x66

    move-object/from16 v11, p7

    invoke-virtual {v2, v3, v11}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 219
    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-virtual/range {v1 .. v8}, Lcom/mediatek/internal/telephony/MtkRIL;->setNetworkLock(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 221
    nop

    .line 226
    :goto_5c
    return-void

    nop

    :pswitch_data_5e
    .packed-switch 0x0
        :pswitch_41
        :pswitch_41
        :pswitch_41
        :pswitch_41
        :pswitch_41
    .end packed-switch
.end method

.method public blacklist unregisterForFdnChanged(Landroid/os/Handler;)V
    .registers 4
    .param p1, "h"    # Landroid/os/Handler;

    .line 240
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 241
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->mFdnChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 242
    monitor-exit v0

    .line 243
    return-void

    .line 242
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method
