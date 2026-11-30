.class public Lcom/mediatek/internal/telephony/cat/MtkCatService;
.super Lcom/android/internal/telephony/cat/CatService;
.source "MtkCatService.java"


# static fields
.field static final blacklist BIP_STATE_CHANGED:Ljava/lang/String; = "mediatek.intent.action.BIP_STATE_CHANGED"

.field private static final blacklist DBG:Z = true

.field private static final blacklist DISABLE_DISPLAY_TEXT_DELAYED_TIME:I = 0x7530

.field private static final blacklist IVSR_DELAYED_TIME:I = 0xea60

.field public static final blacklist MSG_ID_CACHED_DISPLAY_TEXT_TIMEOUT:I = 0x2e

.field private static final blacklist MSG_ID_CALL_CTRL:I = 0x19

.field public static final blacklist MSG_ID_CONN_RETRY_TIMEOUT:I = 0x2f

.field private static final blacklist MSG_ID_DISABLE_DISPLAY_TEXT_DELAYED:I = 0xf

.field static final blacklist MSG_ID_EVENT_DOWNLOAD:I = 0xb

.field private static final blacklist MSG_ID_IVSR_DELAYED:I = 0xe

.field private static final blacklist MSG_ID_SETUP_MENU_RESET:I = 0x18

.field protected static blacklist mLock:Ljava/lang/Object;

