.class public Lcom/mediatek/omadm/OmadmServiceImpl;
.super Lcom/mediatek/common/omadm/IOmadmManager$Stub;
.source "OmadmServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/omadm/OmadmServiceImpl$OmadmProxyDeathRecipient;,
        Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;
    }
.end annotation


# static fields
.field public static DEBUG:Z = false

.field private static final HIDL_APN_GET_ID:I = 0x1

.field private static final HIDL_APN_GET_IPVX:I = 0x0

.field private static final HIDL_APN_GET_NAME:I = 0x0

.field private static final HIDL_APN_IS_ENABLE:I = 0x2

.field private static final HIDL_APN_RESTORE_INFO:I = 0x1

.field private static final HIDL_APN_SET_ENABLE:I = 0x1

.field private static final HIDL_APN_SET_IPVX:I = 0x0

.field private static final HIDL_APN_SET_NAME:I = 0x0

.field private static final HIDL_DCMO_LVC_GET:I = 0x3

.field private static final HIDL_DCMO_LVC_SET:I = 0x3

.field private static final HIDL_DCMO_VLT_GET:I = 0x2

.field private static final HIDL_DCMO_VLT_SET:I = 0x2

.field private static final HIDL_DCMO_VWF_GET:I = 0x4

.field private static final HIDL_DCMO_VWF_SET:I = 0x4

.field private static final HIDL_DMV:I = 0x17

.field private static final HIDL_GETGET_EXT:I = 0x1a

.field private static final HIDL_GET_DEVICE_ID:I = 0x0

.field private static final HIDL_GET_ICCID:I = 0x19

.field private static final HIDL_GET_LANGUAGE:I = 0x18

.field private static final HIDL_IMS_SMS_FORMAT_GET:I = 0x1

.field private static final HIDL_IMS_SMS_FORMAT_SET:I = 0x1

.field private static final HIDL_IMS_SMS_OVER_IP_ENABLE:I = 0x0

.field private static final HIDL_IMS_SMS_OVER_IP_IS_ENABLED:I = 0x0

.field private static final HIDL_MANUFACTURER:I = 0x15

.field private static final HIDL_MODEL:I = 0x16

.field private static final HIDL_NETWORK_IMS_DOMAIN:I = 0x4

.field private static final HIDL_NETWORK_IMS_SMS_FORMAT_GET:I = 0x5

.field private static final HIDL_NW_APN_GET_ID:I = 0x1

.field private static final HIDL_NW_APN_GET_IP:I = 0x3

.field private static final HIDL_NW_APN_GET_NAME:I = 0x2

.field private static final HIDL_OMADM_ISFACTORY_SET:I = 0x5

.field private static final HIDL_SYSTEM_DATE_GET:I = 0xb

.field private static final HIDL_SYSTEM_DEVICETYPE_GET:I = 0x14

.field private static final HIDL_SYSTEM_FWV_GET:I = 0x7

.field private static final HIDL_SYSTEM_HOSTDEVICE_DATESTAMP_GET:I = 0x12

.field private static final HIDL_SYSTEM_HOSTDEVICE_DEVICEID_GET:I = 0x13

.field private static final HIDL_SYSTEM_HOSTDEVICE_FWV_GET:I = 0x10

.field private static final HIDL_SYSTEM_HOSTDEVICE_HWV_GET:I = 0x11

.field private static final HIDL_SYSTEM_HOSTDEVICE_MANU_GET:I = 0xd

.field private static final HIDL_SYSTEM_HOSTDEVICE_MODEL_GET:I = 0xe

.field private static final HIDL_SYSTEM_HOSTDEVICE_SWV_GET:I = 0xf

.field private static final HIDL_SYSTEM_HWV_GET:I = 0x9

.field private static final HIDL_SYSTEM_OEM_GET:I = 0x6

.field private static final HIDL_SYSTEM_SUPPORT_LRGOBJ_GET:I = 0xa

.field private static final HIDL_SYSTEM_SWV_GET:I = 0x8

.field private static final HIDL_SYSTEM_TIMEUTC_GET:I = 0xc

.field private static final MSG_GET_SMSIP:I = 0x1

.field private static final MSG_SET_SMSIP:I = 0x0

.field private static final TAG:Ljava/lang/String; = "OmadmServiceImpl"

.field private static trCounter:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final mAdNetLock:Ljava/lang/Object;

.field private final mContext:Landroid/content/Context;

.field public mEvHandlerReceiver:Landroid/content/BroadcastReceiver;

.field private mFactoyMode:I

.field private mFotaApn:Lcom/mediatek/omadm/FotaApnSettings;

.field private mFotaManager:Lcom/mediatek/omadm/FotaNetworkManager;

.field private final mHandler:Landroid/os/Handler;

.field private mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

.field private final mLock:Ljava/lang/Object;

.field private mNetId:I

.field private mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

.field private mOmadmIndication:Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;

.field private volatile mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

