.class public Lcom/android/server/stats/StatsManagerService;
.super Landroid/os/IStatsManagerService$Stub;
.source "StatsManagerService.java"


# instance fields
.field private mActiveConfigsPirMap:Landroid/util/ArrayMap;

.field private mBroadcastSubscriberPirMap:Landroid/util/ArrayMap;

.field private mContext:Landroid/content/Context;

.field private mDataFetchPirMap:Landroid/util/ArrayMap;

.field private final mLock:Ljava/lang/Object;

.field private final mPullers:Landroid/util/ArrayMap;

.field private mRestrictedMetricsPirMap:Landroid/util/ArrayMap;

.field private mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

.field private mStatsd:Landroid/os/IStatsd;


# direct methods
.method public static synthetic $r8$lambda$6Y602vYjE8_ouQ3zgFvpsiegwTg(J[BLandroid/os/IStatsd;I)V
    .registers 5

    .line 521
    invoke-interface {p3, p0, p1, p2, p4}, Landroid/os/IStatsd;->addConfiguration(J[BI)V

    return-void
.end method

.method public static synthetic $r8$lambda$iq5nqRvoLbmCAHzLNVjv1jmuXSo(JLandroid/os/ParcelFileDescriptor;Landroid/os/IStatsd;I)V
    .registers 5

    .line 531
    invoke-static {p3, p0, p1, p4, p2}, Lcom/android/server/stats/StatsManagerService;->addConfigurationToStatsd(Landroid/os/IStatsd;JILandroid/os/ParcelFileDescriptor;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 83
    invoke-direct {p0}, Landroid/os/IStatsManagerService$Stub;-><init>()V

    .line 66
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    .line 71
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mDataFetchPirMap:Landroid/util/ArrayMap;

    .line 73
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mActiveConfigsPirMap:Landroid/util/ArrayMap;

    .line 75
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mBroadcastSubscriberPirMap:Landroid/util/ArrayMap;

    .line 78
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mRestrictedMetricsPirMap:Landroid/util/ArrayMap;

    .line 220
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mPullers:Landroid/util/ArrayMap;

    .line 84
    iput-object p1, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    return-void
.end method

.method private static addConfigurationToStatsd(Landroid/os/IStatsd;JILandroid/os/ParcelFileDescriptor;)V
    .registers 10

    .line 944
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    const-string v2, "StatsManagerService"

    if-lt v0, v1, :cond_1d

    .line 945
    invoke-interface {p0, p1, p2, p4, p3}, Landroid/os/IStatsd;->addConfigurationFd(JLandroid/os/ParcelFileDescriptor;I)V

    .line 947
    :try_start_b
    invoke-virtual {p4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 949
    const-string p1, "Failed to close FD"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 950
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Failed to close FD."

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 955
    :cond_1d
    :try_start_1d
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_21} :catch_82

    const/4 v1, 0x0

    .line 961
    aget-object v3, v0, v1

    const/4 v4, 0x1

    .line 962
    aget-object v0, v0, v4

    .line 964
    invoke-interface {p0, p1, p2, v3, p3}, Landroid/os/IStatsd;->addConfigurationFd(JLandroid/os/ParcelFileDescriptor;I)V

    .line 966
    :try_start_2a
    new-instance p0, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {p0, p4}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2f} :catch_54

    .line 967
    :try_start_2f
    new-instance p1, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    invoke-direct {p1, v0}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_34
    .catchall {:try_start_2f .. :try_end_34} :catchall_56

    const/high16 p2, 0x10000

    .line 970
    :try_start_36
    new-array p3, p2, [B

    .line 973
    :goto_38
    invoke-virtual {p0, p3, v1, p2}, Ljava/io/FileInputStream;->read([BII)I

    move-result p4

    const/4 v0, -0x1

    if-eq p4, v0, :cond_45

    .line 974
    invoke-virtual {p1, p3, v1, p4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_42
    .catchall {:try_start_36 .. :try_end_42} :catchall_43

    goto :goto_38

    :catchall_43
    move-exception p2

    goto :goto_58

    :cond_45
    if-eqz v3, :cond_4d

    .line 976
    :try_start_47
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    goto :goto_4d

    :catchall_4b
    move-exception p2

    goto :goto_63

    :cond_4d
    :goto_4d
    :try_start_4d
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_56

    :try_start_50
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_53} :catch_54

    return-void

    :catch_54
    move-exception p0

    goto :goto_75

    :catchall_56
    move-exception p1

    goto :goto_6c

    :goto_58
    if-eqz v3, :cond_62

    .line 966
    :try_start_5a
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_5e

    goto :goto_62

    :catchall_5e
    move-exception p3

    :try_start_5f
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_62
    :goto_62
    throw p2
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_4b

    :goto_63
    :try_start_63
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_6b

    :catchall_67
    move-exception p1

    :try_start_68
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6b
    throw p2
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_56

    :goto_6c
    :try_start_6c
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_70

    goto :goto_74

    :catchall_70
    move-exception p0

    :try_start_71
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_74
    throw p1
    :try_end_75
    .catch Ljava/io/IOException; {:try_start_71 .. :try_end_75} :catch_54

    .line 977
    :goto_75
    const-string p1, "Failed to copy config to statsd pipe"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 978
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Failed to copy config to statsd pipe."

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_82
    move-exception p0

    .line 957
    const-string p1, "Failed to create a pipe to receive reports."

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 958
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V
    .registers 10

    .line 654
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 655
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 657
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    if-ne v1, v2, :cond_f

    goto :goto_59

    .line 661
    :cond_f
    iget-object v2, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.DUMP"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    iget-object v2, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.PACKAGE_USAGE_STATS"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_21

    goto :goto_59

    .line 667
    :cond_21
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    const-string v2, "appops"

    .line 668
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Landroid/app/AppOpsManager;

    .line 670
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 669
    const-string v3, "android:get_usage_stats"

    move-object v5, p1

    invoke-virtual/range {v2 .. v7}, Landroid/app/AppOpsManager;->noteOp(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_59

    const/4 p1, 0x3

    if-ne p0, p1, :cond_3f

    goto :goto_59

    .line 675
    :cond_3f
    new-instance p0, Ljava/lang/SecurityException;

    .line 677
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "android:get_usage_stats"

    filled-new-array {p1, v0, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 676
    const-string v0, "UID %d / PID %d lacks app-op %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_59
    :goto_59
    return-void
.end method

.method private enforceRegisterStatsPullAtomPermission()V
    .registers 3

    .line 683
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.REGISTER_STATS_PULL_ATOM"

    const-string v1, "Need REGISTER_STATS_PULL_ATOM permission."

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceRestrictedStatsPermission()V
    .registers 3

    .line 644
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.READ_RESTRICTED_STATS"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private executeWithStatsd(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/stats/StatsManagerService$StatsdAction;)V
    .registers 7

    .line 860
    const-string v0, "Failed to "

    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 861
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    .line 862
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 864
    :try_start_d
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->waitForStatsd()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_1e

    .line 866
    invoke-interface {p3, p0, p1}, Lcom/android/server/stats/StatsManagerService$StatsdAction;->run(Landroid/os/IStatsd;I)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_16} :catch_1c
    .catchall {:try_start_d .. :try_end_16} :catchall_1a

    .line 873
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1a
    move-exception p0

    goto :goto_55

    :catch_1c
    move-exception p0

    goto :goto_35

    :cond_1e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 876
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to connect to statsd to "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 870
    :goto_35
    :try_start_35
    const-string p1, "StatsManagerService"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " with statsd"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 871
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_55
    .catchall {:try_start_35 .. :try_end_55} :catchall_1a

    .line 873
    :goto_55
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 874
    throw p0
.end method

.method private static getDataFdFromStatsd(Landroid/os/IStatsd;JILjava/io/FileDescriptor;)V
    .registers 12

    .line 892
    const-string v0, "StatsManagerService"

    :try_start_2
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_6} :catch_9e

    const/4 v2, 0x0

    .line 898
    aget-object v3, v1, v2

    const/4 v4, 0x1

    .line 899
    aget-object v1, v1, v4

    .line 904
    invoke-interface {p0, p1, p2, p3, v1}, Landroid/os/IStatsd;->getDataFd(JILandroid/os/ParcelFileDescriptor;)V

    .line 906
    :try_start_f
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_12} :catch_90

    .line 914
    :try_start_12
    new-instance p0, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {p0, v3}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_17} :catch_4f

    .line 915
    :try_start_17
    new-instance p1, Ljava/io/DataInputStream;

    invoke-direct {p1, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_51

    .line 916
    :try_start_1c
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_53

    .line 917
    :try_start_21
    new-instance p3, Ljava/io/DataOutputStream;

    invoke-direct {p3, p2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_26
    .catchall {:try_start_21 .. :try_end_26} :catchall_55

    const/high16 p4, 0x10000

    .line 919
    :try_start_28
    new-array v1, p4, [B

    .line 924
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 926
    invoke-virtual {p3, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    move v4, v2

    .line 928
    :goto_32
    invoke-virtual {p0, v1, v2, p4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_40

    .line 929
    invoke-virtual {p3, v1, v2, v5}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_3e

    add-int/2addr v4, v5

    goto :goto_32

    :catchall_3e
    move-exception p4

    goto :goto_5f

    :cond_40
    if-ne v4, v3, :cond_57

    .line 935
    :try_start_42
    invoke-virtual {p3}, Ljava/io/DataOutputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_55

    :try_start_45
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_53

    :try_start_48
    invoke-virtual {p1}, Ljava/io/DataInputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_51

    :try_start_4b
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_4e} :catch_4f

    return-void

    :catch_4f
    move-exception p0

    goto :goto_83

    :catchall_51
    move-exception p1

    goto :goto_7a

    :catchall_53
    move-exception p2

    goto :goto_71

    :catchall_55
    move-exception p3

    goto :goto_68

    .line 933
    :cond_57
    :try_start_57
    new-instance p4, Ljava/lang/IllegalStateException;

    const-string v1, "Incomplete data read from StatsD."

    invoke-direct {p4, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p4
    :try_end_5f
    .catchall {:try_start_57 .. :try_end_5f} :catchall_3e

    .line 914
    :goto_5f
    :try_start_5f
    invoke-virtual {p3}, Ljava/io/DataOutputStream;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    goto :goto_67

    :catchall_63
    move-exception p3

    :try_start_64
    invoke-virtual {p4, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_67
    throw p4
    :try_end_68
    .catchall {:try_start_64 .. :try_end_68} :catchall_55

    :goto_68
    :try_start_68
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    goto :goto_70

    :catchall_6c
    move-exception p2

    :try_start_6d
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_70
    throw p3
    :try_end_71
    .catchall {:try_start_6d .. :try_end_71} :catchall_53

    :goto_71
    :try_start_71
    invoke-virtual {p1}, Ljava/io/DataInputStream;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_75

    goto :goto_79

    :catchall_75
    move-exception p1

    :try_start_76
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_79
    throw p2
    :try_end_7a
    .catchall {:try_start_76 .. :try_end_7a} :catchall_51

    :goto_7a
    :try_start_7a
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_7d
    .catchall {:try_start_7a .. :try_end_7d} :catchall_7e

    goto :goto_82

    :catchall_7e
    move-exception p0

    :try_start_7f
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_82
    throw p1
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_7f .. :try_end_83} :catch_4f

    .line 936
    :goto_83
    const-string p1, "Failed to read data from statsd pipe"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 937
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Failed to read data from statsd pipe."

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_90
    move-exception p0

    .line 908
    const-string p1, "Failed to close FD"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 909
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Failed to close FD."

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_9e
    move-exception p0

    .line 894
    const-string p1, "Failed to create a pipe to receive reports."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 895
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private getStatsdNonblocking()Landroid/os/IStatsd;
    .registers 2

    .line 713
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 714
    :try_start_3
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mStatsd:Landroid/os/IStatsd;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 715
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method private registerAllActiveConfigsChangedOperations(Landroid/os/IStatsd;)V
    .registers 4

    .line 802
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 803
    :try_start_3
    new-instance v1, Landroid/util/ArrayMap;

    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mActiveConfigsPirMap:Landroid/util/ArrayMap;

    invoke-direct {v1, p0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    .line 804
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_34

    .line 806
    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 807
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IPendingIntentRef;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p1, v1, v0}, Landroid/os/IStatsd;->setActiveConfigsChangedOperation(Landroid/os/IPendingIntentRef;I)[J

    goto :goto_13

    :cond_33
    return-void

    :catchall_34
    move-exception p0

    .line 804
    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    throw p0
.end method

.method private registerAllBroadcastSubscribers(Landroid/os/IStatsd;)V
    .registers 12

    .line 815
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 817
    iget-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 819
    :try_start_8
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mBroadcastSubscriberPirMap:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 820
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    new-instance v4, Landroid/util/ArrayMap;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArrayMap;

    invoke-direct {v4, v2}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :catchall_33
    move-exception v0

    move-object p0, v0

    goto :goto_8a

    .line 822
    :cond_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_8 .. :try_end_37} :catchall_33

    .line 825
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 826
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    .line 827
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 828
    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$ConfigKey;->getConfigId()J

    move-result-wide v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 829
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/os/IPendingIntentRef;

    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$ConfigKey;->getUid()I

    move-result v9

    move-object v3, p1

    .line 828
    invoke-interface/range {v3 .. v9}, Landroid/os/IStatsd;->setBroadcastSubscriber(JJLandroid/os/IPendingIntentRef;I)V

    goto :goto_5f

    :cond_89
    return-void

    .line 822
    :goto_8a
    :try_start_8a
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_33

    throw p0
.end method

.method private registerAllDataFetchOperations(Landroid/os/IStatsd;)V
    .registers 6

    .line 787
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 788
    :try_start_3
    new-instance v1, Landroid/util/ArrayMap;

    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mDataFetchPirMap:Landroid/util/ArrayMap;

    invoke-direct {v1, p0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    .line 789
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_38

    .line 791
    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 792
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    .line 793
    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$ConfigKey;->getConfigId()J

    move-result-wide v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IPendingIntentRef;

    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$ConfigKey;->getUid()I

    move-result v1

    invoke-interface {p1, v2, v3, v0, v1}, Landroid/os/IStatsd;->setDataFetchOperation(JLandroid/os/IPendingIntentRef;I)V

    goto :goto_13

    :cond_37
    return-void

    :catchall_38
    move-exception p0

    .line 789
    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw p0
.end method

.method private registerAllPullers(Landroid/os/IStatsd;)V
    .registers 13

    .line 769
    iget-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 770
    :try_start_3
    new-instance v0, Landroid/util/ArrayMap;

    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mPullers:Landroid/util/ArrayMap;

    invoke-direct {v0, p0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    .line 771
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_4d

    .line 773
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 774
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/stats/StatsManagerService$PullerKey;

    .line 775
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/stats/StatsManagerService$PullerValue;

    .line 776
    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$PullerKey;->getUid()I

    move-result v3

    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$PullerKey;->getAtom()I

    move-result v4

    invoke-virtual {v0}, Lcom/android/server/stats/StatsManagerService$PullerValue;->getCoolDownMillis()J

    move-result-wide v5

    .line 777
    invoke-virtual {v0}, Lcom/android/server/stats/StatsManagerService$PullerValue;->getTimeoutMillis()J

    move-result-wide v7

    invoke-virtual {v0}, Lcom/android/server/stats/StatsManagerService$PullerValue;->getAdditiveFields()[I

    move-result-object v9

    invoke-virtual {v0}, Lcom/android/server/stats/StatsManagerService$PullerValue;->getCallback()Landroid/os/IPullAtomCallback;

    move-result-object v10

    move-object v2, p1

    .line 776
    invoke-interface/range {v2 .. v10}, Landroid/os/IStatsd;->registerPullAtomCallback(IIJJ[ILandroid/os/IPullAtomCallback;)V

    goto :goto_13

    :cond_48
    move-object v2, p1

    .line 779
    invoke-interface {v2}, Landroid/os/IStatsd;->allPullersFromBootRegistered()V

    return-void

    :catchall_4d
    move-exception v0

    move-object p0, v0

    .line 771
    :try_start_4f
    monitor-exit v1
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4d

    throw p0
.end method

.method private registerAllRestrictedMetricsChangedOperations(Landroid/os/IStatsd;)V
    .registers 11

    .line 839
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 841
    iget-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 843
    :try_start_8
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mRestrictedMetricsPirMap:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 844
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;

    new-instance v4, Landroid/util/ArrayMap;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArrayMap;

    invoke-direct {v4, v2}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :catchall_33
    move-exception v0

    move-object p0, v0

    goto :goto_8a

    .line 846
    :cond_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_8 .. :try_end_37} :catchall_33

    .line 849
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 850
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;

    .line 851
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 852
    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->getConfigId()J

    move-result-wide v4

    .line 853
    invoke-virtual {v1}, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->getConfigPackage()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/os/IPendingIntentRef;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object v3, p1

    .line 852
    invoke-interface/range {v3 .. v8}, Landroid/os/IStatsd;->setRestrictedMetricsChangedOperation(JLjava/lang/String;Landroid/os/IPendingIntentRef;I)[J

    goto :goto_5f

    :cond_89
    return-void

    .line 846
    :goto_8a
    :try_start_8a
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_33

    throw p0
.end method

.method private sayHiToStatsd(Landroid/os/IStatsd;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 749
    :cond_3
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 751
    :try_start_7
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->registerAllPullers(Landroid/os/IStatsd;)V

    .line 752
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->registerAllDataFetchOperations(Landroid/os/IStatsd;)V

    .line 753
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->registerAllActiveConfigsChangedOperations(Landroid/os/IStatsd;)V

    .line 754
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->registerAllBroadcastSubscribers(Landroid/os/IStatsd;)V

    .line 755
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->registerAllRestrictedMetricsChangedOperations(Landroid/os/IStatsd;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_16} :catch_1c
    .catchall {:try_start_7 .. :try_end_16} :catchall_1a

    .line 760
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1a
    move-exception p0

    goto :goto_27

    .line 758
    :catch_1c
    :try_start_1c
    const-string p0, "StatsManagerService"

    const-string p1, "StatsManager failed to (re-)register data with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_1a

    .line 760
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_27
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 761
    throw p0
.end method

.method private waitForStatsd()Landroid/os/IStatsd;
    .registers 5

    .line 695
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 696
    :try_start_3
    iget-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mStatsd:Landroid/os/IStatsd;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_f

    if-nez v1, :cond_18

    .line 698
    :try_start_7
    iget-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    const-wide/16 v2, 0x1388

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_e} :catch_11
    .catchall {:try_start_7 .. :try_end_e} :catchall_f

    goto :goto_18

    :catchall_f
    move-exception p0

    goto :goto_1c

    .line 700
    :catch_11
    :try_start_11
    const-string v1, "StatsManagerService"

    const-string v2, "wait for statsd interrupted"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    :cond_18
    :goto_18
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService;->mStatsd:Landroid/os/IStatsd;

    monitor-exit v0

    return-object p0

    .line 704
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_11 .. :try_end_1d} :catchall_f

    throw p0
.end method


# virtual methods
.method public addConfiguration(J[BLjava/lang/String;)V
    .registers 6

    .line 518
    new-instance v0, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda1;-><init>(J[B)V

    const-string p1, "addConfiguration"

    invoke-direct {p0, p4, p1, v0}, Lcom/android/server/stats/StatsManagerService;->executeWithStatsd(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/stats/StatsManagerService$StatsdAction;)V

    return-void
.end method

.method public addConfigurationFd(JLandroid/os/ParcelFileDescriptor;Ljava/lang/String;)V
    .registers 6

    .line 528
    new-instance v0, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda0;-><init>(JLandroid/os/ParcelFileDescriptor;)V

    const-string p1, "addConfigurationFd"

    invoke-direct {p0, p4, p1, v0}, Lcom/android/server/stats/StatsManagerService;->executeWithStatsd(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/stats/StatsManagerService$StatsdAction;)V

    return-void
.end method

.method public getData(JLjava/lang/String;)[B
    .registers 7

    .line 465
    invoke-direct {p0, p3}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 466
    iget-object p3, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/PowerManager;

    .line 467
    const-class v0, Lcom/android/server/stats/StatsManagerService;

    .line 468
    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 467
    invoke-virtual {p3, v1, v0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p3

    .line 469
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 470
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 471
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 473
    :try_start_23
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->waitForStatsd()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_38

    .line 475
    invoke-interface {p0, p1, p2, v0}, Landroid/os/IStatsd;->getData(JI)[B

    move-result-object p0
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_2d} :catch_36
    .catchall {:try_start_23 .. :try_end_2d} :catchall_34

    .line 481
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 482
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_34
    move-exception p0

    goto :goto_57

    :catch_36
    move-exception p0

    goto :goto_46

    .line 481
    :cond_38
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 482
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 484
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to connect to statsd to getData"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 478
    :goto_46
    :try_start_46
    const-string p1, "StatsManagerService"

    const-string p2, "Failed to getData with statsd"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_57
    .catchall {:try_start_46 .. :try_end_57} :catchall_34

    .line 481
    :goto_57
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 482
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 483
    throw p0
.end method

.method public getDataFd(JLjava/lang/String;Landroid/os/ParcelFileDescriptor;)V
    .registers 9

    .line 491
    :try_start_0
    invoke-direct {p0, p3}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 492
    iget-object p3, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/PowerManager;

    .line 493
    const-class v0, Lcom/android/server/stats/StatsManagerService;

    .line 494
    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 493
    invoke-virtual {p3, v1, v0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p3

    .line 495
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 496
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 497
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_3a

    .line 499
    :try_start_23
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->waitForStatsd()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_3e

    .line 502
    invoke-virtual {p4}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-static {p0, p1, p2, v0, v3}, Lcom/android/server/stats/StatsManagerService;->getDataFdFromStatsd(Landroid/os/IStatsd;JILjava/io/FileDescriptor;)V
    :try_end_30
    .catchall {:try_start_23 .. :try_end_30} :catchall_3c

    .line 506
    :try_start_30
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 507
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_3a

    .line 509
    :try_start_36
    invoke-virtual {p4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_63

    return-void

    :catchall_3a
    move-exception p0

    goto :goto_58

    :catchall_3c
    move-exception p0

    goto :goto_51

    .line 506
    :cond_3e
    :try_start_3e
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 507
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_3a

    if-eqz p4, :cond_49

    .line 509
    :try_start_46
    invoke-virtual {p4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_49} :catch_63

    .line 512
    :cond_49
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to connect to statsd to getDataFd"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 506
    :goto_51
    :try_start_51
    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 507
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 508
    throw p0
    :try_end_58
    .catchall {:try_start_51 .. :try_end_58} :catchall_3a

    :goto_58
    if-eqz p4, :cond_62

    .line 490
    :try_start_5a
    invoke-virtual {p4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_5e

    goto :goto_62

    :catchall_5e
    move-exception p1

    :try_start_5f
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_62
    :goto_62
    throw p0
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_5f .. :try_end_63} :catch_63

    :catch_63
    move-exception p0

    .line 510
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "IOException during getDataFd() call"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public getMetadata(Ljava/lang/String;)[B
    .registers 5

    .line 447
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 448
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 450
    :try_start_7
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->waitForStatsd()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_19

    .line 452
    invoke-interface {p0}, Landroid/os/IStatsd;->getMetadata()[B

    move-result-object p0
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_17
    .catchall {:try_start_7 .. :try_end_11} :catchall_15

    .line 458
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_15
    move-exception p0

    goto :goto_35

    :catch_17
    move-exception p0

    goto :goto_24

    :cond_19
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 460
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to connect to statsd to getMetadata"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 455
    :goto_24
    :try_start_24
    const-string p1, "StatsManagerService"

    const-string v2, "Failed to getMetadata with statsd"

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_35
    .catchall {:try_start_24 .. :try_end_35} :catchall_15

    .line 458
    :goto_35
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 459
    throw p0
.end method

.method public getRegisteredExperimentIds()[J
    .registers 5

    const/4 v0, 0x0

    .line 429
    invoke-direct {p0, v0}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 430
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 432
    :try_start_8
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->waitForStatsd()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_1a

    .line 434
    invoke-interface {p0}, Landroid/os/IStatsd;->getRegisteredExperimentIds()[J

    move-result-object p0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_12} :catch_18
    .catchall {:try_start_8 .. :try_end_12} :catchall_16

    .line 440
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_16
    move-exception p0

    goto :goto_36

    :catch_18
    move-exception p0

    goto :goto_25

    :cond_1a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 442
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Failed to connect to statsd to registerExperimentIds"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 437
    :goto_25
    :try_start_25
    const-string v2, "StatsManagerService"

    const-string v3, "Failed to getRegisteredExperimentIds with statsd"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_36
    .catchall {:try_start_25 .. :try_end_36} :catchall_16

    .line 440
    :goto_36
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 441
    throw p0
.end method

.method public querySql(Ljava/lang/String;I[BLandroid/os/IStatsQueryCallback;JLjava/lang/String;)V
    .registers 19

    .line 614
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v8

    .line 615
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->enforceRestrictedStatsPermission()V

    .line 616
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    .line 618
    :try_start_b
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->waitForStatsd()Landroid/os/IStatsd;

    move-result-object v0

    if-eqz v0, :cond_23

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    .line 620
    invoke-interface/range {v0 .. v8}, Landroid/os/IStatsd;->querySql(Ljava/lang/String;I[BLandroid/os/IStatsQueryCallback;JLjava/lang/String;I)V

    goto :goto_28

    :catchall_1d
    move-exception v0

    move-object p0, v0

    goto :goto_36

    :catch_20
    move-exception v0

    move-object p0, v0

    goto :goto_2c

    .line 629
    :cond_23
    const-string p0, "Could not connect to statsd from system server"

    invoke-interface {p4, p0}, Landroid/os/IStatsQueryCallback;->sendFailure(Ljava/lang/String;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_28} :catch_20
    .catchall {:try_start_b .. :try_end_28} :catchall_1d

    .line 634
    :goto_28
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 632
    :goto_2c
    :try_start_2c
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_36
    .catchall {:try_start_2c .. :try_end_36} :catchall_1d

    .line 634
    :goto_36
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 635
    throw p0
.end method

.method public registerPullAtomCallback(IJJ[ILandroid/os/IPullAtomCallback;)V
    .registers 25

    move-object/from16 v0, p0

    move/from16 v2, p1

    .line 225
    const-string v9, "Failed to access statsd to register puller for atom "

    invoke-direct {v0}, Lcom/android/server/stats/StatsManagerService;->enforceRegisterStatsPullAtomPermission()V

    if-nez p7, :cond_1f

    .line 227
    const-string v0, "StatsManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Puller callback is null for atom "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 230
    :cond_1f
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 231
    new-instance v3, Lcom/android/server/stats/StatsManagerService$PullerKey;

    invoke-direct {v3, v1, v2}, Lcom/android/server/stats/StatsManagerService$PullerKey;-><init>(II)V

    .line 232
    new-instance v10, Lcom/android/server/stats/StatsManagerService$PullerValue;

    move-wide/from16 v11, p2

    move-wide/from16 v13, p4

    move-object/from16 v15, p6

    move-object/from16 v16, p7

    invoke-direct/range {v10 .. v16}, Lcom/android/server/stats/StatsManagerService$PullerValue;-><init>(JJ[ILandroid/os/IPullAtomCallback;)V

    .line 237
    iget-object v4, v0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 238
    :try_start_38
    iget-object v5, v0, Lcom/android/server/stats/StatsManagerService;->mPullers:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    monitor-exit v4
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_73

    .line 241
    invoke-direct {v0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object v0

    if-nez v0, :cond_45

    return-void

    .line 246
    :cond_45
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v10

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    .line 248
    :try_start_51
    invoke-interface/range {v0 .. v8}, Landroid/os/IStatsd;->registerPullAtomCallback(IIJJ[ILandroid/os/IPullAtomCallback;)V
    :try_end_54
    .catch Landroid/os/RemoteException; {:try_start_51 .. :try_end_54} :catch_5a
    .catchall {:try_start_51 .. :try_end_54} :catchall_58

    .line 253
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_58
    move-exception v0

    goto :goto_6f

    .line 251
    :catch_5a
    :try_start_5a
    const-string v0, "StatsManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6b
    .catchall {:try_start_5a .. :try_end_6b} :catchall_58

    .line 253
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_6f
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 254
    throw v0

    :catchall_73
    move-exception v0

    .line 239
    :try_start_74
    monitor-exit v4
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_73

    throw v0
.end method

.method public removeActiveConfigsChangedOperation(Ljava/lang/String;)V
    .registers 7

    .line 355
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 356
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    .line 357
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 358
    iget-object v2, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 359
    :try_start_e
    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mActiveConfigsPirMap:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_37

    .line 362
    :try_start_18
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_24

    .line 364
    invoke-interface {p0, p1}, Landroid/os/IStatsd;->removeActiveConfigsChangedOperation(I)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_21} :catch_28
    .catchall {:try_start_18 .. :try_end_21} :catchall_22

    goto :goto_24

    :catchall_22
    move-exception p0

    goto :goto_33

    .line 369
    :cond_24
    :goto_24
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 367
    :catch_28
    :try_start_28
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to removeActiveConfigsChangedOperation with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catchall {:try_start_28 .. :try_end_2f} :catchall_22

    .line 369
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_33
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 370
    throw p0

    :catchall_37
    move-exception p0

    .line 360
    :try_start_38
    monitor-exit v2
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_37

    throw p0
.end method

.method public removeConfiguration(JLjava/lang/String;)V
    .registers 6

    .line 538
    invoke-direct {p0, p3}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 539
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p3

    .line 540
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 542
    :try_start_b
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->waitForStatsd()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 544
    invoke-interface {p0, p1, p2, p3}, Landroid/os/IStatsd;->removeConfiguration(JI)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_1a
    .catchall {:try_start_b .. :try_end_14} :catchall_18

    .line 551
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_18
    move-exception p0

    goto :goto_38

    :catch_1a
    move-exception p0

    goto :goto_27

    :cond_1c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 553
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to connect to statsd to removeConfig"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 548
    :goto_27
    :try_start_27
    const-string p1, "StatsManagerService"

    const-string p2, "Failed to removeConfiguration with statsd"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_38
    .catchall {:try_start_27 .. :try_end_38} :catchall_18

    .line 551
    :goto_38
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 552
    throw p0
.end method

.method public removeDataFetchOperation(JLjava/lang/String;)V
    .registers 9

    .line 310
    invoke-direct {p0, p3}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 311
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p3

    .line 312
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 313
    new-instance v2, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    invoke-direct {v2, p3, p1, p2}, Lcom/android/server/stats/StatsManagerService$ConfigKey;-><init>(IJ)V

    .line 314
    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 315
    :try_start_13
    iget-object v4, p0, Lcom/android/server/stats/StatsManagerService;->mDataFetchPirMap:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    monitor-exit v3
    :try_end_19
    .catchall {:try_start_13 .. :try_end_19} :catchall_38

    .line 318
    :try_start_19
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_25

    .line 320
    invoke-interface {p0, p1, p2, p3}, Landroid/os/IStatsd;->removeDataFetchOperation(JI)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_29
    .catchall {:try_start_19 .. :try_end_22} :catchall_23

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_34

    .line 325
    :cond_25
    :goto_25
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 323
    :catch_29
    :try_start_29
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to removeDataFetchOperation with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_23

    .line 325
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_34
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 326
    throw p0

    :catchall_38
    move-exception p0

    .line 316
    :try_start_39
    monitor-exit v3
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw p0
.end method

.method public removeRestrictedMetricsChangedOperation(JLjava/lang/String;)V
    .registers 11

    .line 587
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->enforceRestrictedStatsPermission()V

    .line 588
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 589
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 590
    new-instance v3, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;

    invoke-direct {v3, p3, p1, p2}, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;-><init>(Ljava/lang/String;J)V

    .line 591
    iget-object v4, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 592
    :try_start_13
    iget-object v5, p0, Lcom/android/server/stats/StatsManagerService;->mRestrictedMetricsPirMap:Landroid/util/ArrayMap;

    new-instance v6, Landroid/util/ArrayMap;

    invoke-direct {v6}, Landroid/util/ArrayMap;-><init>()V

    invoke-virtual {v5, v3, v6}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/ArrayMap;

    .line 594
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 595
    invoke-virtual {v5}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_35

    .line 596
    iget-object v5, p0, Lcom/android/server/stats/StatsManagerService;->mRestrictedMetricsPirMap:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    :catchall_33
    move-exception p0

    goto :goto_55

    .line 598
    :cond_35
    :goto_35
    monitor-exit v4
    :try_end_36
    .catchall {:try_start_13 .. :try_end_36} :catchall_33

    .line 600
    :try_start_36
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_42

    .line 602
    invoke-interface {p0, p1, p2, p3, v0}, Landroid/os/IStatsd;->removeRestrictedMetricsChangedOperation(JLjava/lang/String;I)V
    :try_end_3f
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3f} :catch_46
    .catchall {:try_start_36 .. :try_end_3f} :catchall_40

    goto :goto_42

    :catchall_40
    move-exception p0

    goto :goto_51

    .line 607
    :cond_42
    :goto_42
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 605
    :catch_46
    :try_start_46
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to removeRestrictedMetricsChangedOperation with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_40

    .line 607
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_51
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 608
    throw p0

    .line 598
    :goto_55
    :try_start_55
    monitor-exit v4
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_33

    throw p0
.end method

.method public setActiveConfigsChangedOperation(Landroid/app/PendingIntent;Ljava/lang/String;)[J
    .registers 8

    .line 332
    invoke-direct {p0, p2}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 333
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    .line 334
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 335
    new-instance v2, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;

    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v2, p1, v3}, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;-><init>(Landroid/app/PendingIntent;Landroid/content/Context;)V

    .line 337
    iget-object p1, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 338
    :try_start_15
    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mActiveConfigsPirMap:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    monitor-exit p1
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_43

    .line 341
    :try_start_1f
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_2f

    .line 343
    invoke-interface {p0, v2, p2}, Landroid/os/IStatsd;->setActiveConfigsChangedOperation(Landroid/os/IPendingIntentRef;I)[J

    move-result-object p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_29} :catch_33
    .catchall {:try_start_1f .. :try_end_29} :catchall_2d

    .line 348
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_2d
    move-exception p0

    goto :goto_3f

    :cond_2f
    :goto_2f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_3b

    .line 346
    :catch_33
    :try_start_33
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to setActiveConfigsChangedOperation with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_2d

    goto :goto_2f

    :goto_3b
    const/4 p0, 0x0

    .line 350
    new-array p0, p0, [J

    return-object p0

    .line 348
    :goto_3f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 349
    throw p0

    :catchall_43
    move-exception p0

    .line 339
    :try_start_44
    monitor-exit p1
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw p0
.end method

.method public setBroadcastSubscriber(JJLandroid/app/PendingIntent;Ljava/lang/String;)V
    .registers 13

    .line 376
    invoke-direct {p0, p6}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 377
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p6

    .line 378
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    move-object v0, p5

    .line 379
    new-instance p5, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;

    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p5, v0, v3}, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;-><init>(Landroid/app/PendingIntent;Landroid/content/Context;)V

    .line 380
    new-instance v0, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    invoke-direct {v0, p6, p1, p2}, Lcom/android/server/stats/StatsManagerService$ConfigKey;-><init>(IJ)V

    .line 382
    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 383
    :try_start_1b
    iget-object v4, p0, Lcom/android/server/stats/StatsManagerService;->mBroadcastSubscriberPirMap:Landroid/util/ArrayMap;

    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 384
    invoke-virtual {v4, v0, v5}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArrayMap;

    .line 385
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5, p5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    iget-object v5, p0, Lcom/android/server/stats/StatsManagerService;->mBroadcastSubscriberPirMap:Landroid/util/ArrayMap;

    invoke-virtual {v5, v0, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    monitor-exit v3
    :try_end_35
    .catchall {:try_start_1b .. :try_end_35} :catchall_55

    .line 389
    :try_start_35
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_42

    .line 391
    invoke-interface/range {p0 .. p6}, Landroid/os/IStatsd;->setBroadcastSubscriber(JJLandroid/os/IPendingIntentRef;I)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_3e} :catch_46
    .catchall {:try_start_35 .. :try_end_3e} :catchall_3f

    goto :goto_42

    :catchall_3f
    move-exception v0

    move-object p0, v0

    goto :goto_51

    .line 397
    :cond_42
    :goto_42
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 395
    :catch_46
    :try_start_46
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to setBroadcastSubscriber with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_3f

    .line 397
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_51
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 398
    throw p0

    :catchall_55
    move-exception v0

    move-object p0, v0

    .line 387
    :try_start_57
    monitor-exit v3
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_55

    throw p0
.end method

.method public setDataFetchOperation(JLandroid/app/PendingIntent;Ljava/lang/String;)V
    .registers 10

    .line 287
    invoke-direct {p0, p4}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 288
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p4

    .line 289
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 290
    new-instance v2, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;

    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v2, p3, v3}, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;-><init>(Landroid/app/PendingIntent;Landroid/content/Context;)V

    .line 291
    new-instance p3, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    invoke-direct {p3, p4, p1, p2}, Lcom/android/server/stats/StatsManagerService$ConfigKey;-><init>(IJ)V

    .line 293
    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 294
    :try_start_1a
    iget-object v4, p0, Lcom/android/server/stats/StatsManagerService;->mDataFetchPirMap:Landroid/util/ArrayMap;

    invoke-virtual {v4, p3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    monitor-exit v3
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_3f

    .line 297
    :try_start_20
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_2c

    .line 299
    invoke-interface {p0, p1, p2, v2, p4}, Landroid/os/IStatsd;->setDataFetchOperation(JLandroid/os/IPendingIntentRef;I)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_29} :catch_30
    .catchall {:try_start_20 .. :try_end_29} :catchall_2a

    goto :goto_2c

    :catchall_2a
    move-exception p0

    goto :goto_3b

    .line 304
    :cond_2c
    :goto_2c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 302
    :catch_30
    :try_start_30
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to setDataFetchOperation with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_2a

    .line 304
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_3b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 305
    throw p0

    :catchall_3f
    move-exception p0

    .line 295
    :try_start_40
    monitor-exit v3
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw p0
.end method

.method public setRestrictedMetricsChangedOperation(Landroid/app/PendingIntent;JLjava/lang/String;)[J
    .registers 13

    .line 559
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->enforceRestrictedStatsPermission()V

    .line 560
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    .line 561
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 562
    new-instance v4, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;

    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v4, p1, v0}, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;-><init>(Landroid/app/PendingIntent;Landroid/content/Context;)V

    .line 563
    new-instance p1, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;

    invoke-direct {p1, p4, p2, p3}, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;-><init>(Ljava/lang/String;J)V

    .line 565
    iget-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 566
    :try_start_1a
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mRestrictedMetricsPirMap:Landroid/util/ArrayMap;

    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    invoke-virtual {v0, p1, v2}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 568
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 569
    iget-object v2, p0, Lcom/android/server/stats/StatsManagerService;->mRestrictedMetricsPirMap:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    monitor-exit v1
    :try_end_34
    .catchall {:try_start_1a .. :try_end_34} :catchall_5b

    .line 572
    :try_start_34
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object v0

    if-eqz v0, :cond_47

    move-wide v1, p2

    move-object v3, p4

    .line 574
    invoke-interface/range {v0 .. v5}, Landroid/os/IStatsd;->setRestrictedMetricsChangedOperation(JLjava/lang/String;Landroid/os/IPendingIntentRef;I)[J

    move-result-object p0
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_40} :catch_4b
    .catchall {:try_start_34 .. :try_end_40} :catchall_44

    .line 580
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_44
    move-exception v0

    move-object p0, v0

    goto :goto_57

    :cond_47
    :goto_47
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_53

    .line 578
    :catch_4b
    :try_start_4b
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to setRestrictedMetricsChangedOperation with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_52
    .catchall {:try_start_4b .. :try_end_52} :catchall_44

    goto :goto_47

    :goto_53
    const/4 p0, 0x0

    .line 582
    new-array p0, p0, [J

    return-object p0

    .line 580
    :goto_57
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 581
    throw p0

    :catchall_5b
    move-exception v0

    move-object p0, v0

    .line 570
    :try_start_5d
    monitor-exit v1
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5b

    throw p0
.end method

.method setStatsCompanionService(Lcom/android/server/stats/StatsCompanionService;)V
    .registers 2

    .line 639
    iput-object p1, p0, Lcom/android/server/stats/StatsManagerService;->mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

    return-void
.end method

.method statsdNotReady()V
    .registers 3

    .line 739
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 740
    :try_start_4
    iput-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mStatsd:Landroid/os/IStatsd;

    .line 741
    monitor-exit v0

    return-void

    :catchall_8
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw p0
.end method

.method statsdReady(Landroid/os/IStatsd;)V
    .registers 4

    .line 725
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 726
    :try_start_3
    iput-object p1, p0, Lcom/android/server/stats/StatsManagerService;->mStatsd:Landroid/os/IStatsd;

    .line 727
    iget-object v1, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 728
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_f

    .line 729
    invoke-direct {p0, p1}, Lcom/android/server/stats/StatsManagerService;->sayHiToStatsd(Landroid/os/IStatsd;)V

    return-void

    :catchall_f
    move-exception p0

    .line 728
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public unregisterPullAtomCallback(I)V
    .registers 7

    .line 259
    const-string v0, "Failed to access statsd to unregister puller for atom "

    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->enforceRegisterStatsPullAtomPermission()V

    .line 260
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 261
    new-instance v2, Lcom/android/server/stats/StatsManagerService$PullerKey;

    invoke-direct {v2, v1, p1}, Lcom/android/server/stats/StatsManagerService$PullerKey;-><init>(II)V

    .line 265
    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 266
    :try_start_11
    iget-object v4, p0, Lcom/android/server/stats/StatsManagerService;->mPullers:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    monitor-exit v3
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_44

    .line 269
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-nez p0, :cond_1e

    return-void

    .line 274
    :cond_1e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 276
    :try_start_22
    invoke-interface {p0, v1, p1}, Landroid/os/IStatsd;->unregisterPullAtomCallback(II)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_25} :catch_2b
    .catchall {:try_start_22 .. :try_end_25} :catchall_29

    .line 280
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_29
    move-exception p0

    goto :goto_40

    .line 278
    :catch_2b
    :try_start_2b
    const-string p0, "StatsManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catchall {:try_start_2b .. :try_end_3c} :catchall_29

    .line 280
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_40
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 281
    throw p0

    :catchall_44
    move-exception p0

    .line 267
    :try_start_45
    monitor-exit v3
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_44

    throw p0
.end method

.method public unsetBroadcastSubscriber(JJLjava/lang/String;)V
    .registers 12

    .line 403
    invoke-direct {p0, p5}, Lcom/android/server/stats/StatsManagerService;->enforceDumpAndUsageStatsPermission(Ljava/lang/String;)V

    .line 404
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p5

    .line 405
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 406
    new-instance v0, Lcom/android/server/stats/StatsManagerService$ConfigKey;

    invoke-direct {v0, p5, p1, p2}, Lcom/android/server/stats/StatsManagerService$ConfigKey;-><init>(IJ)V

    .line 407
    iget-object v3, p0, Lcom/android/server/stats/StatsManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 408
    :try_start_13
    iget-object v4, p0, Lcom/android/server/stats/StatsManagerService;->mBroadcastSubscriberPirMap:Landroid/util/ArrayMap;

    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 409
    invoke-virtual {v4, v0, v5}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArrayMap;

    .line 410
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    invoke-virtual {v4}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_36

    .line 412
    iget-object v4, p0, Lcom/android/server/stats/StatsManagerService;->mBroadcastSubscriberPirMap:Landroid/util/ArrayMap;

    invoke-virtual {v4, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_36

    :catchall_33
    move-exception v0

    move-object p0, v0

    goto :goto_57

    .line 414
    :cond_36
    :goto_36
    monitor-exit v3
    :try_end_37
    .catchall {:try_start_13 .. :try_end_37} :catchall_33

    .line 416
    :try_start_37
    invoke-direct {p0}, Lcom/android/server/stats/StatsManagerService;->getStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    if-eqz p0, :cond_44

    .line 418
    invoke-interface/range {p0 .. p5}, Landroid/os/IStatsd;->unsetBroadcastSubscriber(JJI)V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_40} :catch_48
    .catchall {:try_start_37 .. :try_end_40} :catchall_41

    goto :goto_44

    :catchall_41
    move-exception v0

    move-object p0, v0

    goto :goto_53

    .line 423
    :cond_44
    :goto_44
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 421
    :catch_48
    :try_start_48
    const-string p0, "StatsManagerService"

    const-string p1, "Failed to unsetBroadcastSubscriber with statsd"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4f
    .catchall {:try_start_48 .. :try_end_4f} :catchall_41

    .line 423
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_53
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 424
    throw p0

    .line 414
    :goto_57
    :try_start_57
    monitor-exit v3
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_33

    throw p0
.end method