.field private static blacklist sInstKey:[Ljava/lang/String;


# instance fields
.field private blacklist MtkCatServiceReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist isDisplayTextDisabled:Z

.field private blacklist isIvsrBootUp:Z

.field private blacklist mMtkCmdIf:Lcom/mediatek/internal/telephony/MtkRIL;

.field private blacklist mPhoneType:I

.field private blacklist mReadFromPreferenceDone:Z

.field blacklist mTimeoutHandler:Landroid/os/Handler;

.field private blacklist simState:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputisDisplayTextDisabled(Lcom/mediatek/internal/telephony/cat/MtkCatService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isDisplayTextDisabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputisIvsrBootUp(Lcom/mediatek/internal/telephony/cat/MtkCatService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isIvsrBootUp:Z

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 124
    const-string v0, "sInstanceSim3"

    const-string v1, "sInstanceSim4"

    const-string v2, "sInstanceSim1"

    const-string v3, "sInstanceSim2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sInstKey:[Ljava/lang/String;

    .line 127
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;Lcom/android/internal/telephony/uicc/IccRecords;Landroid/content/Context;Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/UiccProfile;ILandroid/os/Looper;)V
    .registers 13
    .param p1, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p2, "ca"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .param p3, "ir"    # Lcom/android/internal/telephony/uicc/IccRecords;
    .param p4, "context"    # Landroid/content/Context;
    .param p5, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p6, "uiccProfile"    # Lcom/android/internal/telephony/uicc/UiccProfile;
    .param p7, "slotId"    # I
    .param p8, "looper"    # Landroid/os/Looper;

    .line 181
    invoke-direct/range {p0 .. p8}, Lcom/android/internal/telephony/cat/CatService;-><init>(Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;Lcom/android/internal/telephony/uicc/IccRecords;Landroid/content/Context;Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/UiccProfile;ILandroid/os/Looper;)V

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mReadFromPreferenceDone:Z

    .line 136
    iput v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->simState:I

    .line 139
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isIvsrBootUp:Z

    .line 142
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isDisplayTextDisabled:Z

    .line 147
    iput v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mPhoneType:I

    .line 149
    new-instance v0, Lcom/mediatek/internal/telephony/cat/MtkCatService$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/cat/MtkCatService$1;-><init>(Lcom/mediatek/internal/telephony/cat/MtkCatService;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mTimeoutHandler:Landroid/os/Handler;

    .line 280
    new-instance v0, Lcom/mediatek/internal/telephony/cat/MtkCatService$2;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/cat/MtkCatService$2;-><init>(Lcom/mediatek/internal/telephony/cat/MtkCatService;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->MtkCatServiceReceiver:Landroid/content/BroadcastReceiver;

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "slotId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mMtkCmdIf:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 187
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.mediatek.intent.action.IVSR_NOTIFY"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 189
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->MtkCatServiceReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 190
    const-string v1, "CatService: is running"

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 192
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mMtkCmdIf:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x18

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->setOnStkSetupMenuReset(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 193
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/cat/MtkCatService;)I
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/cat/MtkCatService;

    .line 108
    iget v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    return v0
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/cat/MtkCatService;)I
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/cat/MtkCatService;

    .line 108
    iget v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    return v0
.end method

.method public static blacklist getBatteryState(Landroid/content/Context;)I
    .registers 15
    .param p0, "context"    # Landroid/content/Context;

    .line 371
    const/16 v0, 0xff

    .line 372
    .local v0, "batteryState":I
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 373
    .local v1, "filter":Landroid/content/IntentFilter;
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v2

    .line 374
    .local v2, "batteryStatus":Landroid/content/Intent;
    const-string v3, "MtkCatService"

    if-eqz v2, :cond_97

    .line 375
    const-string v4, "level"

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 376
    .local v4, "level":I
    const-string v6, "scale"

    invoke-virtual {v2, v6, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 377
    .local v6, "scale":I
    const-string v7, "status"

    invoke-virtual {v2, v7, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 378
    .local v5, "status":I
    const/4 v7, 0x2

    if-eq v5, v7, :cond_2e

    const/4 v7, 0x5

    if-ne v5, v7, :cond_2c

    goto :goto_2e

    :cond_2c
    const/4 v7, 0x0

    goto :goto_2f

    :cond_2e
    :goto_2e
    const/4 v7, 0x1

    .line 381
    .local v7, "isCharging":Z
    :goto_2f
    int-to-float v8, v4

    int-to-float v9, v6

    div-float/2addr v8, v9

    .line 382
    .local v8, "batteryPct":F
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " batteryPct == "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "isCharging:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    if-eqz v7, :cond_57

    .line 385
    const/16 v0, 0xff

    goto :goto_97

    .line 386
    :cond_57
    float-to-double v9, v8

    const-wide v11, 0x3fa999999999999aL    # 0.05

    cmpg-double v9, v9, v11

    if-gtz v9, :cond_63

    .line 387
    const/4 v0, 0x0

    goto :goto_97

    .line 388
    :cond_63
    float-to-double v9, v8

    cmpl-double v9, v9, v11

    const-wide v10, 0x3fc3333333333333L    # 0.15

    if-lez v9, :cond_74

    float-to-double v12, v8

    cmpg-double v9, v12, v10

    if-gtz v9, :cond_74

    .line 389
    const/4 v0, 0x1

    goto :goto_97

    .line 390
    :cond_74
    float-to-double v12, v8

    cmpl-double v9, v12, v10

    const-wide v10, 0x3fe3333333333333L    # 0.6

    if-lez v9, :cond_85

    float-to-double v12, v8

    cmpg-double v9, v12, v10

    if-gtz v9, :cond_85

    .line 391
    const/4 v0, 0x2

    goto :goto_97

    .line 392
    :cond_85
    float-to-double v12, v8

    cmpl-double v9, v12, v10

    const/high16 v10, 0x3f800000    # 1.0f

    if-lez v9, :cond_92

    cmpg-float v9, v8, v10

    if-gez v9, :cond_92

    .line 393
    const/4 v0, 0x3

    goto :goto_97

    .line 394
    :cond_92
    cmpl-float v9, v8, v10

    if-nez v9, :cond_97

    .line 395
    const/4 v0, 0x4

    .line 398
    .end local v4    # "level":I
    .end local v5    # "status":I
    .end local v6    # "scale":I
    .end local v7    # "isCharging":Z
    .end local v8    # "batteryPct":F
    :cond_97
    :goto_97
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getBatteryState() batteryState = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    return v0
.end method

.method public static blacklist getInstance(Lcom/android/internal/telephony/CommandsInterface;Landroid/content/Context;Lcom/android/internal/telephony/uicc/UiccProfile;)Lcom/android/internal/telephony/cat/CatService;
    .registers 7
    .param p0, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uiccProfile"    # Lcom/android/internal/telephony/uicc/UiccProfile;

    .line 226
    const-string v0, "call getInstance 2"

    const-string v1, "CatService"

    invoke-static {v1, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    const/4 v0, 0x0

    .line 228
    .local v0, "sim_id":I
    if-eqz p2, :cond_24

    .line 229
    invoke-virtual {p2}, Lcom/android/internal/telephony/uicc/UiccProfile;->getPhoneId()I

    move-result v0

    .line 230
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get SIM id from UiccCard. sim id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    :cond_24
    invoke-static {p0, p1, p2, v0}, Lcom/android/internal/telephony/cat/CatService;->getInstance(Lcom/android/internal/telephony/CommandsInterface;Landroid/content/Context;Lcom/android/internal/telephony/uicc/UiccProfile;I)Lcom/android/internal/telephony/cat/CatService;

    move-result-object v1

    return-object v1
.end method

.method private blacklist handleEventDownload(Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;)V
    .registers 8
    .param p1, "resMsg"    # Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;

    .line 272
    iget v1, p1, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;->mEvent:I

    iget v2, p1, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;->mSourceId:I

    iget v3, p1, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;->mDestinationId:I

    iget-object v4, p1, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;->mAdditionalInfo:[B

    iget-boolean v5, p1, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;->mOneShot:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->eventDownload(III[BZ)V

    .line 274
    return-void
.end method

.method private blacklist isAlarmBoot()Z
    .registers 3

    .line 304
    const-string v0, "vendor.sys.boot.reason"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 305
    .local v0, "bootReason":Ljava/lang/String;
    if-eqz v0, :cond_12

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method private static blacklist readCmdFromPreference(Lcom/mediatek/internal/telephony/cat/MtkCatService;Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p0, "inst"    # Lcom/mediatek/internal/telephony/cat/MtkCatService;
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "key"    # Ljava/lang/String;

    .line 332
    const/4 v0, 0x0

    .line 333
    .local v0, "preferences":Landroid/content/SharedPreferences;
    const-string v1, ""

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 335
    .local v1, "cmd":Ljava/lang/String;
    if-nez p0, :cond_12

    .line 336
    const-string v2, "MtkCatService"

    const-string v3, "readCmdFromPreference with null instance"

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    const/4 v2, 0x0

    return-object v2

    .line 340
    :cond_12
    sget-object v2, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 341
    :try_start_15
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mReadFromPreferenceDone:Z

    if-nez v3, :cond_4e

    .line 342
    const-string v3, "set_up_menu"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    move-object v0, v3

    .line 343
    const-string v3, ""

    invoke-interface {v0, p2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    .line 344
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mReadFromPreferenceDone:Z

    .line 345
    const-string v3, "MtkCatService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "readCmdFromPreference, key: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", cmd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 346
    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_55

    .line 348
    :cond_4e
    const-string v3, "MtkCatService"

    const-string v4, "readCmdFromPreference, do not read again"

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    :goto_55
    monitor-exit v2
    :try_end_56
    .catchall {:try_start_15 .. :try_end_56} :catchall_5e

    .line 351
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5d

    .line 352
    const/4 v1, 0x0

    .line 354
    :cond_5d
    return-object v1

    .line 350
    :catchall_5e
    move-exception v3

    :try_start_5f
    monitor-exit v2
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    throw v3
.end method

.method private static blacklist saveCmdToPreference(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "cmd"    # Ljava/lang/String;

    .line 320
    const/4 v0, 0x0

    .line 321
    .local v0, "preferences":Landroid/content/SharedPreferences;
    const/4 v1, 0x0

    .line 322
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    sget-object v2, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 323
    :try_start_5
    const-string v3, "MtkCatService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "saveCmdToPreference, key: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", cmd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    const-string v3, "set_up_menu"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    move-object v0, v3

    .line 325
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    move-object v1, v3

    .line 326
    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 327
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 328
    monitor-exit v2

    .line 329
    return-void

    .line 328
    :catchall_3c
    move-exception v3

    monitor-exit v2
    :try_end_3e
    .catchall {:try_start_5 .. :try_end_3e} :catchall_3c

    throw v3
.end method


# virtual methods
.method protected blacklist SendTerminalResponseWhenLengthInCorrect(Lcom/android/internal/telephony/cat/RilMessage;)V
    .registers 13
    .param p1, "rilMsg"    # Lcom/android/internal/telephony/cat/RilMessage;

    .line 451
    iget-object v0, p1, Lcom/android/internal/telephony/cat/RilMessage;->mData:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 455
    .local v0, "cmdData":Ljava/lang/String;
    if-eqz v0, :cond_69

    .line 456
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x7

    const/16 v3, 0xa

    const/16 v4, 0xe

    const/16 v5, 0xc

    const/16 v6, 0x10

    if-ge v1, v2, :cond_39

    .line 457
    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    .line 458
    .local v1, "typeOfCommand":I
    const/16 v2, 0x8

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    .line 459
    .local v2, "commandNumber":I
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .local v3, "commandQualifier":I
    goto :goto_51

    .line 461
    .end local v1    # "typeOfCommand":I
    .end local v2    # "commandNumber":I
    .end local v3    # "commandQualifier":I
    :cond_39
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    .line 462
    .restart local v1    # "typeOfCommand":I
    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    .line 463
    .restart local v2    # "commandNumber":I
    invoke-virtual {v0, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 465
    .restart local v3    # "commandQualifier":I
    :goto_51
    new-instance v4, Lcom/android/internal/telephony/cat/CommandDetails;

    invoke-direct {v4}, Lcom/android/internal/telephony/cat/CommandDetails;-><init>()V

    .line 466
    .local v4, "cmdDet":Lcom/android/internal/telephony/cat/CommandDetails;
    const/4 v5, 0x1

    iput-boolean v5, v4, Lcom/android/internal/telephony/cat/CommandDetails;->compRequired:Z

    .line 467
    iput v2, v4, Lcom/android/internal/telephony/cat/CommandDetails;->commandNumber:I

    .line 468
    iput v1, v4, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    .line 469
    iput v3, v4, Lcom/android/internal/telephony/cat/CommandDetails;->commandQualifier:I

    .line 470
    sget-object v7, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v5, p0

    move-object v6, v4

    invoke-virtual/range {v5 .. v10}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 473
    .end local v1    # "typeOfCommand":I
    .end local v2    # "commandNumber":I
    .end local v3    # "commandQualifier":I
    .end local v4    # "cmdDet":Lcom/android/internal/telephony/cat/CommandDetails;
    :cond_69
    return-void
.end method

.method blacklist cancelTimeOut(I)V
    .registers 4
    .param p1, "msg"    # I

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cancelTimeOut, sim_id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", msg id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mTimeoutHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 169
    return-void
.end method

.method protected blacklist checkIfKeepOldCardState(Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;)V
    .registers 4
    .param p1, "oldState"    # Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    .line 652
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mCmdIf:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    .line 653
    const-string v0, "updateIccAvailability(): Radio unavailable"

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->w(Ljava/lang/Object;Ljava/lang/String;)V

    .line 654
    iput-object p1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mCardState:Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    .line 656
    :cond_10
    return-void
.end method

.method public blacklist dispose()V
    .registers 4

    .line 196
    sget-object v0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sInstanceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 197
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Disposing MtkCatService object : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    sget-object v1, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sInstance:[Lcom/android/internal/telephony/cat/CatService;

    if-eqz v1, :cond_45

    sget-object v1, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sInstance:[Lcom/android/internal/telephony/cat/CatService;

    iget v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    aget-object v1, v1, v2

    if-nez v1, :cond_28

    goto :goto_45

    .line 204
    :cond_28
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->MtkCatServiceReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_36

    .line 205
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->MtkCatServiceReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 206
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->MtkCatServiceReceiver:Landroid/content/BroadcastReceiver;

    .line 208
    :cond_36
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mMtkCmdIf:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unSetOnStkSetupMenuReset(Landroid/os/Handler;)V

    .line 209
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mCmdIf:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForIccRefresh(Landroid/os/Handler;)V

    .line 210
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_3 .. :try_end_41} :catchall_5f

    .line 211
    invoke-super {p0}, Lcom/android/internal/telephony/cat/CatService;->dispose()V

    .line 212
    return-void

    .line 200
    :cond_45
    :goto_45
    :try_start_45
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sInstance is null, maybe dispose already: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    monitor-exit v0

    return-void

    .line 210
    :catchall_5f
    move-exception v1

    monitor-exit v0
    :try_end_61
    .catchall {:try_start_45 .. :try_end_61} :catchall_5f

    throw v1
.end method

.method public blacklist getContext()Landroid/content/Context;
    .registers 2

    .line 277
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public blacklist getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;
    .registers 3

    .line 314
    sget-object v0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sInstanceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 315
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    monitor-exit v0

    return-object v1

    .line 316
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method protected blacklist getInKeyResponse(Ljava/io/ByteArrayOutputStream;Lcom/android/internal/telephony/cat/Input;)V
    .registers 5
    .param p1, "buf"    # Ljava/io/ByteArrayOutputStream;
    .param p2, "cmdInput"    # Lcom/android/internal/telephony/cat/Input;

    .line 404
    sget-object v0, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->DURATION:Lcom/android/internal/telephony/cat/ComprehensionTlvTag;

    invoke-virtual {v0}, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->value()I

    move-result v0

    .line 406
    .local v0, "tag":I
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 407
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 408
    iget-object v1, p2, Lcom/android/internal/telephony/cat/Input;->duration:Lcom/android/internal/telephony/cat/Duration;

    iget-object v1, v1, Lcom/android/internal/telephony/cat/Duration;->timeUnit:Lcom/android/internal/telephony/cat/Duration$TimeUnit;

    invoke-virtual {v1}, Lcom/android/internal/telephony/cat/Duration$TimeUnit;->value()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 409
    iget-object v1, p2, Lcom/android/internal/telephony/cat/Input;->duration:Lcom/android/internal/telephony/cat/Duration;

    iget v1, v1, Lcom/android/internal/telephony/cat/Duration;->timeInterval:I

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 410
    return-void
.end method

.method protected blacklist handleEventNotifyCommandWithWrongData(Lcom/android/internal/telephony/cat/RilMessage;)V
    .registers 14
    .param p1, "rilMsg"    # Lcom/android/internal/telephony/cat/RilMessage;

    .line 414
    const/4 v0, 0x0

    .line 415
    .local v0, "cmdParams":Lcom/android/internal/telephony/cat/CommandParams;
    iget-object v1, p1, Lcom/android/internal/telephony/cat/RilMessage;->mData:Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Lcom/android/internal/telephony/cat/CommandParams;

    .line 416
    iget-object v1, p1, Lcom/android/internal/telephony/cat/RilMessage;->mResCode:Lcom/android/internal/telephony/cat/ResultCode;

    sget-object v2, Lcom/android/internal/telephony/cat/ResultCode;->OK:Lcom/android/internal/telephony/cat/ResultCode;

    if-eq v1, v2, :cond_8d

    .line 417
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event notify error code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/android/internal/telephony/cat/RilMessage;->mResCode:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 418
    iget-object v1, p1, Lcom/android/internal/telephony/cat/RilMessage;->mResCode:Lcom/android/internal/telephony/cat/ResultCode;

    sget-object v2, Lcom/android/internal/telephony/cat/ResultCode;->PRFRMD_ICON_NOT_DISPLAYED:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_53

    iget-object v1, v0, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    iget v1, v1, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    const/16 v2, 0x11

    if-eq v1, v2, :cond_4b

    iget-object v1, v0, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    iget v1, v1, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    const/16 v2, 0x12

    if-eq v1, v2, :cond_4b

    iget-object v1, v0, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    iget v1, v1, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    const/16 v2, 0x13

    if-eq v1, v2, :cond_4b

    iget-object v1, v0, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    iget v1, v1, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    const/16 v2, 0x14

    if-ne v1, v2, :cond_53

    .line 424
    :cond_4b
    const-string v1, "notify user text message even though get icon fail"

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 425
    invoke-virtual {p0, v0, v3}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->handleCommand(Lcom/android/internal/telephony/cat/CommandParams;Z)V

    .line 427
    :cond_53
    iget-object v1, v0, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    iget v1, v1, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    const/16 v2, 0x40

    if-ne v1, v2, :cond_63

    .line 428
    const-string v1, "Open Channel with ResultCode"

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 429
    invoke-virtual {p0, v0, v3}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->handleCommand(Lcom/android/internal/telephony/cat/CommandParams;Z)V

    .line 431
    :cond_63
    iget-object v1, p1, Lcom/android/internal/telephony/cat/RilMessage;->mResCode:Lcom/android/internal/telephony/cat/ResultCode;

    sget-object v2, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    if-ne v1, v2, :cond_8d

    .line 432
    iget-object v1, v0, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    iget v1, v1, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    .line 433
    invoke-static {v1}, Lcom/android/internal/telephony/cat/AppInterface$CommandType;->fromInt(I)Lcom/android/internal/telephony/cat/AppInterface$CommandType;

    move-result-object v1

    .line 434
    .local v1, "type":Lcom/android/internal/telephony/cat/AppInterface$CommandType;
    sget-object v2, Lcom/android/internal/telephony/cat/AppInterface$CommandType;->SET_UP_CALL:Lcom/android/internal/telephony/cat/AppInterface$CommandType;

    if-ne v1, v2, :cond_82

    .line 435
    iget-object v2, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mMtkCmdIf:Lcom/mediatek/internal/telephony/MtkRIL;

    sget-object v4, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    .line 436
    invoke-virtual {v4}, Lcom/android/internal/telephony/cat/ResultCode;->value()I

    move-result v4

    .line 435
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->handleStkCallSetupRequestFromSimWithResCode(ZILandroid/os/Message;)V

    goto :goto_8d

    .line 438
    :cond_82
    iget-object v7, v0, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v8, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 443
    .end local v1    # "type":Lcom/android/internal/telephony/cat/AppInterface$CommandType;
    :cond_8d
    :goto_8d
    return-void
.end method

.method protected blacklist handleExtendCmdResponse(Lcom/android/internal/telephony/cat/CatResponseMessage;)V
    .registers 12
    .param p1, "resMsg"    # Lcom/android/internal/telephony/cat/CatResponseMessage;

    .line 630
    const/4 v6, 0x0

    .line 631
    .local v6, "resp":Lcom/android/internal/telephony/cat/ResponseData;
    invoke-virtual {p1}, Lcom/android/internal/telephony/cat/CatResponseMessage;->getCmdDetails()Lcom/android/internal/telephony/cat/CommandDetails;

    move-result-object v7

    .line 632
    .local v7, "cmdDet":Lcom/android/internal/telephony/cat/CommandDetails;
    iget v0, v7, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    invoke-static {v0}, Lcom/android/internal/telephony/cat/AppInterface$CommandType;->fromInt(I)Lcom/android/internal/telephony/cat/AppInterface$CommandType;

    move-result-object v8

    .line 634
    .local v8, "type":Lcom/android/internal/telephony/cat/AppInterface$CommandType;
    iget-object v0, p1, Lcom/android/internal/telephony/cat/CatResponseMessage;->mResCode:Lcom/android/internal/telephony/cat/ResultCode;

    sget-object v1, Lcom/android/internal/telephony/cat/ResultCode;->NETWORK_CRNTLY_UNABLE_TO_PROCESS:Lcom/android/internal/telephony/cat/ResultCode;

    if-ne v0, v1, :cond_39

    .line 635
    sget-object v0, Lcom/android/internal/telephony/cat/AppInterface$CommandType;->SET_UP_CALL:Lcom/android/internal/telephony/cat/AppInterface$CommandType;

    const/4 v9, 0x0

    if-ne v8, v0, :cond_26

    .line 636
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mMtkCmdIf:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-boolean v1, p1, Lcom/android/internal/telephony/cat/CatResponseMessage;->mUsersConfirm:Z

    iget-object v2, p1, Lcom/android/internal/telephony/cat/CatResponseMessage;->mResCode:Lcom/android/internal/telephony/cat/ResultCode;

    .line 637
    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ResultCode;->value()I

    move-result v2

    .line 636
    invoke-virtual {v0, v1, v2, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->handleStkCallSetupRequestFromSimWithResCode(ZILandroid/os/Message;)V

    .line 638
    iput-object v9, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mCurrntCmd:Lcom/android/internal/telephony/cat/CatCmdMessage;

    .line 639
    return-void

    .line 641
    :cond_26
    sget-object v0, Lcom/android/internal/telephony/cat/AppInterface$CommandType;->DISPLAY_TEXT:Lcom/android/internal/telephony/cat/AppInterface$CommandType;

    if-ne v8, v0, :cond_39

    .line 642
    iget-object v2, p1, Lcom/android/internal/telephony/cat/CatResponseMessage;->mResCode:Lcom/android/internal/telephony/cat/ResultCode;

    iget-boolean v3, p1, Lcom/android/internal/telephony/cat/CatResponseMessage;->mIncludeAdditionalInfo:Z

    iget v4, p1, Lcom/android/internal/telephony/cat/CatResponseMessage;->mAdditionalInfo:I

    move-object v0, p0

    move-object v1, v7

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 644
    iput-object v9, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mCurrntCmd:Lcom/android/internal/telephony/cat/CatCmdMessage;

    .line 645
    return-void

    .line 648
    :cond_39
    return-void
.end method

.method protected blacklist handleExtendMessage(Landroid/os/Message;)Z
    .registers 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 585
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkCatservice handleExtendMessage["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 587
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_9a

    goto :goto_98

    .line 620
    :sswitch_26
    const-string v0, "[IVSR cancel IVSR flag"

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 621
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isIvsrBootUp:Z

    .line 622
    return v2

    .line 616
    :sswitch_2e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->handleEventDownload(Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;)V

    .line 617
    return v2

    .line 592
    :sswitch_36
    const/4 v0, 0x0

    .line 593
    .local v0, "data":Ljava/lang/String;
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v3, :cond_98

    .line 594
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    .line 595
    .local v3, "ar":Landroid/os/AsyncResult;
    if-eqz v3, :cond_97

    iget-object v4, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v4, :cond_97

    .line 597
    :try_start_45
    iget-object v4, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;
    :try_end_49
    .catch Ljava/lang/ClassCastException; {:try_start_45 .. :try_end_49} :catch_95

    move-object v0, v4

    .line 600
    nop

    .line 601
    const-string v4, "BIP"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_97

    .line 602
    new-instance v1, Landroid/content/Intent;

    const-string v4, "mediatek.intent.action.BIP_STATE_CHANGED"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 603
    .local v1, "intent":Landroid/content/Intent;
    const-string v4, "BIP_CMD"

    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 604
    const-string v4, "SLOT_ID"

    iget v5, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 605
    const-string v4, "com.mediatek.engineermode"

    .line 606
    .local v4, "packageName":Ljava/lang/String;
    const-string v5, "com.mediatek.engineermode"

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 607
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Broadcast BIP Intent: Sending data: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " on slotid:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 609
    iget-object v5, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 610
    return v2

    .line 598
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v4    # "packageName":Ljava/lang/String;
    :catch_95
    move-exception v2

    .line 599
    .local v2, "e":Ljava/lang/ClassCastException;
    goto :goto_98

    .line 613
    .end local v2    # "e":Ljava/lang/ClassCastException;
    .end local v3    # "ar":Landroid/os/AsyncResult;
    :cond_97
    nop

    .line 625
    .end local v0    # "data":Ljava/lang/String;
    :cond_98
    :goto_98
    return v1

    nop

    :sswitch_data_9a
    .sparse-switch
        0x1 -> :sswitch_36
        0x2 -> :sswitch_36
        0x3 -> :sswitch_36
        0x5 -> :sswitch_36
        0xb -> :sswitch_2e
        0xe -> :sswitch_26
    .end sparse-switch
.end method

.method public declared-synchronized blacklist onCmdResponse(Lcom/android/internal/telephony/cat/CatResponseMessage;)V
    .registers 9
    .param p1, "resMsg"    # Lcom/android/internal/telephony/cat/CatResponseMessage;

    monitor-enter p0

    .line 237
    :try_start_1
    const-string v0, "MtkCatService onCmdResponse"

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_4e

    .line 238
    if-nez p1, :cond_a

    .line 239
    monitor-exit p0

    return-void

    .line 241
    :cond_a
    const/4 v0, 0x0

    .line 242
    .local v0, "msg":Landroid/os/Message;
    :try_start_b
    const-class v1, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x6

    if-eqz v1, :cond_1d

    .line 244
    invoke-virtual {p0, v2, p1}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    move-object v0, v1

    .line 245
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_4c

    .line 248
    .end local p0    # "this":Lcom/mediatek/internal/telephony/cat/MtkCatService;
    :cond_1d
    const/4 v1, 0x0

    .line 249
    .local v1, "resMtkMsg":Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mCurrntCmd:Lcom/android/internal/telephony/cat/CatCmdMessage;

    if-eqz v3, :cond_2b

    .line 250
    new-instance v3, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mCurrntCmd:Lcom/android/internal/telephony/cat/CatCmdMessage;

    invoke-direct {v3, v4, p1}, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;-><init>(Lcom/android/internal/telephony/cat/CatCmdMessage;Lcom/android/internal/telephony/cat/CatResponseMessage;)V

    move-object v1, v3

    goto :goto_44

    .line 252
    :cond_2b
    new-instance v3, Lcom/android/internal/telephony/cat/CommandDetails;

    invoke-direct {v3}, Lcom/android/internal/telephony/cat/CommandDetails;-><init>()V

    .line 253
    .local v3, "cmdDet":Lcom/android/internal/telephony/cat/CommandDetails;
    const/16 v4, 0x70

    iput v4, v3, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    .line 254
    new-instance v4, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;

    new-instance v5, Lcom/android/internal/telephony/cat/CatCmdMessage;

    new-instance v6, Lcom/android/internal/telephony/cat/CommandParams;

    invoke-direct {v6, v3}, Lcom/android/internal/telephony/cat/CommandParams;-><init>(Lcom/android/internal/telephony/cat/CommandDetails;)V

    invoke-direct {v5, v6}, Lcom/android/internal/telephony/cat/CatCmdMessage;-><init>(Lcom/android/internal/telephony/cat/CommandParams;)V

    invoke-direct {v4, v5, p1}, Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;-><init>(Lcom/android/internal/telephony/cat/CatCmdMessage;Lcom/android/internal/telephony/cat/CatResponseMessage;)V

    move-object v1, v4

    .line 257
    .end local v3    # "cmdDet":Lcom/android/internal/telephony/cat/CommandDetails;
    :goto_44
    invoke-virtual {p0, v2, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    move-object v0, v2

    .line 258
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_4c
    .catchall {:try_start_b .. :try_end_4c} :catchall_4e

    .line 260
    .end local v1    # "resMtkMsg":Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;
    :goto_4c
    monitor-exit p0

    return-void

    .line 236
    .end local v0    # "msg":Landroid/os/Message;
    .end local p1    # "resMsg":Lcom/android/internal/telephony/cat/CatResponseMessage;
    :catchall_4e
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onEventDownload(Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;)V
    .registers 3
    .param p1, "resMsg"    # Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;

    monitor-enter p0

    .line 263
    if-nez p1, :cond_5

    .line 264
    monitor-exit p0

    return-void

    .line 267
    :cond_5
    const/16 v0, 0xb

    :try_start_7
    invoke-virtual {p0, v0, p1}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 268
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_10

    .line 269
    monitor-exit p0

    return-void

    .line 262
    .end local v0    # "msg":Landroid/os/Message;
    .end local p0    # "this":Lcom/mediatek/internal/telephony/cat/MtkCatService;
    .end local p1    # "resMsg":Lcom/mediatek/internal/telephony/cat/MtkCatResponseMessage;
    :catchall_10
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected blacklist sendMenuSelection(IZ)V
    .registers 5
    .param p1, "menuId"    # I
    .param p2, "helpRequired"    # Z

    .line 218
    const-string v0, "CatService"

    const-string v1, "sendMenuSelection SET_UP_MENU"

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/cat/CatService;->sendMenuSelection(IZ)V

    .line 220
    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->cancelTimeOut(I)V

    .line 221
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isDisplayTextDisabled:Z

    .line 222
    return-void
.end method

.method protected blacklist sendTerminalResponseBySetUpCall(ZI)V
    .registers 5
    .param p1, "accept"    # Z
    .param p2, "resCode"    # I

    .line 477
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mMtkCmdIf:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->handleStkCallSetupRequestFromSimWithResCode(ZILandroid/os/Message;)V

    .line 478
    return-void
.end method

.method protected blacklist sendTerminalResponseDirectlyInsomeCase(Lcom/android/internal/telephony/cat/CommandParams;)Z
    .registers 18
    .param p1, "cmdParams"    # Lcom/android/internal/telephony/cat/CommandParams;

    .line 484
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v0, Lcom/android/internal/telephony/cat/CatCmdMessage;

    invoke-direct {v0, v8}, Lcom/android/internal/telephony/cat/CatCmdMessage;-><init>(Lcom/android/internal/telephony/cat/CommandParams;)V

    move-object v9, v0

    .line 486
    .local v9, "cmdMsg":Lcom/android/internal/telephony/cat/CatCmdMessage;
    const/4 v10, 0x0

    .line 489
    .local v10, "response":Landroid/os/Message;
    const/4 v0, 0x0

    .line 490
    .local v0, "isAlarmState":Z
    const/4 v11, 0x0

    .line 491
    .local v11, "isFlightMode":Z
    const/4 v12, 0x0

    .line 493
    .local v12, "flightMode":I
    sget-object v1, Lcom/mediatek/internal/telephony/cat/MtkCatService$3;->$SwitchMap$com$android$internal$telephony$cat$AppInterface$CommandType:[I

    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/cat/CommandParams;->getCommandType()Lcom/android/internal/telephony/cat/AppInterface$CommandType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/AppInterface$CommandType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const-string v2, ", flightMode = "

    const-string v3, ", isFlightMode = "

    const-string v4, "isAlarmState = "

    const-string v5, "airplane_mode_on"

    const-string v6, "fail to get property from Settings"

    const/4 v13, 0x0

    const/4 v14, 0x1

    packed-switch v1, :pswitch_data_17a

    goto/16 :goto_179

    .line 571
    :pswitch_2b
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    iget v2, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimCardState(I)I

    move-result v1

    iput v1, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->simState:I

    .line 572
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "simState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->simState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 573
    iget v1, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->simState:I

    const/16 v2, 0xb

    if-eq v1, v2, :cond_179

    .line 574
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v3, Lcom/android/internal/telephony/cat/ResultCode;->TERMINAL_CRNTLY_UNABLE_TO_PROCESS:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 576
    return v14

    .line 552
    :pswitch_62
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isAlarmBoot()Z

    move-result v15

    .line 554
    .end local v0    # "isAlarmState":Z
    .local v15, "isAlarmState":Z
    :try_start_66
    iget-object v0, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_70
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_66 .. :try_end_70} :catch_72

    .line 559
    .end local v12    # "flightMode":I
    .local v0, "flightMode":I
    move v12, v0

    goto :goto_78

    .line 556
    .end local v0    # "flightMode":I
    .restart local v12    # "flightMode":I
    :catch_72
    move-exception v0

    .line 557
    .local v0, "e":Landroid/provider/Settings$SettingNotFoundException;
    invoke-static {v7, v6}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 558
    const/4 v1, 0x0

    move v12, v1

    .line 560
    .end local v0    # "e":Landroid/provider/Settings$SettingNotFoundException;
    :goto_78
    if-eqz v12, :cond_7c

    move v0, v14

    goto :goto_7d

    :cond_7c
    move v0, v13

    :goto_7d
    move v11, v0

    .line 561
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 563
    if-eqz v15, :cond_b3

    if-eqz v11, :cond_b3

    .line 564
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v3, Lcom/android/internal/telephony/cat/ResultCode;->UICC_SESSION_TERM_BY_USER:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 566
    return v14

    .line 580
    :cond_b3
    move v0, v15

    goto/16 :goto_179

    .line 541
    .end local v15    # "isAlarmState":Z
    .local v0, "isAlarmState":Z
    :pswitch_b6
    const/4 v1, 0x0

    .line 542
    .local v1, "resp":Lcom/android/internal/telephony/cat/ResponseData;
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    iget v2, v2, Lcom/android/internal/telephony/cat/CommandDetails;->commandQualifier:I

    const/16 v3, 0xa

    if-ne v2, v3, :cond_179

    .line 543
    iget-object v2, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->getBatteryState(Landroid/content/Context;)I

    move-result v13

    .line 544
    .local v13, "batterystate":I
    new-instance v6, Lcom/mediatek/internal/telephony/cat/MtkProvideLocalInformationResponseData;

    invoke-direct {v6, v13}, Lcom/mediatek/internal/telephony/cat/MtkProvideLocalInformationResponseData;-><init>(I)V

    .line 545
    .end local v1    # "resp":Lcom/android/internal/telephony/cat/ResponseData;
    .local v6, "resp":Lcom/android/internal/telephony/cat/ResponseData;
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v3, Lcom/android/internal/telephony/cat/ResultCode;->OK:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 546
    return v14

    .line 538
    .end local v6    # "resp":Lcom/android/internal/telephony/cat/ResponseData;
    .end local v13    # "batterystate":I
    :pswitch_d6
    iput-boolean v14, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mIsProactiveCmdResponsed:Z

    .line 539
    return v13

    .line 497
    :pswitch_d9
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isAlarmBoot()Z

    move-result v15

    .line 499
    .end local v0    # "isAlarmState":Z
    .restart local v15    # "isAlarmState":Z
    :try_start_dd
    iget-object v0, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_e7
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_dd .. :try_end_e7} :catch_e9

    .line 504
    .end local v12    # "flightMode":I
    .local v0, "flightMode":I
    move v12, v0

    goto :goto_ef

    .line 501
    .end local v0    # "flightMode":I
    .restart local v12    # "flightMode":I
    :catch_e9
    move-exception v0

    .line 502
    .local v0, "e":Landroid/provider/Settings$SettingNotFoundException;
    invoke-static {v7, v6}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 503
    const/4 v1, 0x0

    move v12, v1

    .line 505
    .end local v0    # "e":Landroid/provider/Settings$SettingNotFoundException;
    :goto_ef
    if-eqz v12, :cond_f3

    move v0, v14

    goto :goto_f4

    :cond_f3
    move v0, v13

    :goto_f4
    move v11, v0

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 509
    if-eqz v15, :cond_12a

    if-eqz v11, :cond_12a

    .line 510
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v3, Lcom/android/internal/telephony/cat/ResultCode;->OK:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 511
    return v14

    .line 515
    :cond_12a
    iget-boolean v0, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isIvsrBootUp:Z

    if-eqz v0, :cond_140

    .line 516
    const-string v0, "[IVSR send TR directly"

    invoke-static {v7, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 517
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v3, Lcom/android/internal/telephony/cat/ResultCode;->BACKWARD_MOVE_BY_USER:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 519
    return v14

    .line 522
    :cond_140
    iget-boolean v0, v7, Lcom/mediatek/internal/telephony/cat/MtkCatService;->isDisplayTextDisabled:Z

    if-eqz v0, :cond_156

    .line 523
    const-string v0, "[Sim Recovery send TR directly"

    invoke-static {v7, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 524
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v3, Lcom/android/internal/telephony/cat/ResultCode;->BACKWARD_MOVE_BY_USER:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 526
    return v14

    .line 528
    :cond_156
    move-object v0, v8

    check-cast v0, Lcom/android/internal/telephony/cat/DisplayTextParams;

    iget-object v0, v0, Lcom/android/internal/telephony/cat/DisplayTextParams;->mTextMsg:Lcom/android/internal/telephony/cat/TextMessage;

    .line 529
    .local v0, "textMessage":Lcom/android/internal/telephony/cat/TextMessage;
    iget-object v1, v0, Lcom/android/internal/telephony/cat/TextMessage;->deviceIdentities:Lcom/android/internal/telephony/cat/DeviceIdentities;

    if-eqz v1, :cond_b3

    iget-object v1, v0, Lcom/android/internal/telephony/cat/TextMessage;->deviceIdentities:Lcom/android/internal/telephony/cat/DeviceIdentities;

    iget v1, v1, Lcom/android/internal/telephony/cat/DeviceIdentities;->destinationId:I

    const/16 v2, 0xff

    if-ne v1, v2, :cond_b3

    .line 531
    const-string v1, "Command not understood send TR directly"

    invoke-static {v7, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 532
    iget-object v2, v8, Lcom/android/internal/telephony/cat/CommandParams;->mCmdDet:Lcom/android/internal/telephony/cat/CommandDetails;

    sget-object v3, Lcom/android/internal/telephony/cat/ResultCode;->CMD_TYPE_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->sendTerminalResponse(Lcom/android/internal/telephony/cat/CommandDetails;Lcom/android/internal/telephony/cat/ResultCode;ZILcom/android/internal/telephony/cat/ResponseData;)V

    .line 534
    return v14

    .line 580
    .end local v15    # "isAlarmState":Z
    .local v0, "isAlarmState":Z
    :cond_179
    :goto_179
    return v13

    :pswitch_data_17a
    .packed-switch 0x1
        :pswitch_d9
        :pswitch_d6
        :pswitch_b6
        :pswitch_62
        :pswitch_2b
        :pswitch_2b
    .end packed-switch
.end method

.method blacklist startTimeOut(IJ)V
    .registers 6
    .param p1, "msg"    # I
    .param p2, "delay"    # J

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startTimeOut, sim_id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", msg id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->cancelTimeOut(I)V

    .line 174
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mTimeoutHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService;->mTimeoutHandler:Landroid/os/Handler;

    invoke-virtual {v1, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 175
    return-void
.end method
