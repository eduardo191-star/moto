.class public final Lcom/android/server/notification/TnNotificationManagerServiceEx;
.super Ljava/lang/Object;
.source "TnNotificationManagerServiceEx.java"

# interfaces
.implements Lcom/android/server/notification/ITnNotificationManagerServiceEx;


# static fields
.field public static final DEBUG:Z = true

.field private static final FTM_REPORT_LENGTH:I = 0x400

.field private static final FTM_REPORT_PATH:Ljava/lang/String; = "/mnt/vendor/nvdata/APCFG/APRDCL/FTM_report"

.field private static final IMPORTANT_ACTIVITIES:[Landroid/content/ComponentName;

.field private static final NVRAM_WRITE_SUCCESS:I = 0x0

.field public static final TAG:Ljava/lang/String; = "TnNotificationManagerServiceEx"

.field private static final TOOL_BOOT_ITEM_ID:I = 0x3e8

.field private static final TOOL_BOOT_ITEM_VALUE:I = 0x31

.field private static sDeviceProvisioned:Z


# instance fields
.field bootFlag:Z

.field private mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

.field private mAtm:Lcom/android/server/wm/ActivityTaskManagerInternal;

.field private mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

.field private mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

.field private mPowerManager:Landroid/os/PowerManager;

.field private final mShutdownDevice:Ljava/lang/Runnable;

.field private mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static bridge synthetic -$$Nest$mresetBootFlag(Lcom/android/server/notification/TnNotificationManagerServiceEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->resetBootFlag()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 43
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->sDeviceProvisioned:Z

    .line 64
    const/4 v1, 0x2

    new-array v1, v1, [Landroid/content/ComponentName;

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.motorola.ccc.ota.ui.BaseActivity"

    const-string v4, "com.motorola.ccc.ota"

    invoke-direct {v2, v4, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v0

    new-instance v0, Landroid/content/ComponentName;

    const-string v2, "com.motorola.ccc.ota.ui.VitalUpdateActivity"

    invoke-direct {v0, v4, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v0, v1, v2

    sput-object v1, Lcom/android/server/notification/TnNotificationManagerServiceEx;->IMPORTANT_ACTIVITIES:[Landroid/content/ComponentName;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/notification/ITnNotificationManagerInner;Landroid/content/Context;)V
    .registers 6
    .param p1, "nms"    # Lcom/android/server/notification/ITnNotificationManagerInner;
    .param p2, "context"    # Landroid/content/Context;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->bootFlag:Z

    .line 81
    new-instance v0, Lcom/android/server/notification/TnNotificationManagerServiceEx$1;

    invoke-direct {v0, p0}, Lcom/android/server/notification/TnNotificationManagerServiceEx$1;-><init>(Lcom/android/server/notification/TnNotificationManagerServiceEx;)V

    iput-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownDevice:Ljava/lang/Runnable;

    .line 70
    const-string v0, "power"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mPowerManager:Landroid/os/PowerManager;

    .line 71
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mPowerManager:Landroid/os/PowerManager;

    const/4 v1, 0x1

    const-string v2, "Provisioning.mShutdownWakeLock"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 73
    iput-object p1, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    .line 74
    const-class v0, Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/ActivityTaskManagerInternal;

    iput-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAtm:Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 77
    invoke-direct {p0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->initNvramHalService()V

    .line 79
    return-void
.end method

.method private hexStringToBytes(Ljava/lang/String;)[B
    .registers 7
    .param p1, "hexString"    # Ljava/lang/String;

    .line 220
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    .line 221
    .local v0, "destBytes":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_32

    .line 222
    mul-int/lit8 v2, v1, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v2

    shl-int/lit8 v2, v2, 0x4

    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x1

    .line 223
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v3

    add-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 221
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 225
    .end local v1    # "i":I
    :cond_32
    return-object v0
.end method

.method private initNvramHalService()V
    .registers 6

    .line 230
    const-string v0, "/default"

    const-string v1, "Try to get INvram AIDL service"

    const-string v2, "TnNotificationManagerServiceEx"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    :try_start_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lvendor/mediatek/hardware/nvram/INvram;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 233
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

    .line 235
    .local v0, "binder":Landroid/os/IBinder;
    if-eqz v0, :cond_44

    .line 236
    const-string v3, "binder != null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    invoke-static {v0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/nvram/INvram;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;
    :try_end_44
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_44} :catch_45

    .line 241
    .end local v0    # "binder":Landroid/os/IBinder;
    .end local v1    # "aidlName":Ljava/lang/String;
    :cond_44
    goto :goto_4b

    .line 239
    :catch_45
    move-exception v0

    .line 240
    .local v0, "e":Ljava/lang/SecurityException;
    const-string v1, "Exception happened when get INvram AIDL service"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    .end local v0    # "e":Ljava/lang/SecurityException;
    :goto_4b
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    if-nez v0, :cond_60

    .line 243
    const-string v0, "Try to get INvram HIDL service"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    :try_start_54
    invoke-static {}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->getService()Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_54 .. :try_end_5a} :catch_5b

    goto :goto_5f

    .line 246
    :catch_5b
    move-exception v0

    .line 247
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 248
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_5f
    goto :goto_65

    .line 250
    :cond_60
    const-string v0, "Success to get INvram AIDL service"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    :goto_65
    return-void
.end method

.method private isAutoShutdownDisabled(Landroid/content/Context;)Z
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 148
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SETUPWIZARD_SHUTDOWN:Z

    if-eqz v0, :cond_19

    sget-boolean v0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->sDeviceProvisioned:Z

    if-nez v0, :cond_19

    .line 150
    invoke-direct {p0, p1}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->isDeviceProvisioned(Landroid/content/Context;)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->sDeviceProvisioned:Z

    if-nez v0, :cond_19

    .line 151
    invoke-direct {p0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->isTopActivityImportant()Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 v0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 v0, 0x1

    .line 148
    :goto_1a
    return v0
.end method

.method private isBootFromTools([B)Z
    .registers 7
    .param p1, "buffArr"    # [B

    .line 310
    const/4 v0, 0x0

    const-string v1, "TnNotificationManagerServiceEx"

    if-eqz p1, :cond_2a

    array-length v2, p1

    if-nez v2, :cond_9

    goto :goto_2a

    .line 314
    :cond_9
    const/16 v2, 0x3e8

    aget-byte v2, p1, v2

    .line 315
    .local v2, "flag":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "flag"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    const/16 v1, 0x31

    if-ne v2, v1, :cond_29

    .line 317
    const/4 v0, 0x1

    return v0

    .line 319
    :cond_29
    return v0

    .line 311
    .end local v2    # "flag":I
    :cond_2a
    :goto_2a
    const-string v2, "buffArr null"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    return v0
.end method

.method private isDeviceProvisioned(Landroid/content/Context;)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 95
    const/4 v0, 0x0

    if-eqz p1, :cond_1d

    .line 96
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "device_provisioned"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_1b

    .line 97
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "user_setup_complete"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1d

    :cond_1b
    const/4 v0, 0x1

    goto :goto_1e

    :cond_1d
    nop

    .line 95
    :goto_1e
    return v0
.end method

.method private isTopActivityImportant()Z
    .registers 14

    .line 102
    const-string v0, "isTopActivityImportant(), begin"

    const-string v1, "TnNotificationManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAtm:Lcom/android/server/wm/ActivityTaskManagerInternal;

    const/4 v2, 0x0

    if-nez v0, :cond_12

    .line 104
    const-string v0, "isTopActivityImportant(), mAtm is null"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return v2

    .line 108
    :cond_12
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAtm:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->getTopVisibleActivities()Ljava/util/List;

    move-result-object v0

    .line 109
    .local v0, "topVisibleActivities":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wm/ActivityAssistInfo;>;"
    if-eqz v0, :cond_a4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_22

    goto/16 :goto_a4

    .line 114
    :cond_22
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wm/ActivityAssistInfo;

    .line 115
    .local v4, "activityAssistInfo":Lcom/android/server/wm/ActivityAssistInfo;
    if-nez v4, :cond_3a

    .line 116
    const-string v5, "isTopActivityImportant(), activityAssistInfo is null"

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    goto :goto_26

    .line 120
    :cond_3a
    invoke-virtual {v4}, Lcom/android/server/wm/ActivityAssistInfo;->getActivityToken()Landroid/os/IBinder;

    move-result-object v5

    .line 121
    .local v5, "activityToken":Landroid/os/IBinder;
    if-nez v5, :cond_46

    .line 122
    const-string v6, "isTopActivityImportant(), activityToken is null"

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    goto :goto_26

    .line 126
    :cond_46
    iget-object v6, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAtm:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v6, v5}, Lcom/android/server/wm/ActivityTaskManagerInternal;->getActivityName(Landroid/os/IBinder;)Landroid/content/ComponentName;

    move-result-object v6

    .line 127
    .local v6, "activityName":Landroid/content/ComponentName;
    if-nez v6, :cond_54

    .line 128
    const-string v7, "isTopActivityImportant(), activityName is null"

    invoke-static {v1, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    goto :goto_26

    .line 131
    :cond_54
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isTopActivityImportant(), activityName="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    sget-object v7, Lcom/android/server/notification/TnNotificationManagerServiceEx;->IMPORTANT_ACTIVITIES:[Landroid/content/ComponentName;

    array-length v8, v7

    move v9, v2

    :goto_6e
    if-ge v9, v8, :cond_9d

    aget-object v10, v7, v9

    .line 134
    .local v10, "importantActivity":Landroid/content/ComponentName;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "isTopActivityImportant(), compare="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-virtual {v10, v6}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_95

    .line 136
    const-string v2, "isTopActivityImportant(), equal"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    const/4 v1, 0x1

    return v1

    .line 139
    :cond_95
    const-string v11, "isTopActivityImportant(), not equal"

    invoke-static {v1, v11}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    .end local v10    # "importantActivity":Landroid/content/ComponentName;
    add-int/lit8 v9, v9, 0x1

    goto :goto_6e

    .line 141
    .end local v4    # "activityAssistInfo":Lcom/android/server/wm/ActivityAssistInfo;
    .end local v5    # "activityToken":Landroid/os/IBinder;
    .end local v6    # "activityName":Landroid/content/ComponentName;
    :cond_9d
    goto :goto_26

    .line 143
    :cond_9e
    const-string v3, "isTopActivityImportant(), end"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    return v2

    .line 110
    :cond_a4
    :goto_a4
    const-string v3, "isTopActivityImportant(), topVisibleActivities does not exist"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    return v2
.end method

.method private readBootFlagArray()[B
    .registers 7

    .line 257
    const-string v0, "TnNotificationManagerServiceEx"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "start readBootFlagArray from NVram"

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    const-string v2, ""

    .line 260
    .local v2, "buff":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_c} :catch_46

    const/16 v4, 0x400

    const-string v5, "/mnt/vendor/nvdata/APCFG/APRDCL/FTM_report"

    if-eqz v3, :cond_1a

    .line 261
    :try_start_12
    iget-object v3, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    invoke-interface {v3, v5, v4}, Lvendor/mediatek/hardware/nvram/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    goto :goto_25

    .line 262
    :cond_1a
    iget-object v3, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    if-eqz v3, :cond_40

    .line 263
    iget-object v3, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    invoke-interface {v3, v5, v4}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 268
    :goto_25
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readFilefromNvram result:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    invoke-direct {p0, v2}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 271
    .local v0, "buffArr":[B
    return-object v0

    .line 265
    .end local v0    # "buffArr":[B
    :cond_40
    const-string v3, "readBootFlagArray NvRAM is null"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_45} :catch_46

    .line 266
    return-object v1

    .line 272
    .end local v2    # "buff":Ljava/lang/String;
    :catch_46
    move-exception v2

    .line 273
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 274
    const-string v3, "read NvRAM error!!!"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    return-object v1
.end method

.method private resetBootFlag()V
    .registers 2

    .line 323
    invoke-direct {p0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->readBootFlagArray()[B

    move-result-object v0

    .line 324
    .local v0, "byteArray":[B
    invoke-direct {p0, v0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->writeBootFlagValue([B)V

    .line 325
    return-void
.end method

.method private writeBootFlagValue([B)V
    .registers 8
    .param p1, "buffArr"    # [B

    .line 281
    const-string v0, "TnNotificationManagerServiceEx"

    :try_start_2
    const-string v1, "start writeBootFlagValue"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    const/16 v1, 0x3e8

    const/4 v2, 0x0

    aput-byte v2, p1, v1

    .line 283
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x400

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 284
    .local v1, "dataArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_14
    if-ge v3, v2, :cond_22

    .line 285
    aget-byte v4, p1, v3

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 284
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 288
    .end local v3    # "i":I
    :cond_22
    const/4 v3, 0x0

    .line 289
    .local v3, "flag":I
    iget-object v4, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_25} :catch_4e

    const-string v5, "/mnt/vendor/nvdata/APCFG/APRDCL/FTM_report"

    if-eqz v4, :cond_30

    .line 290
    :try_start_29
    iget-object v4, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mAidlNvram:Lvendor/mediatek/hardware/nvram/INvram;

    invoke-interface {v4, v5, v2, p1}, Lvendor/mediatek/hardware/nvram/INvram;->writeFileByNamevec(Ljava/lang/String;I[B)B

    move-result v2

    .end local v3    # "flag":I
    .local v2, "flag":I
    goto :goto_3a

    .line 291
    .end local v2    # "flag":I
    .restart local v3    # "flag":I
    :cond_30
    iget-object v4, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    if-eqz v4, :cond_48

    .line 292
    iget-object v4, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mHidlNvram:Lvendor/mediatek/hardware/nvram/V1_0/INvram;

    invoke-interface {v4, v5, v2, v1}, Lvendor/mediatek/hardware/nvram/V1_0/INvram;->writeFileByNamevec(Ljava/lang/String;ILjava/util/ArrayList;)B

    move-result v2

    .line 298
    .end local v3    # "flag":I
    .restart local v2    # "flag":I
    :goto_3a
    if-nez v2, :cond_42

    .line 299
    const-string v3, "tools write nvram success"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_47

    .line 301
    :cond_42
    const-string v3, "tools write nvram failed"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    .end local v1    # "dataArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    .end local v2    # "flag":I
    :goto_47
    goto :goto_57

    .line 294
    .restart local v1    # "dataArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    .restart local v3    # "flag":I
    :cond_48
    const-string v2, "writeBootFlagValue NvRAM is null"

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_4d} :catch_4e

    .line 295
    return-void

    .line 303
    .end local v1    # "dataArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    .end local v3    # "flag":I
    :catch_4e
    move-exception v1

    .line 304
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 305
    const-string v2, "write NvRAM error!!!"

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_57
    return-void
.end method


# virtual methods
.method public RemoveShutDownDeviceProvisioning(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 202
    iget-boolean v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->bootFlag:Z

    const-string v1, "TnNotificationManagerServiceEx"

    if-eqz v0, :cond_c

    .line 203
    const-string v0, "Executing factory reset on tool side and shutting down for 10 seconds remove"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    return-void

    .line 206
    :cond_c
    invoke-direct {p0, p1}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->isAutoShutdownDisabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 207
    const-string v0, "Currently not in the boot wizard stage remove"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    return-void

    .line 210
    :cond_18
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    invoke-interface {v0}, Lcom/android/server/notification/ITnNotificationManagerInner;->getWorkHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownDevice:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 211
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    invoke-interface {v0}, Lcom/android/server/notification/ITnNotificationManagerInner;->getWorkHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownDevice:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 213
    :cond_31
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 214
    const-string v0, "mShutdownWakeLock.release()"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 217
    :cond_43
    return-void
.end method

.method public ShutDownDeviceProvisioning(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 155
    iget-boolean v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->bootFlag:Z

    const-string v1, "TnNotificationManagerServiceEx"

    if-eqz v0, :cond_c

    .line 156
    const-string v0, "Executing factory reset on tool side and shutting down for 10 seconds"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    return-void

    .line 159
    :cond_c
    invoke-direct {p0, p1}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->isAutoShutdownDisabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 160
    const-string v0, "Currently not in the boot wizard stage shutdown"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    return-void

    .line 163
    :cond_18
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 164
    const-string v0, "*** mShutdownWakeLock.acquire!"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 168
    :cond_2a
    const-string v0, "*** ShutDownDeviceProvisioning:60 * 60 * 1000"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    invoke-interface {v0}, Lcom/android/server/notification/ITnNotificationManagerInner;->getWorkHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownDevice:Ljava/lang/Runnable;

    const-wide/32 v2, 0x36ee80

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 171
    return-void
.end method

.method public ShutDownFromTool(Landroid/content/Context;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    .line 174
    invoke-direct {p0, p1}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->isAutoShutdownDisabled(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "TnNotificationManagerServiceEx"

    if-eqz v0, :cond_e

    .line 175
    const-string v0, "Currently not in the boot wizard stage fromtool"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    return-void

    .line 179
    :cond_e
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_20

    .line 180
    const-string v0, "*** 10s mShutdownWakeLock.acquire!"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 183
    :cond_20
    invoke-direct {p0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->readBootFlagArray()[B

    move-result-object v0

    .line 184
    .local v0, "byteArray":[B
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "*** byteArray ***"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    invoke-direct {p0, v0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->isBootFromTools([B)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->bootFlag:Z

    .line 186
    iget-boolean v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->bootFlag:Z

    if-eqz v2, :cond_57

    .line 187
    const-string v2, "*** ShutDownDeviceProvisioning:10s * 1000"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-object v1, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    invoke-interface {v1}, Lcom/android/server/notification/ITnNotificationManagerInner;->getWorkHandler()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownDevice:Ljava/lang/Runnable;

    const-wide/16 v3, 0x2710

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_82

    .line 190
    :cond_57
    iget-object v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    invoke-interface {v2}, Lcom/android/server/notification/ITnNotificationManagerInner;->getWorkHandler()Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownDevice:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v2

    if-eqz v2, :cond_70

    .line 191
    iget-object v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mINmsInner:Lcom/android/server/notification/ITnNotificationManagerInner;

    invoke-interface {v2}, Lcom/android/server/notification/ITnNotificationManagerInner;->getWorkHandler()Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownDevice:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 193
    :cond_70
    iget-object v2, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    if-eqz v2, :cond_82

    .line 194
    const-string v2, "10s mShutdownWakeLock.release()"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    iget-object v1, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->mShutdownWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 199
    :cond_82
    :goto_82
    return-void
.end method
