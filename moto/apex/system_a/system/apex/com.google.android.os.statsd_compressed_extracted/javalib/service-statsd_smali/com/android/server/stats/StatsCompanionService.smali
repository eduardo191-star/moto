.class public Lcom/android/server/stats/StatsCompanionService;
.super Landroid/os/IStatsCompanionService$Stub;
.source "StatsCompanionService.java"


# static fields
.field private static final MILLIS_IN_A_DAY:J

.field private static sStatsd:Landroid/os/IStatsd;

.field private static final sStatsdLock:Ljava/lang/Object;


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private mBootCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mContext:Landroid/content/Context;

.field private final mDeathTimeMillis:Ljava/util/HashSet;

.field private final mDeletedFiles:Ljava/util/HashMap;

.field private final mHandler:Landroid/os/Handler;

.field private final mPeriodicAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mPullingAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mStatsManagerService:Lcom/android/server/stats/StatsManagerService;


# direct methods
.method public static synthetic $r8$lambda$MBPStrBhgnmbybdtzkoTAe-YOYw(Landroid/content/Context;[Landroid/os/ParcelFileDescriptor;Landroid/os/HandlerThread;)V
    .registers 17

    .line 209
    const-string v1, "StatsCompanionService"

    const-string v0, "user"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 210
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v2, 0x1

    .line 211
    invoke-virtual {v0, v2}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v0

    .line 215
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object v3

    if-nez v3, :cond_1a

    return-void

    .line 219
    :cond_1a
    new-instance v4, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    aget-object v2, p1, v2

    invoke-direct {v4, v2}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    .line 221
    :try_start_21
    new-instance v2, Landroid/util/proto/ProtoOutputStream;

    invoke-direct {v2, v4}, Landroid/util/proto/ProtoOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 225
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_cb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserHandle;

    .line 226
    invoke-static {p0, v5}, Lcom/android/server/stats/StatsCompanionService;->getAllPackagesWithApex(Landroid/content/pm/PackageManager;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v5

    .line 227
    :goto_3b
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2a

    .line 228
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/PackageInfo;

    iget-object v7, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v7, :cond_c7

    .line 230
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/PackageInfo;

    iget-object v7, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 229
    invoke-static {p0, v7}, Lcom/android/server/stats/StatsCompanionService;->getInstallerPackageName(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x20b00000001L

    .line 233
    invoke-virtual {v2, v8, v9}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v8

    .line 238
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/PackageInfo;

    iget-object v10, v10, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v10, v10, Landroid/content/pm/ApplicationInfo;->uid:I

    const-wide v11, 0x10500000001L

    .line 236
    invoke-virtual {v2, v11, v12, v10}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 242
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/PackageInfo;

    invoke-virtual {v10}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v10

    const-wide v12, 0x10300000002L

    .line 239
    invoke-virtual {v2, v12, v13, v10, v11}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 246
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/PackageInfo;

    iget-object v10, v10, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-wide v11, 0x10900000003L

    .line 243
    invoke-virtual {v2, v11, v12, v10}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 249
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/PackageInfo;

    iget-object v10, v10, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-wide v11, 0x10900000004L

    .line 247
    invoke-virtual {v2, v11, v12, v10}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    const-wide v10, 0x10900000005L

    .line 250
    invoke-virtual {v2, v10, v11, v7}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 255
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/PackageInfo;

    iget-object v7, v7, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-static {v7}, Lcom/android/server/stats/StatsCompanionService;->getPackageCertificateHash(Landroid/content/pm/SigningInfo;)[B

    move-result-object v7

    const-wide v10, 0x10c00000006L

    .line 256
    invoke-virtual {v2, v10, v11, v7}, Landroid/util/proto/ProtoOutputStream;->write(J[B)V

    .line 262
    invoke-virtual {v2, v8, v9}, Landroid/util/proto/ProtoOutputStream;->end(J)V
    :try_end_c3
    .catchall {:try_start_21 .. :try_end_c3} :catchall_c4

    goto :goto_c7

    :catchall_c4
    move-exception v0

    move-object p0, v0

    goto :goto_106

    :cond_c7
    :goto_c7
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_3b

    .line 269
    :cond_cb
    :try_start_cb
    aget-object p0, p1, v6

    invoke-interface {v3, p0}, Landroid/os/IStatsd;->informAllUidData(Landroid/os/ParcelFileDescriptor;)V

    .line 271
    aget-object p0, p1, v6

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 272
    invoke-virtual {v2}, Landroid/util/proto/ProtoOutputStream;->flush()V
    :try_end_d8
    .catch Landroid/os/RemoteException; {:try_start_cb .. :try_end_d8} :catch_fa
    .catch Ljava/io/IOException; {:try_start_cb .. :try_end_d8} :catch_dc
    .catch Ljava/lang/RuntimeException; {:try_start_cb .. :try_end_d8} :catch_d9
    .catchall {:try_start_cb .. :try_end_d8} :catchall_c4

    goto :goto_ff

    :catch_d9
    move-exception v0

    move-object p0, v0

    goto :goto_df

    :catch_dc
    move-exception v0

    move-object p0, v0

    goto :goto_f4

    .line 278
    :goto_df
    :try_start_df
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_f3

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Ljava/io/IOException;

    if-eqz v0, :cond_f3

    .line 279
    const-string v0, "Failed to flush write side of the pipe."

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_ff

    .line 281
    :cond_f3
    throw p0

    .line 276
    :goto_f4
    const-string v0, "Failed to close the read side of the pipe."

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_ff

    .line 274
    :catch_fa
    const-string p0, "Failed to send uid map to statsd"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ff
    .catchall {:try_start_df .. :try_end_ff} :catchall_c4

    .line 289
    :goto_ff
    invoke-static {v4}, Landroid/os/FileUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 290
    invoke-virtual/range {p2 .. p2}, Landroid/os/HandlerThread;->quit()Z

    return-void

    .line 289
    :goto_106
    invoke-static {v4}, Landroid/os/FileUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 290
    invoke-virtual/range {p2 .. p2}, Landroid/os/HandlerThread;->quit()Z

    .line 291
    throw p0
.end method

.method public static synthetic $r8$lambda$zI9_IONWsQ_SkmfU8pRsnFwmKFE(Lcom/android/server/stats/StatsCompanionService;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsCompanionService;->onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/stats/StatsCompanionService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeathTimeMillis(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashSet;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mDeathTimeMillis:Ljava/util/HashSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeletedFiles(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mDeletedFiles:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstatsdNotReadyLocked(Lcom/android/server/stats/StatsCompanionService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService;->statsdNotReadyLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetMILLIS_IN_A_DAY()J
    .registers 2

    .line 0
    sget-wide v0, Lcom/android/server/stats/StatsCompanionService;->MILLIS_IN_A_DAY:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetsStatsd()Landroid/os/IStatsd;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/stats/StatsCompanionService;->sStatsd:Landroid/os/IStatsd;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsStatsdLock()Ljava/lang/Object;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/stats/StatsCompanionService;->sStatsdLock:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetInstallerPackageName(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/stats/StatsCompanionService;->getInstallerPackageName(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smgetPackageCertificateHash(Landroid/content/pm/SigningInfo;)[B
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/stats/StatsCompanionService;->getPackageCertificateHash(Landroid/content/pm/SigningInfo;)[B

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smgetStatsdNonblocking()Landroid/os/IStatsd;
    .registers 1

    .line 0
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sminformAllUids(Landroid/content/Context;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/stats/StatsCompanionService;->informAllUids(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    const-wide/32 v0, 0x5265c00

    .line 85
    sput-wide v0, Lcom/android/server/stats/StatsCompanionService;->MILLIS_IN_A_DAY:J

    .line 110
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/stats/StatsCompanionService;->sStatsdLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 127
    invoke-direct {p0}, Landroid/os/IStatsCompanionService$Stub;-><init>()V

    .line 117
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mDeathTimeMillis:Ljava/util/HashSet;

    .line 119
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mDeletedFiles:Ljava/util/HashMap;

    .line 124
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mBootCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 128
    iput-object p1, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    .line 129
    const-string v0, "alarm"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mAlarmManager:Landroid/app/AlarmManager;

    .line 131
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "StatsCompanionService"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 133
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/stats/StatsCompanionService;->mHandler:Landroid/os/Handler;

    .line 135
    new-instance v0, Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener;

    invoke-direct {v0, p1}, Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mPullingAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 136
    new-instance v0, Lcom/android/server/stats/StatsCompanionService$PeriodicAlarmListener;

    invoke-direct {v0, p1}, Lcom/android/server/stats/StatsCompanionService$PeriodicAlarmListener;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mPeriodicAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    return-void
.end method

.method private fetchStatsdServiceLocked()Landroid/os/IStatsd;
    .registers 1

    .line 642
    invoke-static {}, Landroid/os/StatsFrameworkInitializer;->getStatsServiceManager()Landroid/os/StatsServiceManager;

    move-result-object p0

    .line 643
    invoke-virtual {p0}, Landroid/os/StatsServiceManager;->getStatsdServiceRegisterer()Landroid/os/StatsServiceManager$ServiceRegisterer;

    move-result-object p0

    .line 644
    invoke-virtual {p0}, Landroid/os/StatsServiceManager$ServiceRegisterer;->get()Landroid/os/IBinder;

    move-result-object p0

    .line 641
    invoke-static {p0}, Landroid/os/IStatsd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IStatsd;

    move-result-object p0

    sput-object p0, Lcom/android/server/stats/StatsCompanionService;->sStatsd:Landroid/os/IStatsd;

    return-object p0
.end method

.method private static getAllPackagesWithApex(Landroid/content/pm/PackageManager;Landroid/os/UserHandle;)Ljava/util/List;
    .registers 4

    .line 299
    new-instance v0, Ljava/util/ArrayList;

    const v1, 0xc402000

    .line 304
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 300
    invoke-virtual {p0, v1, p1}, Landroid/content/pm/PackageManager;->getInstalledPackagesAsUser(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 309
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1a
    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 310
    iget-boolean v1, p1, Landroid/content/pm/PackageInfo;->isApex:Z

    if-eqz v1, :cond_1a

    .line 311
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_2e
    return-object v0
.end method

.method private static getInstallerPackageName(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    .line 153
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getInstallSourceInfo(Ljava/lang/String;)Landroid/content/pm/InstallSourceInfo;

    move-result-object p0
    :try_end_5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_5} :catch_6

    goto :goto_1b

    :catch_6
    move-exception p0

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not get installer for package: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "StatsCompanionService"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p0, v0

    :goto_1b
    if-eqz p0, :cond_2f

    .line 160
    invoke-virtual {p0}, Landroid/content/pm/InstallSourceInfo;->getInitiatingPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 161
    const-string p1, "com.android.shell"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    .line 162
    :cond_2b
    invoke-virtual {p0}, Landroid/content/pm/InstallSourceInfo;->getInstallingPackageName()Ljava/lang/String;

    move-result-object v0

    :cond_2f
    if-nez v0, :cond_33

    .line 166
    const-string v0, ""

    :cond_33
    return-object v0
.end method

.method private static getPackageCertificateHash(Landroid/content/pm/SigningInfo;)[B
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 171
    new-array p0, v0, [B

    return-object p0

    .line 174
    :cond_6
    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    if-eqz p0, :cond_42

    .line 175
    array-length v1, p0

    const/4 v2, 0x1

    if-ge v1, v2, :cond_11

    goto :goto_42

    .line 181
    :cond_11
    :try_start_11
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1
    :try_end_17
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_11 .. :try_end_17} :catch_37

    .line 187
    new-instance v2, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v2}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v2

    invoke-static {p0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 188
    array-length v2, p0

    :goto_24
    if-ge v0, v2, :cond_32

    aget-object v3, p0, v0

    .line 189
    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->update([B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 192
    :cond_32
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    return-object p0

    :catch_37
    move-exception p0

    .line 183
    const-string v1, "StatsCompanionService"

    const-string v2, "Failed to get SHA-256 instance of MessageDigest"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    new-array p0, v0, [B

    return-object p0

    .line 176
    :cond_42
    :goto_42
    new-array p0, v0, [B

    return-object p0
.end method

.method private static getStatsdNonblocking()Landroid/os/IStatsd;
    .registers 2

    .line 145
    sget-object v0, Lcom/android/server/stats/StatsCompanionService;->sStatsdLock:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_3
    sget-object v1, Lcom/android/server/stats/StatsCompanionService;->sStatsd:Landroid/os/IStatsd;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    .line 147
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private static informAllUids(Landroid/content/Context;)V
    .registers 5

    .line 198
    :try_start_0
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_22

    .line 203
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "statsCompanionService.bg"

    const/16 v3, 0xa

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 205
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 206
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 207
    new-instance v3, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0, v1}, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;[Landroid/os/ParcelFileDescriptor;Landroid/os/HandlerThread;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catch_22
    move-exception p0

    .line 200
    const-string v0, "StatsCompanionService"

    const-string v1, "Failed to create a pipe to send uid map data."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 680
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsCompanionService;->updateProperties(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method private registerStatsdDeathRecipient(Landroid/os/IStatsd;Ljava/util/List;)V
    .registers 6

    .line 649
    new-instance v0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;-><init>(Lcom/android/server/stats/StatsCompanionService;Landroid/os/IStatsd;Ljava/util/List;)V

    .line 652
    :try_start_5
    invoke-interface {p1}, Landroid/os/IStatsd;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    return-void

    .line 654
    :catch_e
    const-string v0, "StatsCompanionService"

    const-string v1, "linkToDeath (StatsdDeathRecipient) failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_19
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/BroadcastReceiver;

    .line 657
    iget-object v1, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_19

    .line 659
    :cond_2b
    sget-object p2, Lcom/android/server/stats/StatsCompanionService;->sStatsdLock:Ljava/lang/Object;

    monitor-enter p2

    .line 660
    :try_start_2e
    sget-object v0, Lcom/android/server/stats/StatsCompanionService;->sStatsd:Landroid/os/IStatsd;

    if-ne p1, v0, :cond_38

    .line 661
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService;->statsdNotReadyLocked()V

    goto :goto_38

    :catchall_36
    move-exception p0

    goto :goto_3a

    .line 663
    :cond_38
    :goto_38
    monitor-exit p2

    return-void

    :goto_3a
    monitor-exit p2
    :try_end_3b
    .catchall {:try_start_2e .. :try_end_3b} :catchall_36

    throw p0
.end method

.method private sayHiToStatsd()V
    .registers 9

    .line 721
    sget-object v0, Lcom/android/server/stats/StatsCompanionService;->sStatsdLock:Ljava/lang/Object;

    monitor-enter v0

    .line 722
    :try_start_3
    sget-object v1, Lcom/android/server/stats/StatsCompanionService;->sStatsd:Landroid/os/IStatsd;

    if-eqz v1, :cond_24

    invoke-interface {v1}, Landroid/os/IStatsd;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 723
    const-string p0, "StatsCompanionService"

    const-string v1, "statsd has already been fetched before"

    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "IStatsd object should be null or dead"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 725
    monitor-exit v0

    return-void

    :catchall_21
    move-exception p0

    goto/16 :goto_e4

    .line 727
    :cond_24
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService;->fetchStatsdServiceLocked()Landroid/os/IStatsd;

    move-result-object v1

    .line 728
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_21

    if-nez v1, :cond_33

    .line 731
    const-string p0, "StatsCompanionService"

    const-string v0, "Could not yet find statsd to tell it that StatsCompanion is alive."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 740
    :cond_33
    invoke-virtual {p0}, Lcom/android/server/stats/StatsCompanionService;->cancelPullingAlarm()V

    .line 741
    invoke-virtual {p0}, Lcom/android/server/stats/StatsCompanionService;->cancelAlarmForSubscriberTriggering()V

    .line 744
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mStatsManagerService:Lcom/android/server/stats/StatsManagerService;

    invoke-virtual {v0, v1}, Lcom/android/server/stats/StatsManagerService;->statsdReady(Landroid/os/IStatsd;)V

    .line 746
    :try_start_3e
    invoke-interface {v1}, Landroid/os/IStatsd;->statsCompanionReady()V

    .line 748
    new-instance v0, Lcom/android/server/stats/StatsCompanionService$AppUpdateReceiver;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/android/server/stats/StatsCompanionService$AppUpdateReceiver;-><init>(Lcom/android/server/stats/StatsCompanionService-IA;)V

    .line 749
    new-instance v3, Lcom/android/server/stats/StatsCompanionService$UserUpdateReceiver;

    invoke-direct {v3, v2}, Lcom/android/server/stats/StatsCompanionService$UserUpdateReceiver;-><init>(Lcom/android/server/stats/StatsCompanionService-IA;)V

    .line 750
    new-instance v4, Lcom/android/server/stats/StatsCompanionService$ShutdownEventReceiver;

    invoke-direct {v4}, Lcom/android/server/stats/StatsCompanionService$ShutdownEventReceiver;-><init>()V

    .line 753
    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.PACKAGE_REPLACED"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 754
    const-string v6, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 755
    const-string v6, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 756
    const-string v6, "package"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 757
    iget-object v6, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/android/server/stats/StatsCompanionService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v6, v0, v5, v2, v7}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 762
    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.USER_INITIALIZE"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 763
    const-string v6, "android.intent.action.USER_REMOVED"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 764
    iget-object v6, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/android/server/stats/StatsCompanionService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v6, v3, v5, v2, v7}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 768
    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.REBOOT"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 769
    const-string v6, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 770
    iget-object v6, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/android/server/stats/StatsCompanionService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v6, v4, v5, v2, v7}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 774
    const-string v2, "statsd_java"

    iget-object v5, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    .line 775
    invoke-virtual {v5}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v5

    new-instance v6, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/stats/StatsCompanionService;)V

    .line 774
    invoke-static {v2, v5, v6}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 778
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_a8
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_a8} :catch_db

    .line 780
    :try_start_a8
    const-string v2, "statsd_java"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/String;

    invoke-static {v2, v7}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/stats/StatsCompanionService;->updateProperties(Landroid/provider/DeviceConfig$Properties;)V
    :try_end_b4
    .catchall {:try_start_a8 .. :try_end_b4} :catchall_d6

    .line 782
    :try_start_b4
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 787
    invoke-static {v0, v3, v4}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 788
    invoke-direct {p0, v1, v0}, Lcom/android/server/stats/StatsCompanionService;->registerStatsdDeathRecipient(Landroid/os/IStatsd;Ljava/util/List;)V

    .line 792
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanionService;->mBootCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_c9

    .line 793
    invoke-interface {v1}, Landroid/os/IStatsd;->bootCompleted()V

    .line 797
    :cond_c9
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/server/stats/StatsCompanionService;->informAllUids(Landroid/content/Context;)V

    .line 799
    const-string p0, "StatsCompanionService"

    const-string v0, "Told statsd that StatsCompanionService is alive."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_d6
    move-exception p0

    .line 782
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 783
    throw p0
    :try_end_db
    .catch Landroid/os/RemoteException; {:try_start_b4 .. :try_end_db} :catch_db

    :catch_db
    move-exception p0

    .line 801
    const-string v0, "StatsCompanionService"

    const-string v1, "Failed to inform statsd that statscompanion is ready"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 728
    :goto_e4
    :try_start_e4
    monitor-exit v0
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_21

    throw p0
.end method

.method private sendStatsdStartedDirectedBroadcast()V
    .registers 7

    .line 606
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.app.action.STATSD_STARTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 609
    iget-object v1, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    .line 610
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    sget-object v3, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/pm/PackageManager;->queryBroadcastReceiversAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 612
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_4c

    .line 616
    :cond_1d
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 617
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 618
    new-instance v4, Landroid/content/ComponentName;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v4, v5, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 621
    iget-object v2, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    sget-object v4, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    const-string v5, "android.permission.DUMP"

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    goto :goto_21

    :cond_4c
    :goto_4c
    return-void
.end method

.method private statsdNotReadyLocked()V
    .registers 2

    const/4 v0, 0x0

    .line 863
    sput-object v0, Lcom/android/server/stats/StatsCompanionService;->sStatsd:Landroid/os/IStatsd;

    .line 864
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mStatsManagerService:Lcom/android/server/stats/StatsManagerService;

    invoke-virtual {p0}, Lcom/android/server/stats/StatsManagerService;->statsdNotReady()V

    return-void
.end method

.method private updateProperties(Landroid/provider/DeviceConfig$Properties;)V
    .registers 7

    .line 688
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object p0

    .line 689
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 693
    :cond_b
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Landroid/util/PropertyParcel;

    .line 695
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 696
    new-instance v3, Landroid/util/PropertyParcel;

    invoke-direct {v3}, Landroid/util/PropertyParcel;-><init>()V

    aput-object v3, v0, v1

    .line 697
    iput-object v2, v3, Landroid/util/PropertyParcel;->property:Ljava/lang/String;

    const/4 v4, 0x0

    .line 698
    invoke-virtual {p1, v2, v4}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Landroid/util/PropertyParcel;->value:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 702
    :cond_35
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    .line 703
    const-string p1, "StatsCompanionService"

    if-nez p0, :cond_43

    .line 704
    const-string p0, "Could not access statsd to inform it of updated statsd_java properties"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 709
    :cond_43
    :try_start_43
    invoke-interface {p0, v0}, Landroid/os/IStatsd;->updateProperties([Landroid/util/PropertyParcel;)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_46} :catch_47

    return-void

    :catch_47
    move-exception p0

    .line 711
    const-string v0, "Failed to inform statsd of updated statsd_java properties"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method bootCompleted()V
    .registers 2

    .line 868
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mBootCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 869
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-nez p0, :cond_d

    return-void

    .line 876
    :cond_d
    :try_start_d
    invoke-interface {p0}, Landroid/os/IStatsd;->bootCompleted()V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_10} :catch_11

    return-void

    .line 878
    :catch_11
    const-string p0, "StatsCompanionService"

    const-string v0, "Failed to notify statsd that boot completed"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public cancelAlarmForSubscriberTriggering()V
    .registers 4

    .line 540
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 544
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 546
    :try_start_7
    iget-object v2, p0, Lcom/android/server/stats/StatsCompanionService;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mPeriodicAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v2, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_12

    .line 548
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_12
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 549
    throw p0
.end method

.method public cancelAnomalyAlarm()V
    .registers 1

    .line 0
    return-void
.end method

.method public cancelPullingAlarm()V
    .registers 4

    .line 572
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 576
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 578
    :try_start_7
    iget-object v2, p0, Lcom/android/server/stats/StatsCompanionService;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mPullingAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v2, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_12

    .line 580
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_12
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 581
    throw p0
.end method

.method public checkPermission(Ljava/lang/String;II)Z
    .registers 4

    .line 628
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 629
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 11

    .line 884
    const-string p1, "Number of configuration files deleted: "

    iget-object p3, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.DUMP"

    invoke-virtual {p3, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p3

    if-eqz p3, :cond_d

    return-void

    .line 889
    :cond_d
    sget-object p3, Lcom/android/server/stats/StatsCompanionService;->sStatsdLock:Ljava/lang/Object;

    monitor-enter p3

    .line 890
    :try_start_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/stats/StatsCompanionService;->mDeletedFiles:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 891
    iget-object p1, p0, Lcom/android/server/stats/StatsCompanionService;->mDeletedFiles:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    if-lez p1, :cond_35

    .line 892
    const-string p1, "  timestamp, deleted file name"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_35

    :catchall_33
    move-exception p0

    goto :goto_80

    .line 895
    :cond_35
    :goto_35
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 896
    iget-object p1, p0, Lcom/android/server/stats/StatsCompanionService;->mDeletedFiles:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_48
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 897
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-long/2addr v3, v0

    .line 898
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService;->mDeletedFiles:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_48

    .line 900
    :cond_7e
    monitor-exit p3

    return-void

    :goto_80
    monitor-exit p3
    :try_end_81
    .catchall {:try_start_10 .. :try_end_81} :catchall_33

    throw p0
.end method

.method public setAlarmForSubscriberTriggering(J)V
    .registers 13

    .line 521
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 527
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 531
    :try_start_7
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService;->mAlarmManager:Landroid/app/AlarmManager;

    const-string v7, "StatsCompanionService.periodic"

    iget-object v8, p0, Lcom/android/server/stats/StatsCompanionService;->mPeriodicAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v9, p0, Lcom/android/server/stats/StatsCompanionService;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    move-wide v5, p1

    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_18

    .line 534
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_18
    move-exception v0

    move-object p0, v0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 535
    throw p0
.end method

.method public setAnomalyAlarm(J)V
    .registers 3

    .line 0
    return-void
.end method

.method public setPullingAlarm(J)V
    .registers 13

    .line 554
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 559
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 563
    :try_start_7
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService;->mAlarmManager:Landroid/app/AlarmManager;

    const-string v7, "StatsCompanionService.pull"

    iget-object v8, p0, Lcom/android/server/stats/StatsCompanionService;->mPullingAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v9, p0, Lcom/android/server/stats/StatsCompanionService;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    move-wide v5, p1

    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_18

    .line 566
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_18
    move-exception v0

    move-object p0, v0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 567
    throw p0
.end method

.method setStatsManagerService(Lcom/android/server/stats/StatsManagerService;)V
    .registers 2

    .line 676
    iput-object p1, p0, Lcom/android/server/stats/StatsCompanionService;->mStatsManagerService:Lcom/android/server/stats/StatsManagerService;

    return-void
.end method

.method public statsdReady()V
    .registers 2

    .line 586
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 590
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService;->sayHiToStatsd()V

    .line 592
    invoke-static {}, Lcom/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 593
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/server/stats/StatsHelper;->sendStatsdReadyBroadcast(Landroid/content/Context;)V

    return-void

    .line 595
    :cond_12
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService;->sendStatsdStartedDirectedBroadcast()V

    return-void
.end method

.method systemReady()V
    .registers 1

    .line 672
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService;->sayHiToStatsd()V

    return-void
.end method