.field private final mOmadmProxyDeathRecipient:Lcom/mediatek/omadm/OmadmServiceImpl$OmadmProxyDeathRecipient;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/mediatek/omadm/OmadmServiceImpl;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFactoyMode(Lcom/mediatek/omadm/OmadmServiceImpl;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFactoyMode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFotaApn(Lcom/mediatek/omadm/OmadmServiceImpl;)Lcom/mediatek/omadm/FotaApnSettings;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaApn:Lcom/mediatek/omadm/FotaApnSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFotaManager(Lcom/mediatek/omadm/OmadmServiceImpl;)Lcom/mediatek/omadm/FotaNetworkManager;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaManager:Lcom/mediatek/omadm/FotaNetworkManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetId(Lcom/mediatek/omadm/OmadmServiceImpl;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNetId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOmadmProxy(Lcom/mediatek/omadm/OmadmServiceImpl;)Lvendor/mediatek/hardware/omadm/IOmadm;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmFactoyMode(Lcom/mediatek/omadm/OmadmServiceImpl;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFactoyMode:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmFotaApn(Lcom/mediatek/omadm/OmadmServiceImpl;Lcom/mediatek/omadm/FotaApnSettings;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaApn:Lcom/mediatek/omadm/FotaApnSettings;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNetId(Lcom/mediatek/omadm/OmadmServiceImpl;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNetId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$misOmadmWapPush(Lcom/mediatek/omadm/OmadmServiceImpl;Landroid/content/Intent;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->isOmadmWapPush(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgettrCounter()Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    sget-object v0, Lcom/mediatek/omadm/OmadmServiceImpl;->trCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 123
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    .line 1020
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/mediatek/omadm/OmadmServiceImpl;->trCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 444
    invoke-direct {p0}, Lcom/mediatek/common/omadm/IOmadmManager$Stub;-><init>()V

    .line 198
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mLock:Ljava/lang/Object;

    .line 199
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mAdNetLock:Ljava/lang/Object;

    .line 201
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mHandler:Landroid/os/Handler;

    .line 202
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    .line 203
    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

    .line 204
    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaManager:Lcom/mediatek/omadm/FotaNetworkManager;

    .line 205
    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaApn:Lcom/mediatek/omadm/FotaApnSettings;

    .line 207
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNetId:I

    .line 208
    iput v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFactoyMode:I

    .line 407
    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    .line 408
    new-instance v0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmProxyDeathRecipient;

    invoke-direct {v0, p0}, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmProxyDeathRecipient;-><init>(Lcom/mediatek/omadm/OmadmServiceImpl;)V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxyDeathRecipient:Lcom/mediatek/omadm/OmadmServiceImpl$OmadmProxyDeathRecipient;

    .line 409
    new-instance v0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;

    invoke-direct {v0, p0}, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;-><init>(Lcom/mediatek/omadm/OmadmServiceImpl;)V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmIndication:Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;

    .line 452
    new-instance v0, Lcom/mediatek/omadm/OmadmServiceImpl$1;

    invoke-direct {v0, p0}, Lcom/mediatek/omadm/OmadmServiceImpl$1;-><init>(Lcom/mediatek/omadm/OmadmServiceImpl;)V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mEvHandlerReceiver:Landroid/content/BroadcastReceiver;

    .line 445
    const-string v0, "OmadmServiceImpl"

    const-string v1, "OmadmServiceImpl() ... constructor"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    iput-object p1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    .line 447
    new-instance v0, Lcom/mediatek/omadm/ImsConfigManager;

    invoke-direct {v0, p1}, Lcom/mediatek/omadm/ImsConfigManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    .line 449
    invoke-virtual {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->getOmadmProxy()Lvendor/mediatek/hardware/omadm/IOmadm;

    .line 450
    return-void
.end method

.method private isOmadmWapPush(Landroid/content/Intent;)Z
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 547
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v0, :cond_b

    const-string v0, "OmadmServiceImpl"

    const-string v1, "isOmadmPush()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    :cond_b
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v0

    .line 549
    .local v0, "type":Ljava/lang/String;
    const-string v1, "application/vnd.syncml.notification"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method private readFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p1, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 847
    const-string v0, ""

    .line 848
    .local v0, "data":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/vendor/verizon/dmclient/data"

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 850
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 851
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 852
    .local v2, "confVerFos":Ljava/io/FileInputStream;
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v3, v3

    .line 854
    .local v3, "dataLength":I
    if-lez v3, :cond_27

    .line 855
    new-array v4, v3, [B

    .line 856
    .local v4, "buffer":[B
    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5, v3}, Ljava/io/FileInputStream;->read([BII)I

    .line 857
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v4}, Ljava/lang/String;-><init>([B)V

    move-object v0, v5

    .line 859
    .end local v2    # "confVerFos":Ljava/io/FileInputStream;
    .end local v3    # "dataLength":I
    .end local v4    # "buffer":[B
    :cond_27
    goto :goto_49

    .line 861
    :cond_28
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 862
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "read attempt on file ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] failed... create new one"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "OmadmServiceImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    :goto_49
    return-object v0
.end method

.method private regNwkEventReceiver()V
    .registers 3

    .line 493
    invoke-direct {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->unregNwkEventReceiver()V

    .line 494
    new-instance v0, Lcom/mediatek/omadm/NetworkDetector;

    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/mediatek/omadm/NetworkDetector;-><init>(Landroid/content/Context;Lcom/mediatek/omadm/OmadmServiceImpl;)V

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

    .line 496
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

    if-eqz v0, :cond_18

    .line 497
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mediatek/omadm/NetworkDetector;->register(Landroid/content/Context;)V

    goto :goto_1f

    .line 499
    :cond_18
    const-string v0, "OmadmServiceImpl"

    const-string v1, "regNwkEventReceiver() cannot allocate NetworkDetector object"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    :goto_1f
    return-void
.end method

.method private setEventhndlIntentListeners()V
    .registers 9

    .line 511
    const-string v0, "setEventhndlIntentListeners"

    const-string v1, "OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 513
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v2, "android.provider.Telephony.WAP_PUSH_RECEIVED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 516
    :try_start_11
    const-string v2, "application/vnd.syncml.notification"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addDataType(Ljava/lang/String;)V
    :try_end_16
    .catch Landroid/content/IntentFilter$MalformedMimeTypeException; {:try_start_11 .. :try_end_16} :catch_17

    .line 519
    goto :goto_1d

    .line 517
    :catch_17
    move-exception v2

    .line 518
    .local v2, "e":Landroid/content/IntentFilter$MalformedMimeTypeException;
    const-string v3, "Malformed SUPL init mime type"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    .end local v2    # "e":Landroid/content/IntentFilter$MalformedMimeTypeException;
    :goto_1d
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mEvHandlerReceiver:Landroid/content/BroadcastReceiver;

    iget-object v6, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mHandler:Landroid/os/Handler;

    const/4 v7, 0x4

    const/4 v5, 0x0

    move-object v4, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 523
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    move-object v0, v1

    .line 524
    const-string v1, "android.intent.action.DATA_SMS_RECEIVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 525
    const-string v1, "sms"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 526
    const-string v1, "localhost"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Landroid/content/IntentFilter;->addDataAuthority(Ljava/lang/String;Ljava/lang/String;)V

    .line 527
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mEvHandlerReceiver:Landroid/content/BroadcastReceiver;

    iget-object v6, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mHandler:Landroid/os/Handler;

    move-object v4, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 530
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    move-object v0, v1

    .line 531
    const-string v1, "android.provider.Telephony.SMS_RECEIVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 532
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mEvHandlerReceiver:Landroid/content/BroadcastReceiver;

    iget-object v6, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mHandler:Landroid/os/Handler;

    move-object v4, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 535
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    move-object v0, v1

    .line 536
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 537
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mEvHandlerReceiver:Landroid/content/BroadcastReceiver;

    iget-object v6, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mHandler:Landroid/os/Handler;

    move-object v4, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 540
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    move-object v0, v1

    .line 541
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 542
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mEvHandlerReceiver:Landroid/content/BroadcastReceiver;

    iget-object v6, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mHandler:Landroid/os/Handler;

    move-object v4, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 544
    return-void
.end method

.method private unregNwkEventReceiver()V
    .registers 3

    .line 504
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

    if-eqz v0, :cond_e

    .line 505
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mediatek/omadm/NetworkDetector;->unregister(Landroid/content/Context;)V

    .line 506
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mNwDetector:Lcom/mediatek/omadm/NetworkDetector;

    .line 508
    :cond_e
    return-void
.end method

.method private writeToFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 868
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/data/vendor/verizon/dmclient/data"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    .line 870
    .local v0, "fileOutputStream":Ljava/io/FileOutputStream;
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 871
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 872
    return-void
.end method


# virtual methods
.method public checkApnRestore(ILjava/lang/String;)V
    .registers 9
    .param p1, "apnCls"    # I
    .param p2, "data"    # Ljava/lang/String;

    .line 939
    const-string v0, ""

    if-eq p2, v0, :cond_76

    .line 940
    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 941
    .local v0, "field":[Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkApnRestore ... get and resotre config["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v4, v0, v3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " ,"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x2

    aget-object v5, v0, v4

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "OmadmServiceImpl"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 943
    aget-object v1, v0, v2

    invoke-virtual {p0, p1, v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ApnName(ILjava/lang/String;)I

    .line 944
    aget-object v1, v0, v3

    const-string v2, "3"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5a

    const/4 v1, 0x3

    goto :goto_67

    :cond_5a
    aget-object v1, v0, v3

    const-string v2, "2"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_66

    move v1, v4

    goto :goto_67

    :cond_66
    move v1, v3

    .line 945
    .local v1, "ipvX":I
    :goto_67
    invoke-virtual {p0, p1, v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ApnIpvX(II)I

    .line 946
    aget-object v2, v0, v4

    const-string v4, "0"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v3

    .line 947
    .local v2, "en":I
    invoke-virtual {p0, p1, v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->enable_Apn(II)I

    .line 949
    .end local v0    # "field":[Ljava/lang/String;
    .end local v1    # "ipvX":I
    .end local v2    # "en":I
    :cond_76
    return-void
.end method

.method public checkDataSms(Landroid/content/Intent;)V
    .registers 9
    .param p1, "intent"    # Landroid/content/Intent;

    .line 553
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    const-string v1, "OmadmServiceImpl"

    if-eqz v0, :cond_b

    const-string v0, "checkDataSms()"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    :cond_b
    :try_start_b
    invoke-static {p1}, Landroid/provider/Telephony$Sms$Intents;->getMessagesFromIntent(Landroid/content/Intent;)[Landroid/telephony/SmsMessage;

    move-result-object v0

    .line 556
    .local v0, "sms":[Landroid/telephony/SmsMessage;
    array-length v2, v0

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_3f

    aget-object v4, v0, v3

    .line 557
    .local v4, "msg":Landroid/telephony/SmsMessage;
    sget-boolean v5, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v5, :cond_33

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "message body "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    :cond_33
    iget-object v5, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    invoke-virtual {v4}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lvendor/mediatek/hardware/omadm/IOmadm;->SmsCancelSysUpdate(Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_3c} :catch_40

    .line 556
    .end local v4    # "msg":Landroid/telephony/SmsMessage;
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 562
    .end local v0    # "sms":[Landroid/telephony/SmsMessage;
    :cond_3f
    goto :goto_44

    .line 560
    :catch_40
    move-exception v0

    .line 561
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 563
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_44
    return-void
.end method

.method public checkOmadmWapPush(Landroid/content/Intent;)V
    .registers 9
    .param p1, "intent"    # Landroid/content/Intent;

    .line 566
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    const-string v1, "OmadmServiceImpl"

    if-eqz v0, :cond_b

    const-string v0, "checkOmadmWapPush()"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    :cond_b
    :try_start_b
    const-string v0, "data"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 569
    .local v0, "data":[B
    array-length v2, v0

    .line 570
    .local v2, "cnt":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_15
    if-ge v3, v2, :cond_3f

    .line 571
    aget-byte v4, v0, v3

    and-int/lit16 v4, v4, 0xff

    .line 572
    .local v4, "positive":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkOmadmWapPush: get content["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "]="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    nop

    .end local v4    # "positive":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 574
    .end local v3    # "i":I
    :cond_3f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkOmadmWapPush(): get WAP data len = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    const-string v3, "transactionId"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1, v3, v2, v0}, Lvendor/mediatek/hardware/omadm/IOmadm;->writeEvent(II[B)V
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_66} :catch_67

    .line 579
    .end local v0    # "data":[B
    .end local v2    # "cnt":I
    goto :goto_6b

    .line 577
    :catch_67
    move-exception v0

    .line 578
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 580
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_6b
    return-void
.end method

.method public enable_Apn(II)I
    .registers 6
    .param p1, "apnCls"    # I
    .param p2, "enable"    # I

    .line 928
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/mediatek/omadm/Apns;->enable(Landroid/content/Context;II)I

    move-result v0

    .line 933
    .local v0, "ret":I
    sget-boolean v1, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v1, :cond_2c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enable_Apn [ "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OmadmServiceImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    :cond_2c
    invoke-virtual {p0, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->storeApnConfig(I)V

    .line 935
    return v0
.end method

.method public enable_ImsSmsOverIp(I)I
    .registers 4
    .param p1, "enable"    # I

    .line 971
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v1, 0xe

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/omadm/ImsConfigManager;->setProvisionedIntValue(II)V

    .line 973
    const/4 v0, 0x0

    return v0
.end method

.method public getOmadmProxy()Lvendor/mediatek/hardware/omadm/IOmadm;
    .registers 6

    .line 412
    const-string v0, "/omadm"

    const-string v1, "@M_OmadmServiceImpl"

    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    if-eqz v2, :cond_b

    .line 413
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    return-object v0

    .line 416
    :cond_b
    const/4 v2, 0x0

    :try_start_c
    const-string v3, "IOmadm.getService"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lvendor/mediatek/hardware/omadm/IOmadm;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/os/ServiceManager;->isDeclared(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_30

    .line 418
    const-string v0, "IOmadm.getService failed, not exist!"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    return-object v2

    .line 421
    :cond_30
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lvendor/mediatek/hardware/omadm/IOmadm;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 422
    .local v0, "service":Landroid/os/IBinder;
    if-nez v0, :cond_4f

    .line 423
    const-string v3, "IOmadm.getService failed!"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    return-object v2

    .line 426
    :cond_4f
    invoke-static {v0}, Lvendor/mediatek/hardware/omadm/IOmadm$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/omadm/IOmadm;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    .line 427
    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    if-eqz v3, :cond_72

    .line 428
    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxyDeathRecipient:Lcom/mediatek/omadm/OmadmServiceImpl$OmadmProxyDeathRecipient;

    const/4 v4, 0x0

    invoke-interface {v0, v3, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 429
    const-string v3, "setResponseFunctions"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    iget-object v4, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmIndication:Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;

    invoke-interface {v3, v4}, Lvendor/mediatek/hardware/omadm/IOmadm;->setResponseFunctions(Lvendor/mediatek/hardware/omadm/IOmadmIndication;)V

    .line 431
    invoke-direct {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->setEventhndlIntentListeners()V

    .line 432
    invoke-direct {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->regNwkEventReceiver()V

    goto :goto_77

    .line 434
    :cond_72
    const-string v3, "getOmadmProxy: mImsaProxy == null"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_77} :catch_78
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_77} :catch_78

    .line 439
    .end local v0    # "service":Landroid/os/IBinder;
    :goto_77
    goto :goto_91

    .line 436
    :catch_78
    move-exception v0

    .line 437
    .local v0, "e":Ljava/lang/Exception;
    iput-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    .line 438
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mOmadmProxy getService/setResponseFunctions: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_91
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    return-object v0
.end method

.method public get_ApnId(I)I
    .registers 5
    .param p1, "apnCls"    # I

    .line 904
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/mediatek/omadm/Apns;->getId(Landroid/content/Context;I)I

    move-result v0

    .line 905
    .local v0, "id":I
    sget-boolean v1, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v1, :cond_2c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get_ApnId["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OmadmServiceImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    :cond_2c
    return v0
.end method

.method public get_ApnIpvX(I)I
    .registers 6
    .param p1, "apnCls"    # I

    .line 894
    const-string v0, "OmadmServiceImpl"

    :try_start_2
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/mediatek/omadm/Apns;->getIpVersions(Landroid/content/Context;I)I

    move-result v1

    .line 895
    .local v1, "mask":I
    sget-boolean v2, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v2, :cond_2c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get_ApnIpvX["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2c} :catch_2d

    .line 896
    :cond_2c
    return v1

    .line 897
    .end local v1    # "mask":I
    :catch_2d
    move-exception v1

    .line 898
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "get_ApnIpvX cannot get valid info"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 899
    const/4 v0, -0x1

    return v0
.end method

.method public get_ApnName(I)Ljava/lang/String;
    .registers 6
    .param p1, "apnCls"    # I

    .line 876
    const-string v0, "OmadmServiceImpl"

    :try_start_2
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/mediatek/omadm/Apns;->getName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 877
    .local v1, "apnName":Ljava/lang/String;
    sget-boolean v2, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v2, :cond_2c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get_ApnName["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2c} :catch_2d

    .line 878
    :cond_2c
    return-object v1

    .line 879
    .end local v1    # "apnName":Ljava/lang/String;
    :catch_2d
    move-exception v1

    .line 880
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "get_ApnName cannot get valid info"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 881
    const-string v0, ""

    return-object v0
.end method

.method public get_Date()Ljava/lang/String;
    .registers 6

    .line 699
    sget-wide v0, Landroid/os/Build;->TIME:J

    .line 700
    .local v0, "sec":J
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 701
    .local v2, "date":Ljava/util/Date;
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "MM:dd:yyyy"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 702
    .local v3, "sdf":Ljava/text/SimpleDateFormat;
    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 703
    .local v4, "dateString":Ljava/lang/String;
    return-object v4
.end method

.method public get_DeviceId()Ljava/lang/String;
    .registers 5

    .line 583
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    .line 584
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 585
    .local v0, "manager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 587
    .local v1, "str":Ljava/lang/String;
    if-eqz v1, :cond_11

    .line 588
    return-object v1

    .line 590
    :cond_11
    const-string v2, "OmadmServiceImpl"

    const-string v3, "TelephonyManageris not ready"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    const-string v2, ""

    return-object v2
.end method

.method public get_DeviceOEM()Ljava/lang/String;
    .registers 5

    .line 640
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 641
    .local v0, "man":Ljava/lang/String;
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 643
    .local v1, "model":Ljava/lang/String;
    const-string v2, "OmadmServiceImpl"

    const-string v3, "manufactureris not identified"

    if-nez v1, :cond_16

    if-eqz v0, :cond_d

    goto :goto_16

    .line 644
    :cond_d
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 645
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 648
    :cond_16
    :goto_16
    if-eqz v0, :cond_23

    .line 649
    if-eqz v1, :cond_22

    .line 650
    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 651
    return-object v1

    .line 653
    :cond_21
    return-object v0

    .line 656
    :cond_22
    return-object v0

    .line 659
    :cond_23
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 660
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public get_Dmversion()Ljava/lang/String;
    .registers 2

    .line 609
    const-string v0, "1.2"

    return-object v0
.end method

.method public get_Ext()Ljava/lang/String;
    .registers 2

    .line 636
    const-string v0, "./DevInfo/Ext/ConfigurationVer"

    return-object v0
.end method

.method public get_FWV()Ljava/lang/String;
    .registers 5

    .line 666
    const-string v0, ""

    .line 668
    .local v0, "ver":Ljava/lang/String;
    :try_start_2
    const-string v1, "/last_update_firmware_version"

    invoke-direct {p0, v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_8} :catch_a

    move-object v0, v1

    .line 671
    goto :goto_14

    .line 669
    :catch_a
    move-exception v1

    .line 670
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "OmadmServiceImpl"

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    .end local v1    # "e":Ljava/io/IOException;
    :goto_14
    const-string v1, ""

    if-ne v0, v1, :cond_19

    .line 673
    return-object v1

    .line 675
    :cond_19
    return-object v0
.end method

.method public get_HWV()Ljava/lang/String;
    .registers 3

    .line 687
    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    .line 688
    .local v0, "ver":Ljava/lang/String;
    const-string v1, ""

    if-ne v0, v1, :cond_9

    .line 689
    const-string v1, "n/a"

    return-object v1

    .line 691
    :cond_9
    return-object v0
.end method

.method public get_HostDateStamp()Ljava/lang/String;
    .registers 7

    .line 798
    const/4 v0, 0x0

    .line 800
    .local v0, "type":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    .line 801
    sget-wide v1, Landroid/os/Build;->TIME:J

    .line 802
    .local v1, "sec":J
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 803
    .local v3, "time":Ljava/util/Date;
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "dd:MM:yyyy hh:mm:ss"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 804
    .local v4, "sdf":Ljava/text/SimpleDateFormat;
    invoke-virtual {v4, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    .line 805
    .local v5, "timeString":Ljava/lang/String;
    return-object v5

    .line 807
    .end local v1    # "sec":J
    .end local v3    # "time":Ljava/util/Date;
    .end local v4    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v5    # "timeString":Ljava/lang/String;
    :cond_17
    const-string v1, "OmadmServiceImpl"

    const-string v2, "Host device operation Operation not supported"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    const-string v1, "n/a"

    return-object v1
.end method

.method public get_HostDeviceManu()Ljava/lang/String;
    .registers 7

    .line 715
    const/4 v0, 0x0

    .line 717
    .local v0, "type":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    .line 718
    invoke-virtual {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_DeviceOEM()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 719
    :cond_9
    const/4 v1, 0x2

    const-string v2, "OmadmServiceImpl"

    if-ne v0, v1, :cond_45

    .line 720
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    const-string v3, "usb"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbManager;

    .line 721
    .local v1, "mngr":Landroid/hardware/usb/UsbManager;
    invoke-virtual {v1}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v3

    .line 723
    .local v3, "devices":I
    if-eqz v3, :cond_38

    .line 727
    invoke-virtual {v1}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v2

    .line 728
    .local v2, "dev":[Ljava/lang/Object;
    const/4 v4, 0x0

    aget-object v4, v2, v4

    check-cast v4, Landroid/hardware/usb/UsbDevice;

    .line 729
    .local v4, "usbDevice":Landroid/hardware/usb/UsbDevice;
    invoke-virtual {v4}, Landroid/hardware/usb/UsbDevice;->getManufacturerName()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 724
    .end local v2    # "dev":[Ljava/lang/Object;
    .end local v4    # "usbDevice":Landroid/hardware/usb/UsbDevice;
    :cond_38
    const-string v4, "no devices"

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v4, "Operation not supported"

    invoke-direct {v2, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 732
    .end local v1    # "mngr":Landroid/hardware/usb/UsbManager;
    .end local v3    # "devices":I
    :cond_45
    const-string v1, "Host device operation Operation not supported"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 733
    const-string v1, "n/a"

    return-object v1
.end method

.method public get_HostDeviceModel()Ljava/lang/String;
    .registers 7

    .line 738
    const/4 v0, 0x0

    .line 739
    .local v0, "type":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    .line 740
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v1

    .line 741
    :cond_7
    const/4 v1, 0x2

    const-string v2, "OmadmServiceImpl"

    if-ne v0, v1, :cond_43

    .line 742
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    const-string v3, "usb"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbManager;

    .line 743
    .local v1, "mngr":Landroid/hardware/usb/UsbManager;
    invoke-virtual {v1}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v3

    .line 745
    .local v3, "devices":I
    if-eqz v3, :cond_36

    .line 750
    invoke-virtual {v1}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v2

    .line 751
    .local v2, "device":[Ljava/lang/Object;
    const/4 v4, 0x0

    aget-object v4, v2, v4

    check-cast v4, Landroid/hardware/usb/UsbDevice;

    .line 752
    .local v4, "usbDevice":Landroid/hardware/usb/UsbDevice;
    invoke-virtual {v4}, Landroid/hardware/usb/UsbDevice;->getProductName()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 746
    .end local v2    # "device":[Ljava/lang/Object;
    .end local v4    # "usbDevice":Landroid/hardware/usb/UsbDevice;
    :cond_36
    const-string v4, "no devices"

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v4, "Operation not supported"

    invoke-direct {v2, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 755
    .end local v1    # "mngr":Landroid/hardware/usb/UsbManager;
    .end local v3    # "devices":I
    :cond_43
    const-string v1, "Host device operation Operation not supported"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    const-string v1, "n/a"

    return-object v1
.end method

.method public get_HostFWV()Ljava/lang/String;
    .registers 4

    .line 787
    const/4 v0, 0x0

    .line 789
    .local v0, "type":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    .line 790
    invoke-virtual {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_FWV()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 792
    :cond_9
    const-string v1, "OmadmServiceImpl"

    const-string v2, "Host device operation Operation not supported"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    const-string v1, "n/a"

    return-object v1
.end method

.method public get_HostHWV()Ljava/lang/String;
    .registers 5

    .line 762
    const/4 v0, 0x0

    .line 763
    .local v0, "type":I
    const-string v1, ""

    .line 765
    .local v1, "res":Ljava/lang/String;
    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    .line 766
    invoke-virtual {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HWV()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 768
    :cond_b
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Host device operation Operation not supported"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    const-string v2, "n/a"

    return-object v2
.end method

.method public get_HostID()Ljava/lang/String;
    .registers 4

    .line 813
    const/4 v0, 0x0

    .line 814
    .local v0, "type":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_22

    .line 815
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_DeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 817
    :cond_22
    const-string v1, "OmadmServiceImpl"

    const-string v2, "Host device operation Operation not supported"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 818
    const-string v1, "n/a"

    return-object v1
.end method

.method public get_HostSWV()Ljava/lang/String;
    .registers 5

    .line 775
    const/4 v0, 0x0

    .line 776
    .local v0, "type":I
    const-string v1, ""

    .line 777
    .local v1, "res":Ljava/lang/String;
    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    .line 778
    invoke-virtual {p0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_SWV()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 781
    :cond_b
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Host device operation Operation not supported"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    const-string v2, "n/a"

    return-object v2
.end method

.method public get_Iccid()Ljava/lang/String;
    .registers 7

    .line 617
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    .line 618
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 620
    .local v0, "mgr":Landroid/telephony/TelephonyManager;
    const/4 v1, 0x0

    .line 621
    .local v1, "ssn":Ljava/lang/String;
    const-string v2, "NULL"

    const-string v3, "OmadmServiceImpl"

    if-eqz v0, :cond_23

    .line 622
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_1d

    .line 623
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimSerialNumber()Ljava/lang/String;

    move-result-object v1

    .line 632
    return-object v1

    .line 625
    :cond_1d
    const-string v4, "Sim stateis not ready"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    return-object v2

    .line 629
    :cond_23
    const-string v4, "TelephonyManageris not ready"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    return-object v2
.end method

.method public get_ImsDomain()Ljava/lang/String;
    .registers 2

    .line 977
    const-string v0, "vzims.com"

    return-object v0
.end method

.method public get_ImsLvcState()I
    .registers 5

    .line 1096
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    const-string v1, "OmadmServiceImpl"

    if-eqz v0, :cond_b

    const-string v0, "getImsLvcState()"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1097
    :cond_b
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Lcom/mediatek/omadm/ImsConfigManager;->getProvisionedIntValue(I)I

    move-result v0

    .line 1099
    .local v0, "value":I
    sget-boolean v2, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v2, :cond_2d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getImsLvcState() = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    :cond_2d
    return v0
.end method

.method public get_ImsSmsFormat()I
    .registers 3

    .line 981
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/mediatek/omadm/ImsConfigManager;->getProvisionedIntValue(I)I

    move-result v0

    return v0
.end method

.method public get_ImsVlt()I
    .registers 5

    .line 1081
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    const-string v1, "OmadmServiceImpl"

    if-eqz v0, :cond_b

    const-string v0, "getImsVlt()"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1082
    :cond_b
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Lcom/mediatek/omadm/ImsConfigManager;->getProvisionedIntValue(I)I

    move-result v0

    .line 1084
    .local v0, "value":I
    sget-boolean v2, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v2, :cond_2d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getImsVlt() = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1085
    :cond_2d
    return v0
.end method

.method public get_ImsVwfState()I
    .registers 5

    .line 1111
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    const-string v1, "OmadmServiceImpl"

    if-eqz v0, :cond_b

    const-string v0, "getImsVwfState()"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1112
    :cond_b
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v2, 0x1b

    invoke-virtual {v0, v2}, Lcom/mediatek/omadm/ImsConfigManager;->getProvisionedIntValue(I)I

    move-result v0

    .line 1114
    .local v0, "value":I
    sget-boolean v2, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v2, :cond_2d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getImsVwfState() = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1115
    :cond_2d
    if-nez v0, :cond_31

    .line 1116
    const/4 v0, 0x1

    goto :goto_32

    .line 1118
    :cond_31
    const/4 v0, 0x0

    .line 1120
    :goto_32
    return v0
.end method

.method public get_Language()Ljava/lang/String;
    .registers 2

    .line 613
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public get_Manufacturer()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 596
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 597
    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 598
    .local v0, "manufacturer":Ljava/lang/String;
    return-object v0
.end method

.method public get_Model()Ljava/lang/String;
    .registers 5

    .line 602
    const-string v0, "k71v1_64_bsp"

    const-string v1, "ro.vendor.product.model"

    invoke-static {v1, v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 603
    .local v0, "str":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Model prop =  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 604
    const-string v3, ""

    invoke-static {v1, v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "get str = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 603
    const-string v2, "OmadmServiceImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    return-object v0
.end method

.method public get_SWV()Ljava/lang/String;
    .registers 3

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " API:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " build: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 680
    .local v0, "ver":Ljava/lang/String;
    const-string v1, ""

    if-ne v0, v1, :cond_2e

    .line 681
    const-string v1, "n/a"

    return-object v1

    .line 683
    :cond_2e
    return-object v0
.end method

.method public get_Time()Ljava/lang/String;
    .registers 6

    .line 707
    sget-wide v0, Landroid/os/Build;->TIME:J

    .line 708
    .local v0, "sec":J
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 709
    .local v2, "time":Ljava/util/Date;
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "hh:mm"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 710
    .local v3, "sdf":Ljava/text/SimpleDateFormat;
    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 711
    .local v4, "timeString":Ljava/lang/String;
    return-object v4
.end method

.method public get_Type()Ljava/lang/String;
    .registers 4

    .line 824
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    .line 825
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 826
    .local v0, "mngr":Landroid/telephony/TelephonyManager;
    if-eqz v0, :cond_19

    .line 831
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v1

    if-nez v1, :cond_15

    .line 832
    const-string v1, "Feature Phone"

    .local v1, "result":Ljava/lang/String;
    goto :goto_17

    .line 834
    .end local v1    # "result":Ljava/lang/String;
    :cond_15
    const-string v1, "Smart Device"

    .line 837
    .restart local v1    # "result":Ljava/lang/String;
    :goto_17
    nop

    .line 838
    return-object v1

    .line 827
    .end local v1    # "result":Ljava/lang/String;
    :cond_19
    const-string v1, "OmadmServiceImpl"

    const-string v2, "TelephonyManageris not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public inputStream(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 6
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1149
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    const-string v1, "inputStream("

    const-string v2, "OmadmServiceImpl"

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    :cond_22
    invoke-static {p1}, Lcom/mediatek/omadm/FileUtils;->checkPathAllow(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 1155
    :try_start_28
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 1156
    .local v0, "is":Ljava/io/FileInputStream;
    invoke-static {v0}, Lcom/mediatek/omadm/FileUtils;->pipeTo(Ljava/io/InputStream;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_31
    .catch Ljava/io/FileNotFoundException; {:try_start_28 .. :try_end_31} :catch_39
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_31} :catch_32

    .line 1157
    .local v1, "pfd":Landroid/os/ParcelFileDescriptor;
    return-object v1

    .line 1161
    .end local v0    # "is":Ljava/io/FileInputStream;
    .end local v1    # "pfd":Landroid/os/ParcelFileDescriptor;
    :catch_32
    move-exception v0

    .line 1162
    .local v0, "excp":Ljava/io/IOException;
    const/16 v1, 0xd

    invoke-static {v1}, Lcom/mediatek/omadm/PalConstDefs;->throwEcxeption(I)V

    goto :goto_40

    .line 1158
    .end local v0    # "excp":Ljava/io/IOException;
    :catch_39
    move-exception v0

    .line 1159
    .local v0, "excp":Ljava/io/FileNotFoundException;
    const/16 v1, 0xb

    invoke-static {v1}, Lcom/mediatek/omadm/PalConstDefs;->throwEcxeption(I)V

    .line 1164
    .end local v0    # "excp":Ljava/io/FileNotFoundException;
    nop

    .line 1165
    :goto_40
    const/4 v0, 0x0

    return-object v0

    .line 1151
    :cond_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "): is not allowed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public is_ApnEnabled(I)I
    .registers 6
    .param p1, "apnCls"    # I

    .line 918
    const-string v0, "OmadmServiceImpl"

    :try_start_2
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/mediatek/omadm/Apns;->isEnabled(Landroid/content/Context;I)I

    move-result v1

    .line 919
    .local v1, "enabled":I
    sget-boolean v2, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v2, :cond_2c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "is_ApnEnabled [ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2c} :catch_2d

    .line 920
    :cond_2c
    return v1

    .line 921
    .end local v1    # "enabled":I
    :catch_2d
    move-exception v1

    .line 922
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "is_ApnEnabled cannot get valid info"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 923
    const/4 v0, -0x1

    return v0
.end method

.method public is_ImsSmsOverIpEnabled()I
    .registers 2

    .line 967
    const/4 v0, 0x1

    return v0
.end method

.method public notifyOmadmNetworkManager(IZ)V
    .registers 7
    .param p1, "netFeature"    # I
    .param p2, "enabled"    # Z

    .line 990
    const-string v0, "OmadmServiceImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyOmadmNetworkManager [ "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 992
    :try_start_25
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;
    :try_end_27
    .catchall {:try_start_25 .. :try_end_27} :catchall_4b

    if-eqz v1, :cond_49

    .line 994
    :try_start_29
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    if-eqz p2, :cond_2f

    const/4 v2, 0x1

    goto :goto_30

    :cond_2f
    const/4 v2, 0x0

    :goto_30
    invoke-interface {v1, p1, v2}, Lvendor/mediatek/hardware/omadm/IOmadm;->omadmNetManagerReply(II)V
    :try_end_33
    .catch Landroid/os/DeadObjectException; {:try_start_29 .. :try_end_33} :catch_3d
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_33} :catch_34
    .catchall {:try_start_29 .. :try_end_33} :catchall_4b

    .line 1000
    :goto_33
    goto :goto_49

    .line 998
    :catch_34
    move-exception v1

    .line 999
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_35
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Unexpected Exception "

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_49

    .line 995
    .end local v1    # "e":Landroid/os/RemoteException;
    :catch_3d
    move-exception v1

    .line 996
    .local v1, "e":Landroid/os/DeadObjectException;
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Binder died. Remove listener"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    .end local v1    # "e":Landroid/os/DeadObjectException;
    goto :goto_33

    .line 1002
    :cond_49
    :goto_49
    monitor-exit v0

    .line 1003
    return-void

    .line 1002
    :catchall_4b
    move-exception v1

    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_35 .. :try_end_4d} :catchall_4b

    throw v1
.end method

.method public omadmControllerDispachAdminNetStatus(II)V
    .registers 7
    .param p1, "status"    # I
    .param p2, "netId"    # I

    .line 1006
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1007
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_24

    if-eqz v1, :cond_22

    .line 1009
    :try_start_7
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    invoke-interface {v1, p1, p2}, Lvendor/mediatek/hardware/omadm/IOmadm;->omadmControllerDispachAdminNetStatus(II)V
    :try_end_c
    .catch Landroid/os/DeadObjectException; {:try_start_7 .. :try_end_c} :catch_16
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d
    .catchall {:try_start_7 .. :try_end_c} :catchall_24

    .line 1015
    :goto_c
    goto :goto_22

    .line 1013
    :catch_d
    move-exception v1

    .line 1014
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_e
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Unexpected Exception "

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_22

    .line 1010
    .end local v1    # "e":Landroid/os/RemoteException;
    :catch_16
    move-exception v1

    .line 1011
    .local v1, "e":Landroid/os/DeadObjectException;
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Binder died. Remove listener"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1012
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    .end local v1    # "e":Landroid/os/DeadObjectException;
    goto :goto_c

    .line 1017
    :cond_22
    :goto_22
    monitor-exit v0

    .line 1018
    return-void

    .line 1017
    :catchall_24
    move-exception v1

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_e .. :try_end_26} :catchall_24

    throw v1
.end method

.method public request_AdminNetwork(Z)I
    .registers 7
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1023
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mAdNetLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1024
    :try_start_3
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    .line 1025
    .local v1, "subID":I
    const/4 v2, -0x1

    if-ne v2, v1, :cond_26

    .line 1026
    const-string v2, "OmadmServiceImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Phone is not ready. Sub ID = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1027
    monitor-exit v0

    const/16 v0, 0xb

    return v0

    .line 1029
    :cond_26
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "airplane_mode_on"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_40

    .line 1031
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Unable to acquire Admin Network if Airplane mode ON"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1032
    const/4 v2, 0x2

    invoke-virtual {p0, v2, v4}, Lcom/mediatek/omadm/OmadmServiceImpl;->omadmControllerDispachAdminNetStatus(II)V

    .line 1034
    :cond_40
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaManager:Lcom/mediatek/omadm/FotaNetworkManager;

    if-nez v2, :cond_4d

    .line 1035
    new-instance v2, Lcom/mediatek/omadm/FotaNetworkManager;

    iget-object v3, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-direct {v2, p0, v3, v1}, Lcom/mediatek/omadm/FotaNetworkManager;-><init>(Lcom/mediatek/omadm/OmadmServiceImpl;Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaManager:Lcom/mediatek/omadm/FotaNetworkManager;

    .line 1037
    :cond_4d
    if-eqz p1, :cond_6c

    .line 1038
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    if-nez v2, :cond_5e

    .line 1039
    const-string v2, "OmadmServiceImpl"

    const-string v3, "No admin network listeners registred"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    monitor-exit v0

    const/16 v0, 0xa

    return v0

    .line 1042
    :cond_5e
    sget-object v2, Lcom/mediatek/omadm/OmadmServiceImpl;->trCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 1043
    new-instance v2, Lcom/mediatek/omadm/OmadmServiceImpl$2;

    invoke-direct {v2, p0, v1}, Lcom/mediatek/omadm/OmadmServiceImpl$2;-><init>(Lcom/mediatek/omadm/OmadmServiceImpl;I)V

    .line 1068
    invoke-virtual {v2}, Lcom/mediatek/omadm/OmadmServiceImpl$2;->start()V

    goto :goto_81

    .line 1070
    :cond_6c
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaManager:Lcom/mediatek/omadm/FotaNetworkManager;

    const-string v3, "OmadmServiceImpl"

    invoke-virtual {v2, v3}, Lcom/mediatek/omadm/FotaNetworkManager;->releaseNetwork(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_81

    .line 1071
    sget-object v2, Lcom/mediatek/omadm/OmadmServiceImpl;->trCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v4, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v2

    if-eqz v2, :cond_81

    .line 1072
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFotaManager:Lcom/mediatek/omadm/FotaNetworkManager;

    .line 1076
    :cond_81
    :goto_81
    monitor-exit v0

    return v4

    .line 1077
    .end local v1    # "subID":I
    :catchall_83
    move-exception v1

    monitor-exit v0
    :try_end_85
    .catchall {:try_start_3 .. :try_end_85} :catchall_83

    throw v1
.end method

.method public set_ApnIpvX(II)I
    .registers 6
    .param p1, "apnCls"    # I
    .param p2, "protocol"    # I

    .line 910
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/mediatek/omadm/Apns;->setIpVersions(Landroid/content/Context;II)I

    move-result v0

    .line 911
    .local v0, "rc":I
    sget-boolean v1, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v1, :cond_2c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "set_ApnIpvX["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OmadmServiceImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 912
    :cond_2c
    invoke-virtual {p0, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->storeApnConfig(I)V

    .line 913
    return v0
.end method

.method public set_ApnName(ILjava/lang/String;)I
    .registers 5
    .param p1, "apnCls"    # I
    .param p2, "apnName"    # Ljava/lang/String;

    .line 886
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v0, :cond_26

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set_ApnName["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 887
    :cond_26
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/mediatek/omadm/Apns;->setName(Landroid/content/Context;ILjava/lang/String;)I

    move-result v0

    .line 888
    .local v0, "ret":I
    invoke-virtual {p0, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->storeApnConfig(I)V

    .line 889
    return v0
.end method

.method public set_ImsLvcState(I)I
    .registers 4
    .param p1, "val"    # I

    .line 1104
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setImsLvcState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1105
    :cond_22
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v1, 0xb

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/omadm/ImsConfigManager;->setProvisionedIntValue(II)V

    .line 1107
    const/4 v0, 0x0

    return v0
.end method

.method public set_ImsSmsFormat(I)I
    .registers 4
    .param p1, "format"    # I

    .line 985
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v1, 0xd

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/omadm/ImsConfigManager;->setProvisionedIntValue(II)V

    .line 986
    const/4 v0, 0x0

    return v0
.end method

.method public set_ImsVlt(I)I
    .registers 4
    .param p1, "value"    # I

    .line 1089
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setImsVlt("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1090
    :cond_22
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v1, 0xa

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/omadm/ImsConfigManager;->setProvisionedIntValue(II)V

    .line 1092
    const/4 v0, 0x0

    return v0
.end method

.method public set_ImsVwfState(I)I
    .registers 4
    .param p1, "val"    # I

    .line 1124
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setImsVwfState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1125
    :cond_22
    if-eqz p1, :cond_26

    .line 1126
    const/4 p1, 0x0

    goto :goto_27

    .line 1128
    :cond_26
    const/4 p1, 0x1

    .line 1130
    :goto_27
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mImsConfigManager:Lcom/mediatek/omadm/ImsConfigManager;

    const/16 v1, 0x1b

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/omadm/ImsConfigManager;->setProvisionedIntValue(II)V

    .line 1132
    const/4 v0, 0x0

    return v0
.end method

.method public set_IsFactory(I)I
    .registers 4
    .param p1, "val"    # I

    .line 1136
    sget-boolean v0, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set_IsFactory("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1137
    :cond_22
    iput p1, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mFactoyMode:I

    .line 1138
    const/4 v0, 0x0

    return v0
.end method

.method public storeApnConfig(I)V
    .registers 8
    .param p1, "idex"    # I

    .line 952
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/apn_cfg_idx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 953
    .local v0, "fileName":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ApnName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 954
    invoke-virtual {p0, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ApnIpvX(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->is_ApnEnabled(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 955
    .local v1, "Config":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "storeApnConfig: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "OmadmServiceImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    :try_start_64
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 958
    .local v2, "data":[B
    array-length v4, v2

    .line 959
    .local v4, "cnt":I
    iget-object v5, p0, Lcom/mediatek/omadm/OmadmServiceImpl;->mOmadmProxy:Lvendor/mediatek/hardware/omadm/IOmadm;

    invoke-interface {v5, v2}, Lvendor/mediatek/hardware/omadm/IOmadm;->writeBytes([B)V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_6e} :catch_6f

    .line 962
    .end local v2    # "data":[B
    .end local v4    # "cnt":I
    goto :goto_77

    .line 960
    :catch_6f
    move-exception v2

    .line 961
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_77
    return-void
.end method

.method public support_lrgobj_get()Ljava/lang/String;
    .registers 2

    .line 695
    const-string v0, "false"

    return-object v0
.end method
