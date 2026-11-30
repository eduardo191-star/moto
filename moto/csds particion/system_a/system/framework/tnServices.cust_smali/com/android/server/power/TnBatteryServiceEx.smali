.class public final Lcom/android/server/power/TnBatteryServiceEx;
.super Ljava/lang/Object;
.source "TnBatteryServiceEx.java"

# interfaces
.implements Lcom/android/server/power/ITnBatteryServiceEx;


# static fields
.field private static final DEBUG:Z

.field private static final NV_PRODUCT_I:I = 0x400

.field private static final PRODUCT_ADDRESS_FILENAME:Ljava/lang/String; = "/mnt/vendor/nvdata/APCFG/APRDEB/PRODUCT_INFO"

.field private static final TAG:Ljava/lang/String; = "TnBatteryServiceEx"


# instance fields
.field public mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field public mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

.field private final mInner:Lcom/android/server/power/ITnBatteryManagerInner;

.field private final mLock:Ljava/lang/Object;

.field private final stringNA:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 57
    const-string v0, "persist.jdf.battery.batterservice"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    or-int/2addr v0, v1

    sput-boolean v0, Lcom/android/server/power/TnBatteryServiceEx;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/server/power/ITnBatteryManagerInner;)V
    .registers 3
    .param p1, "inner"    # Lcom/android/server/power/ITnBatteryManagerInner;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mLock:Ljava/lang/Object;

    .line 71
    const-string v0, "N/A"

    iput-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->stringNA:Ljava/lang/String;

    .line 74
    iput-object p1, p0, Lcom/android/server/power/TnBatteryServiceEx;->mInner:Lcom/android/server/power/ITnBatteryManagerInner;

    .line 75
    return-void
.end method

