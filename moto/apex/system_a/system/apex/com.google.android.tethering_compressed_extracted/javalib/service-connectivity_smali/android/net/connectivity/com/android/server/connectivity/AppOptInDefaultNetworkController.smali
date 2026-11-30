.class public Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;
.super Ljava/lang/Object;
.source "AppOptInDefaultNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;
    }
.end annotation


# static fields
.field public static final PER_USER_RANGE:I = 0x186a0

.field public static final PROPERTY_SATELLITE_DATA_OPTIMIZED:Ljava/lang/String; = "android.telephony.PROPERTY_SATELLITE_DATA_OPTIMIZED"

.field private static final TAG:Ljava/lang/String; = "AppOptInDefaultNetworkController"


# instance fields
.field private final mCallback:Ljava/util/function/Consumer;

.field private final mConnectivityServiceHandler:Landroid/os/Handler;

.field private final mContext:Landroid/content/Context;

.field private final mDefaultMessageRoleListener:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;

.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;

.field private final mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mOttSlicingUids:Ljava/util/Set;

.field private final mSatelliteDataOptInUids:Ljava/util/Set;

.field private final mSatelliteRoleSmsUids:Landroid/util/SparseArray;

.field private final mSupportConstrainedDataSatelliteOptIn:Z


# direct methods
.method public static synthetic $r8$lambda$YIfKe4QStYWf5lIAryqqrLdTJ8s(ILjava/lang/Integer;)Z
    .registers 3

    .line 531
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v0, 0x186a0

    div-int/2addr p1, v0

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLog(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreportAppOptInDefaultNetworkPolicies(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->reportAppOptInDefaultNetworkPolicies()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSatelliteRoleSmsUids(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;Landroid/os/UserHandle;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->updateSatelliteRoleSmsUids(Landroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;Ljava/util/function/Consumer;Landroid/os/Handler;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;",
            ">;>;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const/16 v1, 0x32

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->TAG:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 90
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    .line 97
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    .line 109
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mOttSlicingUids:Ljava/util/Set;

    .line 172
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mContext:Landroid/content/Context;

    .line 173
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;

    .line 174
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mDefaultMessageRoleListener:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;

    .line 175
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mCallback:Ljava/util/function/Consumer;

    .line 176
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    .line 177
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;->supportConstrainedDataSatelliteOptIn(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/function/Consumer;Landroid/os/Handler;)V
    .registers 6

    .line 140
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController-IA;)V

    invoke-direct {p0, p1, v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;Ljava/util/function/Consumer;Landroid/os/Handler;)V

    return-void
.end method

.method private addSatelliteDataOptInUid(Landroid/content/pm/PackageManager;Ljava/lang/String;I)Z
    .registers 5

    .line 397
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    if-eqz v0, :cond_15

    .line 398
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->isSatelliteDataOptimizedApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 399
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private buildAppOptInDefaultNetworkPolicies()Ljava/util/List;
    .registers 9

    .line 266
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 267
    :goto_7
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1d

    .line 268
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v0, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 270
    :cond_1d
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SmsRoleUids:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " Opt-InUids:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " ott-uids:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mOttSlicingUids:Ljava/util/Set;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 276
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    .line 277
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .line 278
    invoke-virtual {v3, v0}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 279
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-virtual {v3, v4}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 280
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mOttSlicingUids:Ljava/util/Set;

    invoke-virtual {v3, v4}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 282
    invoke-virtual {v3}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 283
    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    .line 284
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-interface {v6, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    .line 285
    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mOttSlicingUids:Ljava/util/Set;

    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v6, :cond_82

    or-int/lit8 v5, v5, 0x2

    :cond_82
    if-eqz v7, :cond_86

    or-int/lit8 v5, v5, 0x4

    .line 292
    :cond_86
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/ArraySet;

    if-nez v6, :cond_96

    .line 294
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 295
    invoke-virtual {v2, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 297
    :cond_96
    invoke-virtual {v6, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 301
    :cond_9a
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 302
    :goto_9f
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_ba

    .line 303
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    .line 304
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 305
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;

    invoke-direct {v4, v0, v3}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;-><init>(ILjava/util/Set;)V

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_9f

    :cond_ba
    return-object p0
.end method

.method private getPackageManagerForUid(I)Landroid/content/pm/PackageManager;
    .registers 2

    .line 441
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getPackageManagerForUser(Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    move-result-object p0

    return-object p0
.end method

.method private getPackageManagerForUser(Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;
    .registers 3

    .line 536
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    return-object p0
.end method

.method private getRoleSmsUidsWithSatellitePermission(Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/Set;
    .registers 6

    .line 183
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 184
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getPackageManagerForUser(Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 186
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 190
    invoke-direct {p0, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->isSatellitePermissionEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 191
    invoke-direct {p0, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getUidForPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)I

    move-result p2

    const/4 v2, -0x1

    if-eq p2, v2, :cond_f

    .line 193
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_30
    return-object v0

    .line 198
    :cond_31
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "package manager found null for user "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    return-object v0
.end method

.method private getSatelliteDataOptInUidsForUser(Landroid/content/pm/PackageManager;Ljava/util/List;)Ljava/util/Set;
    .registers 6

    .line 475
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 476
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 477
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_9

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    if-gez v2, :cond_1e

    goto :goto_9

    .line 478
    :cond_1e
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->isSatelliteDataOptimizedApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 479
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_32
    return-object v0
.end method

.method private getUidForPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)I
    .registers 5

    const/4 v0, -0x1

    if-nez p2, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    .line 216
    :try_start_5
    invoke-virtual {p1, p2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 217
    iget p0, p1, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_b} :catch_c

    return p0

    .line 219
    :catch_c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p1, "Unable to find uid for package: "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return v0
.end method

.method private isSatelliteDataOptimizedApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 8

    const/16 v0, 0x80

    const/4 v1, 0x0

    .line 506
    :try_start_3
    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 508
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->isSatelliteDataOptimizedMetaData(Landroid/os/Bundle;Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    return v2

    :cond_11
    const/16 v0, 0x284

    .line 511
    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    if-eqz p1, :cond_2f

    .line 514
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    if-eqz p1, :cond_2f

    .line 515
    array-length v0, p1

    move v3, v1

    :goto_1f
    if-ge v3, v0, :cond_2f

    aget-object v4, p1, v3

    .line 516
    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    invoke-direct {p0, v4, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->isSatelliteDataOptimizedMetaData(Landroid/os/Bundle;Ljava/lang/String;)Z

    move-result v4
    :try_end_29
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_29} :catch_2f

    if-eqz v4, :cond_2c

    return v2

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :catch_2f
    :cond_2f
    return v1
.end method

.method private isSatelliteDataOptimizedMetaData(Landroid/os/Bundle;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 489
    :cond_4
    const-string v1, "android.telephony.PROPERTY_SATELLITE_DATA_OPTIMIZED"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_d

    return v0

    .line 493
    :cond_d
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_1b

    check-cast p1, Ljava/lang/String;

    .line 494
    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p0, 0x1

    return p0

    .line 498
    :cond_1b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Wrong meta-data format: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return v0
.end method

.method private isSatellitePermissionEnabled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 3

    .line 206
    const-string p0, "android.permission.SATELLITE_COMMUNICATION"

    invoke-virtual {p1, p0, p2}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private removeSatelliteDataOptInUidsForUser(I)Z
    .registers 3

    .line 531
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-interface {p0, v0}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private reportAppOptInDefaultNetworkPolicies()V
    .registers 2

    .line 252
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mCallback:Ljava/util/function/Consumer;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->buildAppOptInDefaultNetworkPolicies()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private updateSatelliteRoleSmsUidListOnUserRemoval(I)Z
    .registers 5

    .line 317
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "user id removed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 318
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 319
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method private updateSatelliteRoleSmsUids(Landroid/os/UserHandle;)Z
    .registers 7

    .line 226
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1c

    .line 228
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid User Id for userHandle:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    return v2

    .line 233
    :cond_1c
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;

    const-string v3, "android.app.role.SMS"

    .line 234
    invoke-virtual {v1, v3, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;->getRoleHoldersAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v1

    .line 237
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 239
    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getRoleSmsUidsWithSatellitePermission(Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/Set;

    move-result-object p1

    .line 243
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    return v2

    .line 247
    :cond_3c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 4

    .line 571
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 572
    const-string v0, "AppOptInDefaultNetworkController:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 573
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SupportConstrainedDataSatelliteOptIn: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 576
    const-string v0, "Role-Sms Uids: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 577
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteRoleSmsUids:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 578
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 579
    const-string v0, "Opt-In Uids: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 580
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 581
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 582
    const-string v0, "OttSlicingUids: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 583
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mOttSlicingUids:Ljava/util/Set;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 584
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 585
    const-string v0, "Log:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 586
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->reverseDump(Ljava/io/PrintWriter;)V

    .line 587
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 588
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    return-void
.end method

.method public getCachedOptInUidsCount()I
    .registers 1

    .line 566
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method public onExternalApplicationsAvailable([Ljava/lang/String;)V
    .registers 12

    .line 411
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 412
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    if-nez v0, :cond_a

    goto :goto_63

    .line 413
    :cond_a
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 414
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p1, "No available external application."

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 418
    :cond_18
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    if-nez v0, :cond_2c

    .line 420
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p1, "UserManager not found."

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    return-void

    :cond_2c
    const/4 v1, 0x1

    .line 425
    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :cond_37
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/UserHandle;

    .line 426
    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getPackageManagerForUser(Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 427
    array-length v5, p1

    move v6, v2

    :goto_49
    if-ge v6, v5, :cond_37

    aget-object v7, p1, v6

    .line 428
    invoke-direct {p0, v4, v7}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getUidForPackage(Landroid/content/pm/PackageManager;Ljava/lang/String;)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_5b

    .line 429
    invoke-direct {p0, v4, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->addSatelliteDataOptInUid(Landroid/content/pm/PackageManager;Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_5b

    move v3, v1

    :cond_5b
    add-int/lit8 v6, v6, 0x1

    goto :goto_49

    :cond_5e
    if-eqz v3, :cond_63

    .line 435
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->reportAppOptInDefaultNetworkPolicies()V

    :cond_63
    :goto_63
    return-void
.end method

.method public onOttCallStateChanged(IZ)V
    .registers 6

    .line 551
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 552
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ott call uid received: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", isAdded: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 558
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mOttSlicingUids:Ljava/util/Set;

    if-eqz p2, :cond_2c

    .line 556
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 558
    :cond_2c
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 560
    :goto_33
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->reportAppOptInDefaultNetworkPolicies()V

    return-void
.end method

.method public onPackageAdded(Ljava/lang/String;I)V
    .registers 4

    .line 387
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 388
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    if-nez v0, :cond_a

    goto :goto_17

    .line 389
    :cond_a
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getPackageManagerForUid(I)Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->addSatelliteDataOptInUid(Landroid/content/pm/PackageManager;Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 390
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->reportAppOptInDefaultNetworkPolicies()V

    :cond_17
    :goto_17
    return-void
.end method

.method public onPackageRemoved(Ljava/lang/String;I)V
    .registers 9

    .line 451
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 452
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    if-nez v0, :cond_a

    goto :goto_39

    .line 455
    :cond_a
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getPackageManagerForUid(I)Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 456
    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 458
    array-length v2, v1

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v2, :cond_2a

    aget-object v4, v1, v3

    .line 459
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_27

    invoke-direct {p0, v0, v4}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->isSatelliteDataOptimizedApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_39

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 466
    :cond_2a
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    .line 468
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->reportAppOptInDefaultNetworkPolicies()V

    :cond_39
    :goto_39
    return-void
.end method

.method public onUserAddedWithInstalledPackageList(Landroid/os/UserHandle;Ljava/util/List;)V
    .registers 7

    .line 336
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 338
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getPackageManagerForUser(Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 341
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->updateSatelliteRoleSmsUids(Landroid/os/UserHandle;)Z

    move-result v1

    .line 344
    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    if-eqz v2, :cond_3d

    .line 346
    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->getSatelliteDataOptInUidsForUser(Landroid/content/pm/PackageManager;Ljava/util/List;)Ljava/util/Set;

    move-result-object p2

    .line 347
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_3d

    .line 348
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Add SatelliteDataOptInUids for user "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 350
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSatelliteDataOptInUids:Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x1

    goto :goto_3e

    :cond_3d
    const/4 p1, 0x0

    :goto_3e
    if-nez v1, :cond_44

    if-eqz p1, :cond_43

    goto :goto_44

    :cond_43
    return-void

    .line 355
    :cond_44
    :goto_44
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->reportAppOptInDefaultNetworkPolicies()V

    return-void
.end method

.method public onUserRemoved(Landroid/os/UserHandle;)V
    .registers 4

    .line 365
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 367
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->updateSatelliteRoleSmsUidListOnUserRemoval(I)Z

    move-result v0

    .line 369
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mSupportConstrainedDataSatelliteOptIn:Z

    if-eqz v1, :cond_1a

    .line 371
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->removeSatelliteDataOptInUidsForUser(I)Z

    move-result p1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    if-nez v0, :cond_21

    if-eqz p1, :cond_20

    goto :goto_21

    :cond_20
    return-void

    .line 376
    :cond_21
    :goto_21
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->reportAppOptInDefaultNetworkPolicies()V

    return-void
.end method

.method public start()V
    .registers 1

    .line 312
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->mDefaultMessageRoleListener:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->register()V

    return-void
.end method
