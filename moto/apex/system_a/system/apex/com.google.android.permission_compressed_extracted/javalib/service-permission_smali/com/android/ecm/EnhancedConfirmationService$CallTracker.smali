.class Lcom/android/ecm/EnhancedConfirmationService$CallTracker;
.super Ljava/lang/Object;
.source "EnhancedConfirmationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/ecm/EnhancedConfirmationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallTracker"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;
    }
.end annotation


# static fields
.field private static final MAX_LOGGING_FREQUENCY_MS:J

.field private static final UNTRUSTED_CALL_STORAGE_TIME_MS:J


# instance fields
.field private final mCalls:Ljava/util/Map;

.field private mContext:Landroid/content/Context;

.field private final mLogCache:Ljava/util/Map;

.field private mPackageManager:Landroid/content/pm/PackageManager;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field final synthetic this$0:Lcom/android/ecm/EnhancedConfirmationService;


# direct methods
.method public static synthetic $r8$lambda$AEC0w_QrJvXgRJbkFHPSD8QYxFM(JLjava/util/Map$Entry;)Z
    .registers 5

    .line 819
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    invoke-virtual {v0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    iget-wide v0, p2, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->endTime:J

    cmp-long p0, v0, p0

    if-gez p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$Zp0n51z4gfS8QjQo7QGePXT79UY(JLjava/util/Map$Entry;)Z
    .registers 5

    .line 827
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long p0, v0, p0

    if-gez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetCallType(Lcom/android/ecm/EnhancedConfirmationService$CallTracker;Landroid/telecom/Call;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getCallType(Landroid/telecom/Call;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetDisplayName(Landroid/telecom/Call;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getDisplayName(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smgetPhoneNumber(Landroid/telecom/Call;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getPhoneNumber(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    const-wide/32 v0, 0x36ee80

    .line 599
    sput-wide v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->UNTRUSTED_CALL_STORAGE_TIME_MS:J

    const-wide/16 v0, 0x7530

    .line 602
    sput-wide v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->MAX_LOGGING_FREQUENCY_MS:J

    return-void
.end method

.method constructor <init>(Lcom/android/ecm/EnhancedConfirmationService;Landroid/content/Context;)V
    .registers 3

    .line 643
    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 605
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    .line 609
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mLogCache:Ljava/util/Map;

    .line 644
    iput-object p2, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mContext:Landroid/content/Context;

    .line 645
    const-class p1, Landroid/telephony/TelephonyManager;

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 646
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    return-void
.end method

.method private getCallType(Landroid/telecom/Call;)I
    .registers 5

    .line 721
    invoke-static {p1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getPhoneNumber(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 723
    :try_start_6
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v0}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v1
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_c} :catch_10

    if-eqz v1, :cond_10

    const/4 p0, 0x2

    return p0

    .line 731
    :catch_10
    :cond_10
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    .line 732
    invoke-static {}, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->callDetailsGetAssociatedUserApi2()Z

    move-result v2

    if-eqz v2, :cond_24

    .line 733
    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telecom/Call$Details;->getAssociatedUser()Landroid/os/UserHandle;

    move-result-object v1

    :cond_24
    if-eqz v0, :cond_2b

    .line 736
    invoke-direct {p0, v0, v1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->hasContactWithPhoneNumber(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    return p0

    .line 739
    :cond_2b
    invoke-static {p1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getDisplayName(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->hasContactWithDisplayName(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method

.method private static getDisplayName(Landroid/telecom/Call;)Ljava/lang/String;
    .registers 1

    .line 756
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telecom/Call$Details;->getCallerDisplayName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getOngoingCallOfType(I)Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;
    .registers 4

    .line 793
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    .line 794
    invoke-virtual {v0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->isFinished()Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->callType:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, p1, :cond_a

    return-object v0

    :cond_25
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getPhoneNumber(Landroid/telecom/Call;)Ljava/lang/String;
    .registers 4

    .line 745
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telecom/Call$Details;->getHandle()Landroid/net/Uri;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_24

    .line 746
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_12

    goto :goto_24

    .line 749
    :cond_12
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tel"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    return-object v0

    .line 752
    :cond_1f
    invoke-virtual {p0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    :goto_24
    return-object v0
.end method

.method private getUserContentResolver(Landroid/os/UserHandle;)Landroid/content/ContentResolver;
    .registers 3

    .line 789
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    return-object p0
.end method

.method private hasContactWithDisplayName(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 10

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 778
    :cond_4
    sget-object v2, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    .line 779
    const-string v1, "_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v3

    .line 781
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    .line 782
    invoke-direct {p0, p2}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getUserContentResolver(Landroid/os/UserHandle;)Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v6, 0x0

    .line 783
    const-string v4, "data1 = ?"

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_31

    .line 784
    :try_start_1d
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1
    :try_end_21
    .catchall {:try_start_1d .. :try_end_21} :catchall_25

    if-lez p1, :cond_31

    const/4 v0, 0x1

    goto :goto_31

    :catchall_25
    move-exception v0

    move-object p1, v0

    .line 782
    :try_start_27
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_30

    :catchall_2b
    move-exception v0

    move-object p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw p1

    :cond_31
    :goto_31
    if-eqz p0, :cond_36

    .line 785
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_36
    return v0
.end method

.method private hasContactWithPhoneNumber(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 763
    :cond_4
    sget-object v1, Landroid/provider/ContactsContract$PhoneLookup;->CONTENT_FILTER_URI:Landroid/net/Uri;

    .line 764
    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 763
    invoke-static {v1, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 765
    const-string v1, "display_name"

    const-string v2, "_id"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 769
    invoke-direct {p0, p2}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getUserContentResolver(Landroid/os/UserHandle;)Landroid/content/ContentResolver;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v1, p2, p2}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_33

    .line 770
    :try_start_21
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_29

    if-lez p1, :cond_33

    const/4 v0, 0x1

    goto :goto_33

    :catchall_29
    move-exception p1

    .line 769
    :try_start_2a
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_32
    throw p1

    :cond_33
    :goto_33
    if-eqz p0, :cond_38

    .line 771
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_38
    return v0
.end method

.method private logInCallRestrictionEvent(Ljava/lang/String;ILjava/lang/String;ZLcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;)V
    .registers 20

    move-object/from16 v2, p3

    move-object/from16 v0, p5

    .line 832
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallSettingBlockedLoggingEnabled()Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_bf

    .line 836
    :cond_c
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    iget-object v1, v1, Lcom/android/ecm/EnhancedConfirmationService;->mUntrustedCallRestrictedSettings:Landroid/util/ArraySet;

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    goto/16 :goto_bf

    .line 842
    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    move/from16 v4, p2

    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v1
    :try_end_20
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_20} :catch_bf

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_2c

    .line 847
    invoke-virtual {v0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->isFinished()Z

    move-result v5

    if-nez v5, :cond_2c

    move v5, v4

    goto :goto_2e

    :cond_2c
    move v5, v4

    move v4, v3

    :goto_2e
    if-eqz v4, :cond_6f

    .line 852
    iget-object v6, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->callType:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eqz v6, :cond_3a

    move v6, v5

    goto :goto_3b

    :cond_3a
    move v6, v3

    .line 853
    :goto_3b
    iget-boolean v7, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->incoming:Z

    .line 856
    iget-object v8, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_47
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    .line 857
    invoke-virtual {v9}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->isFinished()Z

    move-result v10

    if-nez v10, :cond_5a

    goto :goto_47

    .line 860
    :cond_5a
    iget-object v10, v9, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->caller:Ljava/lang/String;

    iget-object v11, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->caller:Ljava/lang/String;

    invoke-static {v10, v11}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_65

    goto :goto_47

    .line 863
    :cond_65
    iget-boolean v9, v9, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->blockedDuringCall:Z

    if-nez v9, :cond_6a

    goto :goto_47

    :cond_6a
    move v3, v5

    goto :goto_47

    :cond_6c
    move v5, v7

    move v7, v3

    goto :goto_72

    :cond_6f
    move v7, v3

    move v6, v5

    move v5, v7

    :goto_72
    if-eqz v4, :cond_77

    .line 870
    iget-object v0, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->caller:Ljava/lang/String;

    goto :goto_78

    :cond_77
    const/4 v0, 0x0

    .line 871
    :goto_78
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {p4 .. p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    filled-new-array {v0, v3, v2, v8, v9}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 872
    iget-object v3, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mLogCache:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 873
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 874
    sget-wide v10, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->MAX_LOGGING_FREQUENCY_MS:J

    sub-long v10, v8, v10

    if-eqz v3, :cond_ab

    .line 875
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    cmp-long v3, v12, v10

    if-lez v3, :cond_ab

    goto :goto_bf

    .line 878
    :cond_ab
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mLogCache:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x40a

    move/from16 v3, p4

    .line 880
    invoke-static/range {v0 .. v7}, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->write(IILjava/lang/String;ZZZZZ)V

    :catch_bf
    :goto_bf
    return-void
.end method


# virtual methods
.method public addCall(Landroid/telecom/Call;)V
    .registers 5

    .line 650
    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 653
    :cond_7
    invoke-virtual {p0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->pruneOldFinishedCalls()V

    .line 654
    invoke-virtual {p0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->pruneOldLogs()V

    .line 655
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telecom/Call$Details;->getId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    invoke-direct {v2, p0, p1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;-><init>(Lcom/android/ecm/EnhancedConfirmationService$CallTracker;Landroid/telecom/Call;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public endAllCalls()V
    .registers 3

    .line 691
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 692
    invoke-virtual {p0, v1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->endCall(Ljava/lang/String;)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public endCall(Ljava/lang/String;)V
    .registers 7

    .line 659
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    if-nez v0, :cond_b

    goto :goto_11

    .line 664
    :cond_b
    invoke-virtual {v0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_12

    :goto_11
    return-void

    .line 667
    :cond_12
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallSettingBlockedLoggingEnabled()Z

    move-result v1

    if-nez v1, :cond_1e

    .line 668
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 672
    :cond_1e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->endTime:J

    .line 673
    iget-object v1, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->callType:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_31

    .line 675
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 678
    :cond_31
    iget-boolean p1, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->ecmInteractionDuringCall:Z

    if-eqz p1, :cond_4c

    .line 679
    iget-wide v1, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->endTime:J

    iget-wide v3, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->startTime:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    const-wide/32 v3, 0x7fffffff

    .line 681
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p1, v1

    const/16 v1, 0x40b

    .line 682
    iget-boolean v0, v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->blockedDuringCall:Z

    invoke-static {v1, v0, p1}, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->write(IZI)V

    .line 686
    :cond_4c
    invoke-virtual {p0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->pruneOldFinishedCalls()V

    .line 687
    invoke-virtual {p0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->pruneOldLogs()V

    return-void
.end method

.method public isUntrustedCallOngoing()Z
    .registers 3

    .line 802
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallPackageInstallBlockingEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x2

    .line 806
    invoke-direct {p0, v0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getOngoingCallOfType(I)Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    move-result-object v0

    if-eqz v0, :cond_10

    return v1

    .line 810
    :cond_10
    invoke-direct {p0, v1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->getOngoingCallOfType(I)Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    move-result-object p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    return v1
.end method

.method public onEcmInteraction(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 13

    .line 698
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallSettingBlockedLoggingEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_42

    .line 703
    :cond_7
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;

    .line 704
    invoke-virtual {v6}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->isFinished()Z

    move-result v3

    if-eqz v3, :cond_26

    goto :goto_12

    :cond_26
    const/4 v7, 0x1

    .line 710
    iput-boolean v7, v6, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->ecmInteractionDuringCall:Z

    xor-int/lit8 v2, p4, 0x1

    .line 711
    iput-boolean v2, v6, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->blockedDuringCall:Z

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    .line 712
    invoke-direct/range {v1 .. v6}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->logInCallRestrictionEvent(Ljava/lang/String;ILjava/lang/String;ZLcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;)V

    move v2, v7

    goto :goto_12

    :cond_37
    if-nez v2, :cond_42

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    .line 715
    invoke-direct/range {v1 .. v6}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->logInCallRestrictionEvent(Ljava/lang/String;ILjava/lang/String;ZLcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;)V

    :cond_42
    :goto_42
    return-void
.end method

.method pruneOldFinishedCalls()V
    .registers 5

    .line 814
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallSettingBlockedLoggingEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 817
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->UNTRUSTED_CALL_STORAGE_TIME_MS:J

    sub-long/2addr v0, v2

    .line 818
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mCalls:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    new-instance v2, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$$ExternalSyntheticLambda0;-><init>(J)V

    invoke-interface {p0, v2}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method pruneOldLogs()V
    .registers 5

    .line 823
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallSettingBlockedLoggingEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 826
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->MAX_LOGGING_FREQUENCY_MS:J

    sub-long/2addr v0, v2

    .line 827
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->mLogCache:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    new-instance v2, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$$ExternalSyntheticLambda1;-><init>(J)V

    invoke-interface {p0, v2}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method