.method private GetAndroidVer()I
    .registers 3

    .line 334
    const-string v0, "ro.build.version.release"

    const/16 v1, 0xf

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private getCurrDate()Ljava/lang/String;
    .registers 3

    .line 385
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 387
    .local v0, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getDate(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "date"    # Ljava/lang/String;

    .line 338
    const-string v0, "0+$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "N/A"

    if-nez v0, :cond_39

    .line 339
    const-string v0, "\\d+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 340
    invoke-static {p1}, Lcom/android/server/power/TnBatteryServiceEx;->hexString2String(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 341
    .local v0, "data_result":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "data_result = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TnBatteryServiceEx"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_37

    .line 343
    return-object v1

    .line 345
    :cond_37
    return-object v0

    .line 347
    .end local v0    # "data_result":Ljava/lang/String;
    :cond_38
    return-object v1

    .line 350
    :cond_39
    return-object v1
.end method

.method public static hexString2String(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "hexString"    # Ljava/lang/String;

    .line 355
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    .line 356
    .local v0, "bytes":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    array-length v2, v0

    if-ge v1, v2, :cond_20

    .line 357
    mul-int/lit8 v2, v1, 0x2

    .line 358
    .local v2, "index":I
    add-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 359
    .local v3, "decimal":I
    int-to-byte v4, v3

    aput-byte v4, v0, v1

    .line 356
    .end local v2    # "index":I
    .end local v3    # "decimal":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 361
    .end local v1    # "i":I
    :cond_20
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 362
    .local v1, "result":Ljava/lang/String;
    return-object v1
.end method

.method private hexStringToBytes(Ljava/lang/String;)[B
    .registers 7
    .param p1, "hexString"    # Ljava/lang/String;

    .line 366
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    .line 367
    .local v0, "destBytes":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_32

    .line 368
    mul-int/lit8 v2, v1, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v2

    shl-int/lit8 v2, v2, 0x4

    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x1

    .line 369
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v3

    add-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 367
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 371
    .end local v1    # "i":I
    :cond_32
    return-object v0
.end method

.method private readProductInfo(II)Ljava/lang/String;
    .registers 8
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 148
    :try_start_0
    invoke-virtual {p0}, Lcom/android/server/power/TnBatteryServiceEx;->initNvramHalService()V

    .line 150
    iget-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_5f

    const/16 v1, 0x400

    const-string v2, "/mnt/vendor/nvdata/APCFG/APRDEB/PRODUCT_INFO"

    const-string v3, "TnBatteryServiceEx"

    if-eqz v0, :cond_14

    .line 151
    :try_start_d
    iget-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    invoke-interface {v0, v2, v1}, Lvendor/mediatek/hardware/nvram/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .local v0, "productString":Ljava/lang/String;
    goto :goto_26

    .line 152
    .end local v0    # "productString":Ljava/lang/String;
    :cond_14
    iget-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    if-eqz v0, :cond_1f

    .line 153
    iget-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    invoke-interface {v0, v2, v1}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "productString":Ljava/lang/String;
    goto :goto_26

    .line 155
    .end local v0    # "productString":Ljava/lang/String;
    :cond_1f
    const-string v0, "get nvram service fail"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    const-string v0, ""

    .line 159
    .restart local v0    # "productString":Ljava/lang/String;
    :goto_26
    sget-boolean v1, Lcom/android/server/power/TnBatteryServiceEx;->DEBUG:Z

    if-eqz v1, :cond_40

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lotx readProductInfo() productString:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    :cond_40
    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 163
    .local v1, "mfg_data":Ljava/lang/String;
    sget-boolean v2, Lcom/android/server/power/TnBatteryServiceEx;->DEBUG:Z

    if-eqz v2, :cond_5e

    .line 164
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "lotx readProductInfo() mfg_data:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_5e} :catch_5f

    .line 166
    :cond_5e
    return-object v1

    .line 167
    .end local v0    # "productString":Ljava/lang/String;
    .end local v1    # "mfg_data":Ljava/lang/String;
    :catch_5f
    move-exception v0

    .line 168
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 169
    const-string v1, "N/A"

    return-object v1
.end method

.method public static stringToHexString(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "s"    # Ljava/lang/String;

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 377
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 378
    .local v1, "chars":[C
    array-length v2, v1

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_1f

    aget-char v4, v1, v3

    .line 379
    .local v4, "c":C
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    .end local v4    # "c":C
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 381
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public init(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 79
    iput-object p1, p0, Lcom/android/server/power/TnBatteryServiceEx;->mContext:Landroid/content/Context;

    .line 80
    iput-object p2, p0, Lcom/android/server/power/TnBatteryServiceEx;->mHandler:Landroid/os/Handler;

    .line 81
    return-void
.end method

.method public initNvramHalService()V
    .registers 6

    .line 305
    const-string v0, "/default"

    invoke-direct {p0}, Lcom/android/server/power/TnBatteryServiceEx;->GetAndroidVer()I

    move-result v1

    const-string v2, "TnBatteryServiceEx"

    const/16 v3, 0xf

    if-ne v1, v3, :cond_53

    .line 307
    :try_start_c
    iget-object v1, p0, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    if-nez v1, :cond_52

    .line 308
    const-string v1, "Try to get INvram AIDL service"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lvendor/mediatek/hardware/nvram/INvram;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 310
    .local v1, "aidlName":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lvendor/mediatek/hardware/nvram/INvram;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Binder;->allowBlocking(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v0

    .line 312
    .local v0, "binder":Landroid/os/IBinder;
    if-eqz v0, :cond_52

    .line 313
    invoke-static {v0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/nvram/INvram;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;
    :try_end_4b
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_4b} :catch_4c

    goto :goto_52

    .line 316
    .end local v0    # "binder":Landroid/os/IBinder;
    .end local v1    # "aidlName":Ljava/lang/String;
    :catch_4c
    move-exception v0

    .line 317
    .local v0, "e":Ljava/lang/SecurityException;
    const-string v1, "Exception happened when get INvram AIDL service"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_52
    :goto_52
    goto :goto_72

    .line 319
    :cond_53
    invoke-direct {p0}, Lcom/android/server/power/TnBatteryServiceEx;->GetAndroidVer()I

    move-result v0

    if-ge v0, v3, :cond_72

    .line 320
    iget-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    if-nez v0, :cond_72

    .line 321
    iget-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    if-nez v0, :cond_72

    .line 322
    const-string v0, "Try to get INvram HIDL service"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    const/4 v0, 0x1

    :try_start_67
    invoke-static {v0}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->getService(Z)Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;
    :try_end_6d
    .catch Landroid/os/RemoteException; {:try_start_67 .. :try_end_6d} :catch_6e

    .line 327
    goto :goto_72

    .line 325
    :catch_6e
    move-exception v0

    .line 326
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 331
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_72
    :goto_72
    return-void
.end method

.method public isLotxTimeSet()Z
    .registers 7

    .line 89
    invoke-virtual {p0}, Lcom/android/server/power/TnBatteryServiceEx;->readLotxTime()Ljava/lang/String;

    move-result-object v0

    .line 90
    .local v0, "time":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/server/power/TnBatteryServiceEx;->readLotxTag()Ljava/lang/String;

    move-result-object v1

    .line 92
    .local v1, "tag":Ljava/lang/String;
    sget-boolean v2, Lcom/android/server/power/TnBatteryServiceEx;->DEBUG:Z

    if-eqz v2, :cond_3a

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isLotxTimeSet() time:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TnBatteryServiceEx"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isLotxTimeSet() tag:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    :cond_3a
    const/4 v2, 0x0

    const-string v3, "null"

    const-string v4, "persist.sys.battery.date"

    if-eqz v0, :cond_88

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_88

    const-string v5, "N/A"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_50

    goto :goto_88

    .line 102
    :cond_50
    if-eqz v1, :cond_84

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_84

    const-string v5, "01"

    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_61

    goto :goto_84

    .line 107
    :cond_61
    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 108
    .local v2, "date":Ljava/lang/String;
    if-eqz v2, :cond_7f

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7f

    const-string v3, "NULL"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7f

    const-string v3, "UNKNOWN"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_82

    .line 109
    :cond_7f
    invoke-static {v4, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    :cond_82
    const/4 v3, 0x1

    return v3

    .line 103
    .end local v2    # "date":Ljava/lang/String;
    :cond_84
    :goto_84
    invoke-static {v4, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    return v2

    .line 98
    :cond_88
    :goto_88
    invoke-static {v4, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    return v2
.end method

.method public isNetworkAvailable(Landroid/content/Context;)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 391
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 392
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 393
    .local v1, "ai":Landroid/net/NetworkInfo;
    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_16

    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    return v2
.end method

.method public readLotxTag()Ljava/lang/String;
    .registers 3

    .line 120
    const/16 v0, 0x4c0

    const/16 v1, 0x4c2

    invoke-direct {p0, v0, v1}, Lcom/android/server/power/TnBatteryServiceEx;->readProductInfo(II)Ljava/lang/String;

    move-result-object v0

    .line 121
    .local v0, "tag":Ljava/lang/String;
    return-object v0
.end method

.method public readLotxTime()Ljava/lang/String;
    .registers 3

    .line 115
    const/16 v0, 0x4ac

    const/16 v1, 0x4bc

    invoke-direct {p0, v0, v1}, Lcom/android/server/power/TnBatteryServiceEx;->readProductInfo(II)Ljava/lang/String;

    move-result-object v0

    .line 116
    .local v0, "date":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/android/server/power/TnBatteryServiceEx;->getDate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public reset1UD()Z
    .registers 4

    .line 141
    const/16 v0, 0x4ac

    const/16 v1, 0x4bc

    invoke-virtual {p0, v0, v1}, Lcom/android/server/power/TnBatteryServiceEx;->resetProductInfo(II)Z

    move-result v0

    .line 142
    .local v0, "dateReset":Z
    const/16 v1, 0x4c0

    const/16 v2, 0x4c2

    invoke-virtual {p0, v1, v2}, Lcom/android/server/power/TnBatteryServiceEx;->resetProductInfo(II)Z

    move-result v1

    .line 143
    .local v1, "tagReset":Z
    if-eqz v0, :cond_16

    if-eqz v1, :cond_16

    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    return v2
.end method

.method public resetProductInfo(II)Z
    .registers 19
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 246
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    const/4 v4, 0x0

    :try_start_7
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/power/TnBatteryServiceEx;->initNvramHalService()V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_a} :catch_11a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_a} :catch_114

    .line 248
    :try_start_a
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_c} :catch_111
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_c} :catch_114

    const/16 v5, 0x400

    const-string v6, "/mnt/vendor/nvdata/APCFG/APRDEB/PRODUCT_INFO"

    const-string v7, "TnBatteryServiceEx"

    if-eqz v0, :cond_1b

    .line 249
    :try_start_14
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    invoke-interface {v0, v6, v5}, Lvendor/mediatek/hardware/nvram/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_11a
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1a} :catch_114

    .local v0, "productString":Ljava/lang/String;
    goto :goto_2d

    .line 250
    .end local v0    # "productString":Ljava/lang/String;
    :cond_1b
    :try_start_1b
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1d} :catch_111
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1d} :catch_114

    if-eqz v0, :cond_26

    .line 251
    :try_start_1f
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    invoke-interface {v0, v6, v5}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_25} :catch_11a
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_25} :catch_114

    .restart local v0    # "productString":Ljava/lang/String;
    goto :goto_2d

    .line 253
    .end local v0    # "productString":Ljava/lang/String;
    :cond_26
    :try_start_26
    const-string v0, "get nvram service fail"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    const-string v0, ""

    .line 256
    .restart local v0    # "productString":Ljava/lang/String;
    :goto_2d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "productString = "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 258
    .local v5, "first_usage":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "first_usage  = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    sub-int v8, v3, v2

    .line 261
    .local v8, "length":I
    new-array v9, v8, [C

    .line 263
    .local v9, "chars":[C
    const/16 v10, 0x30

    invoke-static {v9, v10}, Ljava/util/Arrays;->fill([CC)V

    .line 264
    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v9}, Ljava/lang/String;-><init>([C)V

    .line 266
    .local v10, "first_usage_data":Ljava/lang/String;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "first_usage length = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " write_fisrt_usage_data = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    sub-int v12, v3, v2

    if-ne v11, v12, :cond_10e

    .line 268
    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 269
    .local v11, "forsub":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v0, v3, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .line 271
    .local v12, "backsub":Ljava/lang/String;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    move-object v0, v14

    .line 272
    invoke-direct {v1, v0}, Lcom/android/server/power/TnBatteryServiceEx;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v14

    .line 275
    .local v14, "testResult":[B
    iget-object v15, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    if-eqz v15, :cond_c9

    .line 276
    iget-object v15, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    array-length v4, v14

    invoke-interface {v15, v6, v4, v14}, Lvendor/mediatek/hardware/nvram/INvram;->writeFileByNamevec(Ljava/lang/String;I[B)B

    move-result v4

    .local v4, "flag":I
    goto :goto_f5

    .line 277
    .end local v4    # "flag":I
    :cond_c9
    iget-object v4, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    if-eqz v4, :cond_ef

    .line 278
    new-instance v4, Ljava/util/ArrayList;

    array-length v15, v14

    invoke-direct {v4, v15}, Ljava/util/ArrayList;-><init>(I)V

    .line 279
    .local v4, "dataArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_d4
    array-length v13, v14

    if-ge v15, v13, :cond_e3

    .line 280
    aget-byte v13, v14, v15

    invoke-static {v13}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v13

    invoke-virtual {v4, v15, v13}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 279
    add-int/lit8 v15, v15, 0x1

    goto :goto_d4

    .line 282
    .end local v15    # "i":I
    :cond_e3
    iget-object v13, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v15

    invoke-interface {v13, v6, v15, v4}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->writeFileByNamevec(Ljava/lang/String;ILjava/util/ArrayList;)B

    move-result v6

    move v4, v6

    .line 283
    .local v4, "flag":I
    goto :goto_f5

    .line 284
    .end local v4    # "flag":I
    :cond_ef
    const-string v4, "get NVram service fail !"

    invoke-static {v7, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    const/4 v4, 0x0

    .line 288
    .restart local v4    # "flag":I
    :goto_f5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[NV]: [writeFlagToNAV]: flag: "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_10b} :catch_111
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_10b} :catch_114

    .line 289
    nop

    .line 290
    const/4 v6, 0x1

    return v6

    .line 299
    .end local v0    # "productString":Ljava/lang/String;
    .end local v4    # "flag":I
    .end local v5    # "first_usage":Ljava/lang/String;
    .end local v8    # "length":I
    .end local v9    # "chars":[C
    .end local v10    # "first_usage_data":Ljava/lang/String;
    .end local v11    # "forsub":Ljava/lang/String;
    .end local v12    # "backsub":Ljava/lang/String;
    .end local v14    # "testResult":[B
    :cond_10e
    nop

    .line 300
    const/4 v0, 0x1

    return v0

    .line 293
    :catch_111
    move-exception v0

    const/4 v4, 0x0

    goto :goto_11b

    .line 296
    :catch_114
    move-exception v0

    .line 297
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 298
    const/4 v4, 0x0

    return v4

    .line 293
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_11a
    move-exception v0

    .line 294
    .local v0, "e":Landroid/os/RemoteException;
    :goto_11b
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 295
    return v4
.end method

.method public systemReady()V
    .registers 1

    .line 86
    return-void
.end method

.method public writeLotxTime()Z
    .registers 9

    .line 127
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 128
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 129
    const/16 v1, 0x4ac

    const/16 v2, 0x4bc

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lcom/android/server/power/TnBatteryServiceEx;->writeProductInfo(IIZ)Z

    move-result v1

    .line 132
    .local v1, "dateWrite":Z
    const/16 v2, 0x4c0

    const/16 v4, 0x4c2

    const/4 v5, 0x1

    invoke-virtual {p0, v2, v4, v5}, Lcom/android/server/power/TnBatteryServiceEx;->writeProductInfo(IIZ)Z

    move-result v2

    .line 134
    .local v2, "tagWrite":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "writeLotxTime() dateWrite:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "TnBatteryServiceEx"

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "writeLotxTime() tagWrite:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    if-eqz v1, :cond_52

    if-eqz v2, :cond_52

    move v3, v5

    :cond_52
    return v3
.end method

.method public writeProductInfo(IIZ)Z
    .registers 21
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "isTag"    # Z

    .line 175
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    const/4 v4, 0x0

    :try_start_7
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/power/TnBatteryServiceEx;->initNvramHalService()V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_a} :catch_16a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_a} :catch_164

    .line 177
    :try_start_a
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_c} :catch_161
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_c} :catch_164

    const/16 v5, 0x400

    const-string v6, "/mnt/vendor/nvdata/APCFG/APRDEB/PRODUCT_INFO"

    const-string v7, "TnBatteryServiceEx"

    if-eqz v0, :cond_1b

    .line 178
    :try_start_14
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    invoke-interface {v0, v6, v5}, Lvendor/mediatek/hardware/nvram/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_16a
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1a} :catch_164

    .local v0, "productString":Ljava/lang/String;
    goto :goto_2d

    .line 179
    .end local v0    # "productString":Ljava/lang/String;
    :cond_1b
    :try_start_1b
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1d} :catch_161
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1d} :catch_164

    if-eqz v0, :cond_26

    .line 180
    :try_start_1f
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    invoke-interface {v0, v6, v5}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_25} :catch_16a
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_25} :catch_164

    .restart local v0    # "productString":Ljava/lang/String;
    goto :goto_2d

    .line 182
    .end local v0    # "productString":Ljava/lang/String;
    :cond_26
    :try_start_26
    const-string v0, "get nvram service fail"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    const-string v0, ""

    .line 185
    .restart local v0    # "productString":Ljava/lang/String;
    :goto_2d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "productString = "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 187
    .local v5, "first_usage":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "first_usage = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    sub-int v8, v3, v2

    .line 190
    .local v8, "length":I
    new-array v9, v8, [C

    .line 191
    .local v9, "chars":[C
    const/16 v10, 0x30

    invoke-static {v9, v10}, Ljava/util/Arrays;->fill([CC)V

    .line 193
    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v9}, Ljava/lang/String;-><init>([C)V
    :try_end_6b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_6b} :catch_161
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_6b} :catch_164

    .line 194
    .local v10, "usageData":Ljava/lang/String;
    if-nez p3, :cond_7b

    .line 195
    :try_start_6d
    invoke-direct/range {p0 .. p0}, Lcom/android/server/power/TnBatteryServiceEx;->getCurrDate()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    move-object v10, v11

    .line 196
    const-string v11, "persist.sys.battery.date"

    invoke-static {v11, v10}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7b
    .catch Landroid/os/RemoteException; {:try_start_6d .. :try_end_7b} :catch_16a
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_7b} :catch_164

    .line 199
    :cond_7b
    :try_start_7b
    invoke-static {v10}, Lcom/android/server/power/TnBatteryServiceEx;->stringToHexString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 200
    .local v11, "hexUsageData":Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "lotx write length = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ",hexUsageData = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v7, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a3
    .catch Landroid/os/RemoteException; {:try_start_7b .. :try_end_a3} :catch_161
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_a3} :catch_164

    .line 201
    if-eqz p3, :cond_aa

    :try_start_a5
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12
    :try_end_a9
    .catch Landroid/os/RemoteException; {:try_start_a5 .. :try_end_a9} :catch_16a
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_a9} :catch_164

    goto :goto_ae

    :cond_aa
    :try_start_aa
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    .line 202
    .local v12, "dataLength":I
    :goto_ae
    sub-int v13, v3, v2

    if-ne v12, v13, :cond_15e

    .line 203
    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    .line 204
    .local v13, "forsub":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v15

    invoke-virtual {v0, v3, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    .line 206
    .local v15, "backsub":Ljava/lang/String;
    if-eqz p3, :cond_d7

    .line 207
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    goto :goto_ed

    .line 209
    :cond_d7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    .line 212
    :goto_ed
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "lotx write new productString = "

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    invoke-direct {v1, v0}, Lcom/android/server/power/TnBatteryServiceEx;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 215
    .local v4, "testResult":[B
    iget-object v14, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    if-eqz v14, :cond_115

    .line 216
    iget-object v14, v1, Lcom/android/server/power/TnBatteryServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    move-object/from16 v16, v0

    .end local v0    # "productString":Ljava/lang/String;
    .local v16, "productString":Ljava/lang/String;
    array-length v0, v4

    invoke-interface {v14, v6, v0, v4}, Lvendor/mediatek/hardware/nvram/INvram;->writeFileByNamevec(Ljava/lang/String;I[B)B

    move-result v0

    .local v0, "flag":I
    goto :goto_145

    .line 217
    .end local v16    # "productString":Ljava/lang/String;
    .local v0, "productString":Ljava/lang/String;
    :cond_115
    move-object/from16 v16, v0

    .end local v0    # "productString":Ljava/lang/String;
    .restart local v16    # "productString":Ljava/lang/String;
    iget-object v0, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    if-eqz v0, :cond_13f

    .line 218
    new-instance v0, Ljava/util/ArrayList;

    array-length v14, v4

    invoke-direct {v0, v14}, Ljava/util/ArrayList;-><init>(I)V

    .line 219
    .local v0, "dataArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_122
    array-length v2, v4

    if-ge v14, v2, :cond_133

    .line 220
    aget-byte v2, v4, v14

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v0, v14, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 219
    add-int/lit8 v14, v14, 0x1

    move/from16 v2, p1

    goto :goto_122

    .line 222
    .end local v14    # "i":I
    :cond_133
    iget-object v2, v1, Lcom/android/server/power/TnBatteryServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v14

    invoke-interface {v2, v6, v14, v0}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->writeFileByNamevec(Ljava/lang/String;ILjava/util/ArrayList;)B

    move-result v2

    move v0, v2

    .line 223
    .local v0, "flag":I
    goto :goto_145

    .line 224
    .end local v0    # "flag":I
    :cond_13f
    const-string v0, "get NVram service fail !"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    const/4 v0, 0x0

    .line 228
    .restart local v0    # "flag":I
    :goto_145
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[NV]: [writeFlagToNAV]: flag: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15b
    .catch Landroid/os/RemoteException; {:try_start_aa .. :try_end_15b} :catch_161
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_15b} :catch_164

    .line 229
    nop

    .line 230
    const/4 v2, 0x1

    return v2

    .line 239
    .end local v0    # "flag":I
    .end local v4    # "testResult":[B
    .end local v5    # "first_usage":Ljava/lang/String;
    .end local v8    # "length":I
    .end local v9    # "chars":[C
    .end local v10    # "usageData":Ljava/lang/String;
    .end local v11    # "hexUsageData":Ljava/lang/String;
    .end local v12    # "dataLength":I
    .end local v13    # "forsub":Ljava/lang/String;
    .end local v15    # "backsub":Ljava/lang/String;
    .end local v16    # "productString":Ljava/lang/String;
    :cond_15e
    nop

    .line 240
    const/4 v0, 0x1

    return v0

    .line 233
    :catch_161
    move-exception v0

    const/4 v2, 0x0

    goto :goto_16c

    .line 236
    :catch_164
    move-exception v0

    .line 237
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 238
    const/4 v2, 0x0

    return v2

    .line 233
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_16a
    move-exception v0

    move v2, v4

    .line 234
    .local v0, "e":Landroid/os/RemoteException;
    :goto_16c
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 235
    return v2
.end method
