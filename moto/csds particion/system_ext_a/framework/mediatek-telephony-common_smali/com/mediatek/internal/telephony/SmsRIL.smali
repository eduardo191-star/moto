.class public Lcom/mediatek/internal/telephony/SmsRIL;
.super Ljava/lang/Object;
.source "SmsRIL.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;,
        Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;
    }
.end annotation


# static fields
.field private static final blacklist BASE:I = 0x0

.field private static final blacklist EVENT_RADIO_PROXY_DEAD:I = 0x1

.field private static final blacklist IMS_AIDL_SERVICE_NAME:[Ljava/lang/String;

.field private static final blacklist IMS_HIDL_SERVICE_NAME:[Ljava/lang/String;

.field private static final blacklist IRADIO_GET_SERVICE_DELAY_MILLIS:I = 0xfa0

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "SmsRIL"

.field public static final blacklist RADIO_HAL_VERSION_MTK_2_0:Lcom/android/internal/telephony/HalVersion;

.field public static final blacklist RADIO_HAL_VERSION_MTK_3_0:Lcom/android/internal/telephony/HalVersion;

.field public static final blacklist RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

.field public static final blacklist RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

.field private static final blacklist RADIO_NOT_AVAILABLE:I = 0x1

.field static final blacklist RILJ_LOGD:Z = true

.field private static final blacklist RIL_REQUEST_SET_GEO_LOCATION:I = 0x848


# instance fields
.field private final blacklist mBinderServiceDeathRecipient:Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;

.field private blacklist mHandler:Landroid/os/Handler;

.field private blacklist mPhoneId:I

.field protected blacklist mRILDefaultWorkSource:Landroid/os/WorkSource;

.field private blacklist mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

.field private final blacklist mRadioProxyCookie:Ljava/util/concurrent/atomic/AtomicLong;

.field volatile blacklist mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

.field protected blacklist mRadioVersionMtk:Lcom/android/internal/telephony/HalVersion;

.field private blacklist mRequestList:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mediatek/internal/telephony/RILRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSmsRadioProxyDeathRecipient:Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmHandler(Lcom/mediatek/internal/telephony/SmsRIL;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRadioProxyCookie(Lcom/mediatek/internal/telephony/SmsRIL;)Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyCookie:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mresetProxyAndRequestList(Lcom/mediatek/internal/telephony/SmsRIL;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/SmsRIL;->resetProxyAndRequestList()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 170
    const-string v0, "imsSlot3"

    const-string v1, "imsSlot4"

    const-string v2, "imsSlot1"

    const-string v3, "imsSlot2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->IMS_HIDL_SERVICE_NAME:[Ljava/lang/String;

    .line 172
    const-string v0, "slot3"

    const-string v1, "slot4"

    const-string v2, "slot1"

    const-string v3, "slot2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->IMS_AIDL_SERVICE_NAME:[Ljava/lang/String;

    .line 184
    sget-object v0, Lcom/android/internal/telephony/HalVersion;->UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    sput-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    .line 186
    new-instance v0, Lcom/android/internal/telephony/HalVersion;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/HalVersion;-><init>(II)V

    sput-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_2_0:Lcom/android/internal/telephony/HalVersion;

    .line 188
    new-instance v0, Lcom/android/internal/telephony/HalVersion;

    const/4 v1, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/HalVersion;-><init>(II)V

    sput-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_3_0:Lcom/android/internal/telephony/HalVersion;

    .line 190
    new-instance v0, Lcom/android/internal/telephony/HalVersion;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/HalVersion;-><init>(II)V

    sput-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    sget-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioVersionMtk:Lcom/android/internal/telephony/HalVersion;

    .line 195
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 203
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    .line 320
    new-instance v1, Lcom/mediatek/internal/telephony/SmsRIL$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/SmsRIL$1;-><init>(Lcom/mediatek/internal/telephony/SmsRIL;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mHandler:Landroid/os/Handler;

    .line 207
    iput p2, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mPhoneId:I

    .line 209
    new-instance v1, Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;-><init>(Lcom/mediatek/internal/telephony/SmsRIL;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mSmsRadioProxyDeathRecipient:Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;

    .line 210
    new-instance v1, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;-><init>(Lcom/mediatek/internal/telephony/SmsRIL;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mBinderServiceDeathRecipient:Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;

    .line 211
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyCookie:Ljava/util/concurrent/atomic/AtomicLong;

    .line 212
    new-instance v1, Landroid/os/WorkSource;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 213
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRILDefaultWorkSource:Landroid/os/WorkSource;

    .line 214
    new-instance v1, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    .line 215
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/SmsRIL;->getMtkRadioExSmsProxy(Landroid/os/Message;)Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    .line 216
    return-void
.end method

.method private blacklist clearRequestList(I)V
    .registers 7
    .param p1, "error"    # I

    .line 338
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    monitor-enter v0

    .line 339
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 340
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_1e

    .line 341
    iget-object v3, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/RILRequest;

    .line 342
    .local v3, "rr":Lcom/mediatek/internal/telephony/RILRequest;
    const/4 v4, 0x0

    invoke-virtual {v3, p1, v4}, Lcom/mediatek/internal/telephony/RILRequest;->onError(ILjava/lang/Object;)V

    .line 343
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/RILRequest;->release()V

    .line 340
    .end local v3    # "rr":Lcom/mediatek/internal/telephony/RILRequest;
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 345
    .end local v2    # "i":I
    :cond_1e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 346
    .end local v1    # "count":I
    monitor-exit v0

    .line 347
    return-void

    .line 346
    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    throw v1
.end method

.method private blacklist findAndRemoveRequestFromList(I)Lcom/mediatek/internal/telephony/RILRequest;
    .registers 5
    .param p1, "serial"    # I

    .line 395
    const/4 v0, 0x0

    .line 396
    .local v0, "rr":Lcom/mediatek/internal/telephony/RILRequest;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    monitor-enter v1

    .line 397
    :try_start_4
    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/RILRequest;

    move-object v0, v2

    .line 398
    if-eqz v0, :cond_14

    .line 399
    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 401
    :cond_14
    monitor-exit v1

    .line 402
    return-object v0

    .line 401
    :catchall_16
    move-exception v2

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_4 .. :try_end_18} :catchall_16

    throw v2
.end method

.method private blacklist obtainRequest(ILandroid/os/Message;Landroid/os/WorkSource;)Lcom/mediatek/internal/telephony/RILRequest;
    .registers 8
    .param p1, "request"    # I
    .param p2, "result"    # Landroid/os/Message;
    .param p3, "workSource"    # Landroid/os/WorkSource;

    .line 406
    invoke-static {p1, p2, p3}, Lcom/mediatek/internal/telephony/RILRequest;->obtain(ILandroid/os/Message;Landroid/os/WorkSource;)Lcom/mediatek/internal/telephony/RILRequest;

    move-result-object v0

    .line 407
    .local v0, "rr":Lcom/mediatek/internal/telephony/RILRequest;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    monitor-enter v1

    .line 408
    :try_start_7
    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRequestList:Landroid/util/SparseArray;

    iget v3, v0, Lcom/mediatek/internal/telephony/RILRequest;->mSerial:I

    invoke-virtual {v2, v3, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 409
    monitor-exit v1

    .line 411
    return-object v0

    .line 409
    :catchall_10
    move-exception v2

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_10

    throw v2
.end method

.method private blacklist requestToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "request"    # I

    .line 415
    packed-switch p1, :pswitch_data_a

    .line 418
    const-string v0, "<unknown request>"

    return-object v0

    .line 417
    :pswitch_6
    const-string v0, "RIL_REQUEST_SET_GEO_LOCATION"

    return-object v0

    nop

    :pswitch_data_a
    .packed-switch 0x848
        :pswitch_6
    .end packed-switch
.end method

.method private declared-synchronized blacklist resetProxyAndRequestList()V
    .registers 3

    monitor-enter p0

    .line 350
    :try_start_1
    const-string v0, "SmsRIL"

    const-string v1, "resetProxyAndRequestList"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 352
    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->clear()V

    .line 353
    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyCookie:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 354
    invoke-static {}, Lcom/mediatek/internal/telephony/RILRequest;->resetSerial()V

    .line 355
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/SmsRIL;->clearRequestList(I)V

    .line 356
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/SmsRIL;->getMtkRadioExSmsProxy(Landroid/os/Message;)Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_21

    .line 357
    monitor-exit p0

    return-void

    .line 349
    .end local p0    # "this":Lcom/mediatek/internal/telephony/SmsRIL;
    :catchall_21
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public declared-synchronized blacklist getMtkRadioExSmsProxy(Landroid/os/Message;)Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;
    .registers 10
    .param p1, "result"    # Landroid/os/Message;

    monitor-enter p0

    .line 250
    :try_start_1
    iget v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mPhoneId:I

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_126

    const/4 v1, 0x0

    if-nez v0, :cond_c

    monitor-exit p0

    return-object v1

    .line 251
    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    .line 252
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_126

    monitor-exit p0

    return-object v0

    .line 255
    .end local p0    # "this":Lcom/mediatek/internal/telephony/SmsRIL;
    :cond_18
    const/4 v0, 0x0

    .line 256
    .local v0, "binder":Landroid/os/IBinder;
    const/4 v2, 0x0

    .line 257
    .local v2, "isDeclared":Z
    const/4 v3, 0x0

    .line 258
    .local v3, "serviceName":Ljava/lang/String;
    :try_start_1b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/mediatek/internal/telephony/SmsRIL;->IMS_AIDL_SERVICE_NAME:[Ljava/lang/String;

    iget v6, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mPhoneId:I

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 260
    invoke-static {v3}, Landroid/os/ServiceManager;->isDeclared(Ljava/lang/String;)Z

    move-result v4

    move v2, v4

    .line 261
    if-eqz v2, :cond_58

    .line 262
    invoke-static {v3}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v4

    move-object v0, v4

    .line 263
    if-eqz v0, :cond_58

    .line 264
    sget-object v4, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    iput-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioVersionMtk:Lcom/android/internal/telephony/HalVersion;

    .line 265
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioVersionMtk:Lcom/android/internal/telephony/HalVersion;

    .line 267
    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    move-result-object v6

    .line 265
    invoke-virtual {v4, v5, v6}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;)V

    .line 271
    :cond_58
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_78

    .line 272
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isAidl()Z

    move-result v4

    if-eqz v4, :cond_cf

    .line 273
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mBinderServiceDeathRecipient:Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    .line 274
    invoke-virtual {v5}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->getAidl()Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    move-result-object v5

    invoke-interface {v5}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    .line 273
    invoke-virtual {v4, v5}, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->linkToDeath(Landroid/os/IBinder;)V
    :try_end_77
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_77} :catch_d0
    .catchall {:try_start_1b .. :try_end_77} :catchall_126

    goto :goto_cf

    .line 278
    :cond_78
    :try_start_78
    sget-object v4, Lcom/mediatek/internal/telephony/SmsRIL;->IMS_HIDL_SERVICE_NAME:[Ljava/lang/String;

    iget v5, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mPhoneId:I

    aget-object v4, v4, v5

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getService(Ljava/lang/String;Z)Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;
    :try_end_85
    .catch Landroid/os/RemoteException; {:try_start_78 .. :try_end_85} :catch_86
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_85} :catch_86
    .catchall {:try_start_78 .. :try_end_85} :catchall_126

    .line 283
    goto :goto_a1

    .line 280
    :catch_86
    move-exception v4

    .line 281
    .local v4, "e":Ljava/lang/Exception;
    :try_start_87
    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 282
    const-string v5, "SmsRIL"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getMtkRadioExSmsProxy getServiceV3_0: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_a1
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;
    :try_end_a3
    .catch Landroid/os/RemoteException; {:try_start_87 .. :try_end_a3} :catch_d0
    .catchall {:try_start_87 .. :try_end_a3} :catchall_126

    if-eqz v4, :cond_cf

    .line 287
    :try_start_a5
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-static {v4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->castFrom(Landroid/os/IHwInterface;)Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 288
    sget-object v4, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_3_0:Lcom/android/internal/telephony/HalVersion;

    iput-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioVersionMtk:Lcom/android/internal/telephony/HalVersion;

    .line 289
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioVersionMtk:Lcom/android/internal/telephony/HalVersion;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-virtual {v4, v5, v6}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->setHidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;)V

    .line 290
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-eqz v4, :cond_cb

    .line 291
    iget-object v4, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mSmsRadioProxyDeathRecipient:Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyCookie:Ljava/util/concurrent/atomic/AtomicLong;

    .line 292
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v6

    .line 291
    invoke-interface {v4, v5, v6, v7}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    :try_end_cb
    .catch Landroid/os/RemoteException; {:try_start_a5 .. :try_end_cb} :catch_cc
    .catch Ljava/lang/RuntimeException; {:try_start_a5 .. :try_end_cb} :catch_cc
    .catchall {:try_start_a5 .. :try_end_cb} :catchall_126

    .line 296
    :cond_cb
    goto :goto_cf

    .line 294
    :catch_cc
    move-exception v4

    .line 295
    .restart local v4    # "e":Ljava/lang/Exception;
    :try_start_cd
    iput-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;
    :try_end_cf
    .catch Landroid/os/RemoteException; {:try_start_cd .. :try_end_cf} :catch_d0
    .catchall {:try_start_cd .. :try_end_cf} :catchall_126

    .line 302
    .end local v0    # "binder":Landroid/os/IBinder;
    .end local v2    # "isDeclared":Z
    .end local v3    # "serviceName":Ljava/lang/String;
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_cf
    :goto_cf
    goto :goto_ee

    .line 299
    :catch_d0
    move-exception v0

    .line 300
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_d1
    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->clear()V

    .line 301
    const-string v2, "SmsRIL"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMtkRadioExSmsProxy : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_ee
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_122

    .line 306
    const-string v0, "SmsRIL"

    const-string v2, "getMtkRadioExSmsProxy: is empty"

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    const/4 v0, 0x1

    if-eqz p1, :cond_10b

    .line 308
    nop

    .line 309
    invoke-static {v0}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v2

    .line 308
    invoke-static {p1, v1, v2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 310
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 312
    :cond_10b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioProxyCookie:Ljava/util/concurrent/atomic/AtomicLong;

    .line 313
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 312
    const-wide/16 v2, 0xfa0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 317
    :cond_122
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL;->mRadioExSmsProxy:Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;
    :try_end_124
    .catchall {:try_start_d1 .. :try_end_124} :catchall_126

    monitor-exit p0

    return-object v0

    .line 249
    .end local p1    # "result":Landroid/os/Message;
    :catchall_126
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist setLocationInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .registers 40
    .param p1, "accountId"    # Ljava/lang/String;
    .param p2, "broadcastFlag"    # Ljava/lang/String;
    .param p3, "latitude"    # Ljava/lang/String;
    .param p4, "longitude"    # Ljava/lang/String;
    .param p5, "accuracy"    # Ljava/lang/String;
    .param p6, "method"    # Ljava/lang/String;
    .param p7, "city"    # Ljava/lang/String;
    .param p8, "state"    # Ljava/lang/String;
    .param p9, "zip"    # Ljava/lang/String;
    .param p10, "countryCode"    # Ljava/lang/String;
    .param p11, "ueWlanMac"    # Ljava/lang/String;
    .param p12, "confidence"    # Ljava/lang/String;
    .param p13, "altitude"    # Ljava/lang/String;
    .param p14, "majorAxisAccuracy"    # Ljava/lang/String;
    .param p15, "minorAxisAccuracy"    # Ljava/lang/String;
    .param p16, "vericalAxisAccuracy"    # Ljava/lang/String;
    .param p17, "result"    # Landroid/os/Message;

    .line 364
    move-object/from16 v1, p0

    move-object/from16 v2, p17

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/SmsRIL;->getMtkRadioExSmsProxy(Landroid/os/Message;)Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;

    move-result-object v21

    .line 365
    .local v21, "smsProxy":Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;
    if-eqz v21, :cond_a8

    invoke-virtual/range {v21 .. v21}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a8

    .line 366
    const/16 v0, 0x848

    iget-object v3, v1, Lcom/mediatek/internal/telephony/SmsRIL;->mRILDefaultWorkSource:Landroid/os/WorkSource;

    invoke-direct {v1, v0, v2, v3}, Lcom/mediatek/internal/telephony/SmsRIL;->obtainRequest(ILandroid/os/Message;Landroid/os/WorkSource;)Lcom/mediatek/internal/telephony/RILRequest;

    move-result-object v15

    .line 369
    .local v15, "rr":Lcom/mediatek/internal/telephony/RILRequest;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15}, Lcom/mediatek/internal/telephony/RILRequest;->serialString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "> "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v15, Lcom/mediatek/internal/telephony/RILRequest;->mRequest:I

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/SmsRIL;->requestToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " accountId:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v14, p1

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " broadcastFlag:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v13, p2

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " accuracy:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v12, p5

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " method:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v11, p6

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "SmsRIL"

    invoke-static {v3, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    :try_start_6e
    iget v4, v15, Lcom/mediatek/internal/telephony/RILRequest;->mSerial:I
    :try_end_70
    .catch Landroid/os/RemoteException; {:try_start_6e .. :try_end_70} :catch_99
    .catch Ljava/lang/RuntimeException; {:try_start_6e .. :try_end_70} :catch_99

    move-object/from16 v3, v21

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    move-object/from16 v12, p8

    move-object/from16 v13, p9

    move-object/from16 v14, p10

    move-object v2, v15

    .end local v15    # "rr":Lcom/mediatek/internal/telephony/RILRequest;
    .local v2, "rr":Lcom/mediatek/internal/telephony/RILRequest;
    move-object/from16 v15, p11

    move-object/from16 v16, p12

    move-object/from16 v17, p13

    move-object/from16 v18, p14

    move-object/from16 v19, p15

    move-object/from16 v20, p16

    :try_start_93
    invoke-virtual/range {v3 .. v20}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->setLocationInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_96
    .catch Landroid/os/RemoteException; {:try_start_93 .. :try_end_96} :catch_97
    .catch Ljava/lang/RuntimeException; {:try_start_93 .. :try_end_96} :catch_97

    .line 385
    goto :goto_9e

    .line 383
    :catch_97
    move-exception v0

    goto :goto_9b

    .end local v2    # "rr":Lcom/mediatek/internal/telephony/RILRequest;
    .restart local v15    # "rr":Lcom/mediatek/internal/telephony/RILRequest;
    :catch_99
    move-exception v0

    move-object v2, v15

    .line 384
    .end local v15    # "rr":Lcom/mediatek/internal/telephony/RILRequest;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v2    # "rr":Lcom/mediatek/internal/telephony/RILRequest;
    :goto_9b
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/SmsRIL;->resetProxyAndRequestList()V

    .line 387
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_9e
    if-eqz v2, :cond_a8

    .line 388
    iget v0, v2, Lcom/mediatek/internal/telephony/RILRequest;->mSerial:I

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/SmsRIL;->findAndRemoveRequestFromList(I)Lcom/mediatek/internal/telephony/RILRequest;

    .line 389
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/RILRequest;->release()V

    .line 392
    .end local v2    # "rr":Lcom/mediatek/internal/telephony/RILRequest;
    :cond_a8
    return-void
.end method
