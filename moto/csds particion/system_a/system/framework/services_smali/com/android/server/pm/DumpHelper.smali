.class final Lcom/android/server/pm/DumpHelper;
.super Ljava/lang/Object;
.source "DumpHelper.java"


# instance fields
.field private final mAvailableFeatures:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/FeatureInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

.field private final mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

.field private final mInstallerService:Lcom/android/server/pm/PackageInstallerService;

.field private final mKnownPackages:Lcom/android/server/pm/KnownPackages;

.field private final mPerUidReadTimeouts:[Landroid/os/incremental/PerUidReadTimeouts;

.field private final mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

.field private final mProtectedBroadcasts:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mRequiredVerifierPackages:[Ljava/lang/String;

.field private final mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

.field private final mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

.field final sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

.field final sPmsExt:Lcom/mediatek/server/pm/PmsExt;


# direct methods
.method public static synthetic $r8$lambda$m4jNxRY74ZLb_Qhn1z5qrJf1Fyw(Ljava/io/PrintWriter;Ljava/lang/Integer;Landroid/util/SparseArray;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/DumpHelper;->lambda$doDump$0(Ljava/io/PrintWriter;Ljava/lang/Integer;Landroid/util/SparseArray;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Lcom/android/server/pm/StorageEventHelper;Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;Lcom/android/server/pm/PackageInstallerService;[Ljava/lang/String;Lcom/android/server/pm/KnownPackages;Lcom/android/server/pm/ChangedPackagesTracker;Landroid/util/ArrayMap;Landroid/util/ArraySet;[Landroid/os/incremental/PerUidReadTimeouts;Lcom/android/server/pm/SnapshotStatistics;)V
    .registers 13
    .param p1, "permissionManager"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
    .param p2, "storageEventHelper"    # Lcom/android/server/pm/StorageEventHelper;
    .param p3, "domainVerificationManager"    # Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;
    .param p4, "installerService"    # Lcom/android/server/pm/PackageInstallerService;
    .param p5, "requiredVerifierPackages"    # [Ljava/lang/String;
    .param p6, "knownPackages"    # Lcom/android/server/pm/KnownPackages;
    .param p7, "changedPackagesTracker"    # Lcom/android/server/pm/ChangedPackagesTracker;
    .param p10, "perUidReadTimeouts"    # [Landroid/os/incremental/PerUidReadTimeouts;
    .param p11, "snapshotStatistics"    # Lcom/android/server/pm/SnapshotStatistics;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/permission/PermissionManagerServiceInternal;",
            "Lcom/android/server/pm/StorageEventHelper;",
            "Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;",
            "Lcom/android/server/pm/PackageInstallerService;",
            "[",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/KnownPackages;",
            "Lcom/android/server/pm/ChangedPackagesTracker;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/FeatureInfo;",
            ">;",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;[",
            "Landroid/os/incremental/PerUidReadTimeouts;",
            "Lcom/android/server/pm/SnapshotStatistics;",
            ")V"
        }
    .end annotation

    .line 85
    .local p8, "availableFeatures":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/content/pm/FeatureInfo;>;"
    .local p9, "protectedBroadcasts":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    invoke-static {}, Lcom/mediatek/server/MtkSystemServer;->getInstance()Lcom/mediatek/server/MtkSystemServer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/DumpHelper;->sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

    .line 73
    invoke-static {}, Lcom/mediatek/server/MtkSystemServiceFactory;->getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/server/MtkSystemServiceFactory;->makePmsExt()Lcom/mediatek/server/pm/PmsExt;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/DumpHelper;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    .line 86
    iput-object p1, p0, Lcom/android/server/pm/DumpHelper;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    .line 87
    iput-object p2, p0, Lcom/android/server/pm/DumpHelper;->mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    .line 88
    iput-object p3, p0, Lcom/android/server/pm/DumpHelper;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    .line 89
    iput-object p4, p0, Lcom/android/server/pm/DumpHelper;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    .line 90
    iput-object p5, p0, Lcom/android/server/pm/DumpHelper;->mRequiredVerifierPackages:[Ljava/lang/String;

    .line 91
    iput-object p6, p0, Lcom/android/server/pm/DumpHelper;->mKnownPackages:Lcom/android/server/pm/KnownPackages;

    .line 92
    iput-object p7, p0, Lcom/android/server/pm/DumpHelper;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    .line 93
    iput-object p8, p0, Lcom/android/server/pm/DumpHelper;->mAvailableFeatures:Landroid/util/ArrayMap;

    .line 94
    iput-object p9, p0, Lcom/android/server/pm/DumpHelper;->mProtectedBroadcasts:Landroid/util/ArraySet;

    .line 95
    iput-object p10, p0, Lcom/android/server/pm/DumpHelper;->mPerUidReadTimeouts:[Landroid/os/incremental/PerUidReadTimeouts;

    .line 96
    iput-object p11, p0, Lcom/android/server/pm/DumpHelper;->mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

    .line 97
    return-void
.end method

.method private dumpAvailableFeaturesProto(Landroid/util/proto/ProtoOutputStream;)V
    .registers 7
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 713
    iget-object v0, p0, Lcom/android/server/pm/DumpHelper;->mAvailableFeatures:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 714
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_1c

    .line 715
    iget-object v2, p0, Lcom/android/server/pm/DumpHelper;->mAvailableFeatures:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/FeatureInfo;

    const-wide v3, 0x20b00000004L

    invoke-virtual {v2, p1, v3, v4}, Landroid/content/pm/FeatureInfo;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 714
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1c
    nop

    .line 717
    .end local v1    # "i":I
    return-void
.end method

.method private dumpProto(Lcom/android/server/pm/Computer;Ljava/io/FileDescriptor;)V
    .registers 18
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p2, "fd"    # Ljava/io/FileDescriptor;

    .line 671
    move-object v0, p0

    move-object/from16 v1, p1

    new-instance v2, Landroid/util/proto/ProtoOutputStream;

    move-object/from16 v3, p2

    invoke-direct {v2, v3}, Landroid/util/proto/ProtoOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 673
    .local v2, "proto":Landroid/util/proto/ProtoOutputStream;
    iget-object v4, v0, Lcom/android/server/pm/DumpHelper;->mRequiredVerifierPackages:[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_f
    const-wide/32 v8, 0x10000000

    const-wide v12, 0x10900000001L

    if-ge v7, v5, :cond_3b

    aget-object v14, v4, v7

    .line 674
    .local v14, "requiredVerifierPackage":Ljava/lang/String;
    nop

    .line 675
    const-wide v10, 0x10b00000001L

    invoke-virtual {v2, v10, v11}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v10

    .line 676
    .local v10, "requiredVerifierPackageToken":J
    invoke-virtual {v2, v12, v13, v14}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 678
    nop

    .line 680
    invoke-interface {v1, v14, v8, v9, v6}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v8

    .line 678
    const-wide v12, 0x10500000002L

    invoke-virtual {v2, v12, v13, v8}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 684
    invoke-virtual {v2, v10, v11}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 673
    .end local v10    # "requiredVerifierPackageToken":J
    .end local v14    # "requiredVerifierPackage":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_f

    .line 687
    :cond_3b
    iget-object v4, v0, Lcom/android/server/pm/DumpHelper;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    invoke-interface {v4}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->getProxy()Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;

    move-result-object v4

    .line 688
    .local v4, "proxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    invoke-interface {v4}, Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;->getComponentName()Landroid/content/ComponentName;

    move-result-object v5

    .line 689
    .local v5, "verifierComponent":Landroid/content/ComponentName;
    if-eqz v5, :cond_68

    .line 690
    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 691
    .local v7, "verifierPackageName":Ljava/lang/String;
    nop

    .line 692
    const-wide v10, 0x10b00000002L

    invoke-virtual {v2, v10, v11}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v10

    .line 693
    .local v10, "verifierPackageToken":J
    invoke-virtual {v2, v12, v13, v7}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 694
    nop

    .line 696
    invoke-interface {v1, v7, v8, v9, v6}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v6

    .line 694
    const-wide v8, 0x10500000002L

    invoke-virtual {v2, v8, v9, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 700
    invoke-virtual {v2, v10, v11}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 703
    .end local v7    # "verifierPackageName":Ljava/lang/String;
    .end local v10    # "verifierPackageToken":J
    :cond_68
    invoke-interface {v1, v2}, Lcom/android/server/pm/Computer;->dumpSharedLibrariesProto(Landroid/util/proto/ProtoOutputStream;)V

    .line 704
    invoke-direct {p0, v2}, Lcom/android/server/pm/DumpHelper;->dumpAvailableFeaturesProto(Landroid/util/proto/ProtoOutputStream;)V

    .line 705
    invoke-interface {v1, v2}, Lcom/android/server/pm/Computer;->dumpPackagesProto(Landroid/util/proto/ProtoOutputStream;)V

    .line 706
    invoke-interface {v1, v2}, Lcom/android/server/pm/Computer;->dumpSharedUsersProto(Landroid/util/proto/ProtoOutputStream;)V

    .line 707
    invoke-static {v2}, Lcom/android/server/pm/PackageManagerServiceUtils;->dumpCriticalInfo(Landroid/util/proto/ProtoOutputStream;)V

    .line 708
    invoke-virtual {v2}, Landroid/util/proto/ProtoOutputStream;->flush()V

    .line 709
    return-void
.end method

.method private static synthetic lambda$doDump$0(Ljava/io/PrintWriter;Ljava/lang/Integer;Landroid/util/SparseArray;)V
    .registers 12
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "sequenceNumber"    # Ljava/lang/Integer;
    .param p2, "values"    # Landroid/util/SparseArray;

    .line 492
    const-string v0, "  Sequence number="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 493
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 494
    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 495
    .local v0, "numChangedPackages":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    if-ge v1, v0, :cond_5e

    .line 496
    invoke-virtual {p2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/SparseArray;

    .line 497
    .local v2, "changes":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    const-string v3, "  User "

    invoke-virtual {p0, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 498
    invoke-virtual {p2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/io/PrintWriter;->print(I)V

    .line 499
    const-string v3, ":"

    invoke-virtual {p0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 500
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    .line 501
    .local v3, "numChanges":I
    const-string v4, "    "

    if-nez v3, :cond_37

    .line 502
    invoke-virtual {p0, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 503
    const-string v4, "No packages changed"

    invoke-virtual {p0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_5b

    .line 505
    :cond_37
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_38
    if-ge v5, v3, :cond_5b

    .line 506
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 507
    .local v6, "pkgName":Ljava/lang/String;
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v7

    .line 508
    .local v7, "userSequenceNumber":I
    invoke-virtual {p0, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 509
    const-string/jumbo v8, "seq="

    invoke-virtual {p0, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 510
    invoke-virtual {p0, v7}, Ljava/io/PrintWriter;->print(I)V

    .line 511
    const-string v8, ", package="

    invoke-virtual {p0, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 512
    invoke-virtual {p0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 505
    .end local v6    # "pkgName":Ljava/lang/String;
    .end local v7    # "userSequenceNumber":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_38

    .line 495
    .end local v2    # "changes":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v3    # "numChanges":I
    .end local v5    # "j":I
    :cond_5b
    :goto_5b
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_5e
    nop

    .line 516
    .end local v1    # "i":I
    return-void
.end method

.method private printHelp(Ljava/io/PrintWriter;)V
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 627
    const-string v0, "Package manager dump options:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 628
    const-string v0, "  [-h] [-f] [--checkin] [--all-components] [cmd] ..."

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 629
    const-string v0, "    --checkin: dump for a checkin"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 630
    const-string v0, "    -f: print details of intent filters"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 631
    const-string v0, "    -h: print this help"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 632
    const-string v0, "    --proto: dump data to proto"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 633
    const-string v0, "    --all-components: include all component names in package dump"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 634
    const-string v0, "    --include-apex: includes the apex packages in package dump"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 635
    const-string v0, "  cmd may be one of:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 636
    const-string v0, "    apex: list active APEXes and APEX session state"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 637
    const-string v0, "    l[ibraries]: list known shared libraries"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 638
    const-string v0, "    f[eatures]: list device features"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 639
    const-string v0, "    k[eysets]: print known keysets"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 640
    const-string v0, "    r[esolvers] [activity|service|receiver|content]: dump intent resolvers"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 641
    const-string v0, "    perm[issions]: dump permissions"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 642
    const-string v0, "    permission [name ...]: dump declaration and use of given permission"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 643
    const-string v0, "    pref[erred]: print preferred package settings"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 644
    const-string v0, "    preferred-xml [--full]: print preferred package settings as xml"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 645
    const-string v0, "    prov[iders]: dump content providers"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 646
    const-string v0, "    p[ackages]: dump installed packages"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 647
    const-string v0, "    q[ueries]: dump app queryability calculations"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 648
    const-string v0, "    s[hared-users] [noperm]: dump shared user IDs"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 649
    const-string v0, "    m[essages]: print collected runtime messages"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 650
    const-string v0, "    v[erifiers]: print package verifier info"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 651
    const-string v0, "    d[omain-preferred-apps]: print domains preferred apps"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 652
    const-string v0, "    i[ntent-filter-verifiers]|ifv: print intent filter verifier info"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 653
    const-string v0, "    t[imeouts]: print read timeouts for known digesters"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 654
    const-string v0, "    version: print database version info"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 655
    const-string v0, "    write: write current settings now"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 656
    const-string v0, "    installs: details about install sessions"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 657
    const-string v0, "    check-permission <permission> <package> [<user>]: does pkg hold perm?"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 658
    const-string v0, "    dexopt: dump dexopt state"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 659
    const-string v0, "    compiler-stats: dump compiler statistics"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 660
    const-string v0, "    service-permissions: dump permissions required by services"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 661
    const-string v0, "    snapshot [--full|--brief]: dump snapshot statistics"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 662
    const-string v0, "    protected-broadcasts: print list of protected broadcast actions"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 663
    const-string v0, "    known-packages: dump known packages"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 664
    const-string v0, "    changes: dump the packages that have been changed"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 665
    const-string v0, "    frozen: dump the frozen packages"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 666
    const-string v0, "    volumes: dump the loaded volumes"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 667
    const-string v0, "    <package.name>: info about given package"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 668
    return-void
.end method


# virtual methods
.method public doDump(Lcom/android/server/pm/Computer;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 29
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p2, "fd"    # Ljava/io/FileDescriptor;
    .param p3, "pw"    # Ljava/io/PrintWriter;
    .param p4, "args"    # [Ljava/lang/String;
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 101
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v15, p3

    move-object/from16 v13, p4

    new-instance v0, Lcom/android/server/pm/DumpState;

    invoke-direct {v0}, Lcom/android/server/pm/DumpState;-><init>()V

    move-object v14, v0

    .line 102
    .local v14, "dumpState":Lcom/android/server/pm/DumpState;
    const/4 v2, 0x0

    .line 104
    .local v2, "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 105
    .local v0, "opti":I
    :goto_12
    array-length v3, v13

    const/16 v4, 0x8

    const/4 v5, 0x2

    const/4 v10, 0x0

    const/4 v6, 0x1

    if-ge v0, v3, :cond_9c

    .line 106
    aget-object v3, v13, v0

    .line 107
    .local v3, "opt":Ljava/lang/String;
    if-eqz v3, :cond_9c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_9c

    invoke-virtual {v3, v10}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v11, 0x2d

    if-eq v7, v11, :cond_2e

    .line 108
    goto/16 :goto_9c

    .line 110
    :cond_2e
    add-int/lit8 v0, v0, 0x1

    .line 112
    const-string v7, "-a"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_39

    goto :goto_9a

    .line 114
    :cond_39
    const-string v7, "-h"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_45

    .line 115
    invoke-direct {v1, v15}, Lcom/android/server/pm/DumpHelper;->printHelp(Ljava/io/PrintWriter;)V

    .line 116
    return-void

    .line 117
    :cond_45
    const-string v7, "--checkin"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_51

    .line 118
    invoke-virtual {v14, v6}, Lcom/android/server/pm/DumpState;->setCheckIn(Z)V

    goto :goto_9a

    .line 119
    :cond_51
    const-string v7, "--all-components"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5d

    .line 120
    invoke-virtual {v14, v5}, Lcom/android/server/pm/DumpState;->setOptionEnabled(I)V

    goto :goto_9a

    .line 121
    :cond_5d
    const-string v5, "-f"

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_69

    .line 122
    invoke-virtual {v14, v6}, Lcom/android/server/pm/DumpState;->setOptionEnabled(I)V

    goto :goto_9a

    .line 123
    :cond_69
    const-string v5, "--include-apex"

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_75

    .line 124
    invoke-virtual {v14, v4}, Lcom/android/server/pm/DumpState;->setOptionEnabled(I)V

    goto :goto_9a

    .line 125
    :cond_75
    const-string v4, "--proto"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_81

    .line 126
    invoke-direct/range {p0 .. p2}, Lcom/android/server/pm/DumpHelper;->dumpProto(Lcom/android/server/pm/Computer;Ljava/io/FileDescriptor;)V

    .line 127
    return-void

    .line 129
    :cond_81
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown argument: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "; use -h for help"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 131
    .end local v3    # "opt":Ljava/lang/String;
    :goto_9a
    goto/16 :goto_12

    .line 134
    :cond_9c
    :goto_9c
    array-length v3, v13

    const/high16 v12, 0x80000

    const v5, 0x8000

    const/16 v4, 0x2000

    if-ge v0, v3, :cond_4ec

    .line 135
    aget-object v3, v13, v0

    .line 136
    .local v3, "cmd":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    .line 138
    const-string v10, "android"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4e2

    const-string v10, "."

    invoke-virtual {v3, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_be

    const/high16 v17, 0x200000

    goto/16 :goto_4e4

    .line 143
    :cond_be
    const-string v10, "check-permission"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11b

    .line 144
    array-length v4, v13

    if-lt v0, v4, :cond_cf

    .line 145
    const-string v4, "Error: check-permission missing permission argument"

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 146
    return-void

    .line 148
    :cond_cf
    aget-object v4, v13, v0

    .line 149
    .local v4, "perm":Ljava/lang/String;
    add-int/2addr v0, v6

    .line 150
    array-length v5, v13

    if-lt v0, v5, :cond_db

    .line 151
    const-string v5, "Error: check-permission missing package argument"

    invoke-virtual {v15, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 152
    return-void

    .line 155
    :cond_db
    aget-object v5, v13, v0

    .line 156
    .local v5, "pkg":Ljava/lang/String;
    add-int/2addr v6, v0

    .line 157
    .end local v0    # "opti":I
    .local v6, "opti":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v7

    .line 158
    .local v7, "user":I
    array-length v0, v13

    if-ge v6, v0, :cond_109

    .line 160
    :try_start_e9
    aget-object v0, v13, v6

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_ef
    .catch Ljava/lang/NumberFormatException; {:try_start_e9 .. :try_end_ef} :catch_f1

    move v7, v0

    .line 165
    goto :goto_109

    .line 161
    :catch_f1
    move-exception v0

    .line 162
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Error: check-permission user argument is not a number: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v11, v13, v6

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 164
    return-void

    .line 169
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_109
    :goto_109
    const-wide/16 v10, -0x1

    invoke-interface {v8, v5, v10, v11}, Lcom/android/server/pm/Computer;->resolveInternalPackageName(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    .line 172
    .end local v5    # "pkg":Ljava/lang/String;
    .local v0, "pkg":Ljava/lang/String;
    iget-object v5, v1, Lcom/android/server/pm/DumpHelper;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    const-string v10, "default:0"

    invoke-interface {v5, v0, v4, v10, v7}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->checkPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v15, v5}, Ljava/io/PrintWriter;->println(I)V

    .line 174
    return-void

    .line 175
    .end local v4    # "perm":Ljava/lang/String;
    .end local v6    # "opti":I
    .end local v7    # "user":I
    .local v0, "opti":I
    :cond_11b
    const-string/jumbo v10, "l"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4dc

    const-string/jumbo v10, "libraries"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_131

    const/high16 v17, 0x200000

    goto/16 :goto_4de

    .line 177
    :cond_131
    const-string v10, "f"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4d5

    const-string v10, "features"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_145

    const/high16 v17, 0x200000

    goto/16 :goto_4d7

    .line 179
    :cond_145
    const-string/jumbo v10, "r"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v18

    const-string/jumbo v7, "s"

    if-nez v18, :cond_44d

    const-string/jumbo v11, "resolvers"

    invoke-virtual {v11, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_160

    const/16 v11, 0x200

    const/high16 v17, 0x200000

    goto/16 :goto_451

    .line 203
    :cond_160
    const-string/jumbo v10, "perm"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_442

    const-string/jumbo v10, "permissions"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_176

    const/16 v11, 0x200

    goto/16 :goto_444

    .line 205
    :cond_176
    const-string/jumbo v10, "permission"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1a3

    .line 206
    array-length v7, v13

    if-lt v0, v7, :cond_188

    .line 207
    const-string v4, "Error: permission requires permission name"

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 208
    return-void

    .line 210
    :cond_188
    new-instance v7, Landroid/util/ArraySet;

    invoke-direct {v7}, Landroid/util/ArraySet;-><init>()V

    move-object v2, v7

    .line 211
    :goto_18e
    array-length v7, v13

    if-ge v0, v7, :cond_199

    .line 212
    aget-object v7, v13, v0

    invoke-virtual {v2, v7}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 213
    add-int/lit8 v0, v0, 0x1

    goto :goto_18e

    .line 215
    :cond_199
    const/16 v7, 0x1c0

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move-object v12, v2

    const/high16 v17, 0x200000

    goto/16 :goto_4ef

    .line 217
    :cond_1a3
    const-string/jumbo v10, "pref"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_437

    const-string/jumbo v10, "preferred"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1b9

    const/16 v11, 0x200

    goto/16 :goto_439

    .line 219
    :cond_1b9
    const-string/jumbo v10, "preferred-xml"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "--full"

    if-eqz v10, :cond_1e0

    .line 220
    invoke-virtual {v14, v4}, Lcom/android/server/pm/DumpState;->setDump(I)V

    .line 221
    array-length v7, v13

    if-ge v0, v7, :cond_1dc

    aget-object v7, v13, v0

    invoke-virtual {v11, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1dc

    .line 222
    invoke-virtual {v14, v6}, Lcom/android/server/pm/DumpState;->setFullPreferred(Z)V

    .line 223
    add-int/lit8 v0, v0, 0x1

    move-object v12, v2

    const/high16 v17, 0x200000

    goto/16 :goto_4ef

    .line 221
    :cond_1dc
    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 225
    :cond_1e0
    const-string v10, "d"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_42c

    const-string v10, "domain-preferred-apps"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1f4

    const/16 v11, 0x200

    goto/16 :goto_42e

    .line 227
    :cond_1f4
    const-string/jumbo v10, "p"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_421

    const-string/jumbo v10, "packages"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_20a

    const/16 v11, 0x200

    goto/16 :goto_423

    .line 229
    :cond_20a
    const-string/jumbo v10, "q"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_416

    const-string/jumbo v10, "queries"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_220

    const/16 v11, 0x200

    goto/16 :goto_418

    .line 231
    :cond_220
    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3f3

    const-string/jumbo v7, "shared-users"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_235

    const/high16 v7, 0x200000

    const/16 v11, 0x200

    goto/16 :goto_3f7

    .line 236
    :cond_235
    const-string/jumbo v7, "prov"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3e6

    const-string/jumbo v7, "providers"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_24d

    const/high16 v7, 0x200000

    const/16 v11, 0x200

    goto/16 :goto_3ea

    .line 238
    :cond_24d
    const-string/jumbo v7, "m"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3db

    const-string/jumbo v7, "messages"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_263

    const/high16 v7, 0x200000

    goto/16 :goto_3dd

    .line 240
    :cond_263
    const-string/jumbo v7, "v"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3d0

    const-string/jumbo v7, "verifiers"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_279

    const/high16 v7, 0x200000

    goto/16 :goto_3d2

    .line 242
    :cond_279
    const-string v7, "dv"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3c5

    const-string v7, "domain-verifier"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_28d

    const/high16 v7, 0x200000

    goto/16 :goto_3c7

    .line 244
    :cond_28d
    const-string/jumbo v7, "version"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_29d

    .line 245
    invoke-virtual {v14, v5}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 246
    :cond_29d
    const-string/jumbo v7, "k"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3ba

    const-string/jumbo v7, "keysets"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b3

    const/high16 v7, 0x200000

    goto/16 :goto_3bc

    .line 248
    :cond_2b3
    const-string/jumbo v7, "installs"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2c5

    .line 249
    const/high16 v7, 0x10000

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 250
    :cond_2c5
    const-string v7, "frozen"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2d4

    .line 251
    invoke-virtual {v14, v12}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 252
    :cond_2d4
    const-string/jumbo v7, "volumes"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2e6

    .line 253
    const/high16 v7, 0x800000

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 254
    :cond_2e6
    const-string v7, "dexopt"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2f7

    .line 255
    const/high16 v7, 0x100000

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 256
    :cond_2f7
    const-string v7, "compiler-stats"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_308

    .line 257
    const/high16 v7, 0x200000

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 258
    :cond_308
    const/high16 v7, 0x200000

    const-string v10, "changes"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_31b

    .line 259
    const/high16 v10, 0x400000

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 260
    :cond_31b
    const-string/jumbo v10, "service-permissions"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_32d

    .line 261
    const/high16 v10, 0x1000000

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 262
    :cond_32d
    const-string/jumbo v10, "known-packages"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_33f

    .line 263
    const/high16 v10, 0x8000000

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 264
    :cond_33f
    const-string/jumbo v10, "t"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_351

    const-string/jumbo v10, "timeouts"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_352

    :cond_351
    goto :goto_3b1

    .line 266
    :cond_352
    const-string/jumbo v10, "snapshot"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_392

    .line 267
    const/high16 v10, 0x20000000

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    .line 268
    array-length v10, v13

    if-ge v0, v10, :cond_38e

    .line 269
    aget-object v10, v13, v0

    invoke-virtual {v11, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_376

    .line 270
    const/4 v10, 0x0

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setBrief(Z)V

    .line 271
    add-int/lit8 v0, v0, 0x1

    move-object v12, v2

    move/from16 v17, v7

    goto/16 :goto_4ef

    .line 272
    :cond_376
    const-string v10, "--brief"

    aget-object v11, v13, v0

    invoke-virtual {v10, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_38a

    .line 273
    invoke-virtual {v14, v6}, Lcom/android/server/pm/DumpState;->setBrief(Z)V

    .line 274
    add-int/lit8 v0, v0, 0x1

    move-object v12, v2

    move/from16 v17, v7

    goto/16 :goto_4ef

    .line 272
    :cond_38a
    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 268
    :cond_38e
    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 277
    :cond_392
    const-string/jumbo v10, "protected-broadcasts"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3a4

    .line 278
    const/high16 v10, 0x40000000    # 2.0f

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 279
    :cond_3a4
    iget-object v10, v1, Lcom/android/server/pm/DumpHelper;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    invoke-virtual {v10, v3, v15, v13, v0}, Lcom/mediatek/server/pm/PmsExt;->dumpCmdHandle(Ljava/lang/String;Ljava/io/PrintWriter;[Ljava/lang/String;I)Z

    move-result v10

    if-eqz v10, :cond_3ad

    .line 280
    return-void

    .line 279
    :cond_3ad
    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 265
    :goto_3b1
    const/high16 v10, 0x10000000

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 246
    :cond_3ba
    const/high16 v7, 0x200000

    .line 247
    :goto_3bc
    const/16 v10, 0x4000

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 242
    :cond_3c5
    const/high16 v7, 0x200000

    .line 243
    :goto_3c7
    const/high16 v10, 0x20000

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 240
    :cond_3d0
    const/high16 v7, 0x200000

    .line 241
    :goto_3d2
    const/16 v10, 0x800

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 238
    :cond_3db
    const/high16 v7, 0x200000

    .line 239
    :goto_3dd
    const/16 v11, 0x200

    invoke-virtual {v14, v11}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 236
    :cond_3e6
    const/high16 v7, 0x200000

    const/16 v11, 0x200

    .line 237
    :goto_3ea
    const/16 v10, 0x400

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    move/from16 v17, v7

    goto/16 :goto_4ea

    .line 231
    :cond_3f3
    const/high16 v7, 0x200000

    const/16 v11, 0x200

    .line 232
    :goto_3f7
    const/16 v10, 0x100

    invoke-virtual {v14, v10}, Lcom/android/server/pm/DumpState;->setDump(I)V

    .line 233
    array-length v10, v13

    if-ge v0, v10, :cond_412

    const-string/jumbo v10, "noperm"

    aget-object v7, v13, v0

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_412

    .line 234
    const/4 v7, 0x4

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setOptionEnabled(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 233
    :cond_412
    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 229
    :cond_416
    const/16 v11, 0x200

    .line 230
    :goto_418
    const/high16 v7, 0x4000000

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 227
    :cond_421
    const/16 v11, 0x200

    .line 228
    :goto_423
    const/16 v7, 0x80

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 225
    :cond_42c
    const/16 v11, 0x200

    .line 226
    :goto_42e
    const/high16 v7, 0x40000

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 217
    :cond_437
    const/16 v11, 0x200

    .line 218
    :goto_439
    const/16 v7, 0x1000

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 203
    :cond_442
    const/16 v11, 0x200

    .line 204
    :goto_444
    const/16 v7, 0x40

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    const/high16 v17, 0x200000

    goto/16 :goto_4ea

    .line 179
    :cond_44d
    const/16 v11, 0x200

    const/high16 v17, 0x200000

    .line 180
    :goto_451
    array-length v11, v13

    if-lt v0, v11, :cond_45b

    .line 181
    const/16 v7, 0x3c

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    goto/16 :goto_4ea

    .line 186
    :cond_45b
    :goto_45b
    array-length v11, v13

    if-ge v0, v11, :cond_4d3

    .line 187
    aget-object v11, v13, v0

    .line 188
    .local v11, "name":Ljava/lang/String;
    const-string v12, "a"

    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_470

    const-string v12, "activity"

    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_471

    :cond_470
    goto :goto_4c9

    .line 190
    :cond_471
    invoke-virtual {v7, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_480

    const-string/jumbo v12, "service"

    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_481

    :cond_480
    goto :goto_4c3

    .line 192
    :cond_481
    invoke-virtual {v10, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_490

    const-string/jumbo v12, "receiver"

    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_491

    :cond_490
    goto :goto_4bd

    .line 194
    :cond_491
    const-string v12, "c"

    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4a1

    const-string v12, "content"

    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4a2

    :cond_4a1
    goto :goto_4b7

    .line 197
    :cond_4a2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: unknown resolver table type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 198
    return-void

    .line 195
    :goto_4b7
    const/16 v12, 0x20

    invoke-virtual {v14, v12}, Lcom/android/server/pm/DumpState;->setDump(I)V

    goto :goto_4cd

    .line 193
    :goto_4bd
    const/16 v12, 0x10

    invoke-virtual {v14, v12}, Lcom/android/server/pm/DumpState;->setDump(I)V

    goto :goto_4cd

    .line 191
    :goto_4c3
    const/16 v12, 0x8

    invoke-virtual {v14, v12}, Lcom/android/server/pm/DumpState;->setDump(I)V

    goto :goto_4cd

    .line 189
    :goto_4c9
    const/4 v12, 0x4

    invoke-virtual {v14, v12}, Lcom/android/server/pm/DumpState;->setDump(I)V

    .line 200
    :goto_4cd
    nop

    .end local v11    # "name":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    .line 201
    const/high16 v12, 0x80000

    goto :goto_45b

    .line 186
    :cond_4d3
    move-object v12, v2

    goto :goto_4ef

    .line 177
    :cond_4d5
    const/high16 v17, 0x200000

    .line 178
    :goto_4d7
    const/4 v7, 0x2

    invoke-virtual {v14, v7}, Lcom/android/server/pm/DumpState;->setDump(I)V

    goto :goto_4ea

    .line 175
    :cond_4dc
    const/high16 v17, 0x200000

    .line 176
    :goto_4de
    invoke-virtual {v14, v6}, Lcom/android/server/pm/DumpState;->setDump(I)V

    goto :goto_4ea

    .line 138
    :cond_4e2
    const/high16 v17, 0x200000

    .line 139
    :goto_4e4
    invoke-virtual {v14, v3}, Lcom/android/server/pm/DumpState;->setTargetPackageName(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v14, v6}, Lcom/android/server/pm/DumpState;->setOptionEnabled(I)V

    .line 284
    .end local v3    # "cmd":Ljava/lang/String;
    :goto_4ea
    move-object v12, v2

    goto :goto_4ef

    .line 134
    :cond_4ec
    const/high16 v17, 0x200000

    move-object v12, v2

    .line 284
    .end local v2    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v12, "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_4ef
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->getTargetPackageName()Ljava/lang/String;

    move-result-object v11

    .line 285
    .local v11, "packageName":Ljava/lang/String;
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->isCheckIn()Z

    move-result v19

    .line 288
    .local v19, "checkin":Z
    if-eqz v11, :cond_51a

    .line 289
    invoke-interface {v8, v11}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v2

    if-nez v2, :cond_51a

    .line 290
    invoke-interface {v8, v11}, Lcom/android/server/pm/Computer;->isApexPackage(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_51a

    .line 291
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to find package: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 292
    return-void

    .line 295
    :cond_51a
    if-eqz v19, :cond_522

    .line 296
    const-string/jumbo v2, "vers,1"

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 300
    :cond_522
    nop

    nop

    if-nez v19, :cond_531

    .line 301
    invoke-virtual {v14, v5}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_531

    if-nez v11, :cond_531

    .line 303
    invoke-interface {v8, v5, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 306
    :cond_531
    const-string v10, "  "

    if-nez v19, :cond_5a7

    .line 307
    const/high16 v2, 0x8000000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_5a4

    if-nez v11, :cond_5a4

    .line 309
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v2

    if-eqz v2, :cond_548

    .line 310
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 312
    :cond_548
    new-instance v2, Lcom/android/internal/util/IndentingPrintWriter;

    const/16 v3, 0x78

    invoke-direct {v2, v15, v10, v3}, Lcom/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;I)V

    .line 313
    .local v2, "ipw":Lcom/android/internal/util/IndentingPrintWriter;
    const-string v3, "Known Packages:"

    invoke-virtual {v2, v3}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 314
    invoke-virtual {v2}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 315
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_558
    const/16 v5, 0x13

    if-gt v3, v5, :cond_59e

    .line 316
    invoke-static {v3}, Lcom/android/server/pm/KnownPackages;->knownPackageToString(I)Ljava/lang/String;

    move-result-object v5

    .line 317
    .local v5, "knownPackage":Ljava/lang/String;
    invoke-virtual {v2, v5}, Lcom/android/internal/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 318
    const-string v7, ":"

    invoke-virtual {v2, v7}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 319
    iget-object v7, v1, Lcom/android/server/pm/DumpHelper;->mKnownPackages:Lcom/android/server/pm/KnownPackages;

    const/4 v4, 0x0

    invoke-virtual {v7, v8, v3, v4}, Lcom/android/server/pm/KnownPackages;->getKnownPackageNames(Lcom/android/server/pm/Computer;II)[Ljava/lang/String;

    move-result-object v7

    .line 321
    .local v7, "pkgNames":[Ljava/lang/String;
    invoke-virtual {v2}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 322
    invoke-static {v7}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_581

    .line 323
    const-string/jumbo v4, "none"

    invoke-virtual {v2, v4}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    move/from16 v20, v0

    goto :goto_593

    .line 325
    :cond_581
    array-length v4, v7

    const/4 v6, 0x0

    :goto_583
    if-ge v6, v4, :cond_591

    move/from16 v20, v0

    .end local v0    # "opti":I
    .local v20, "opti":I
    aget-object v0, v7, v6

    .line 326
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v2, v0}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 325
    .end local v0    # "name":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    move/from16 v0, v20

    goto :goto_583

    .end local v20    # "opti":I
    .local v0, "opti":I
    :cond_591
    move/from16 v20, v0

    .line 329
    .end local v0    # "opti":I
    .restart local v20    # "opti":I
    :goto_593
    invoke-virtual {v2}, Lcom/android/internal/util/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 315
    .end local v5    # "knownPackage":Ljava/lang/String;
    .end local v7    # "pkgNames":[Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    move/from16 v0, v20

    const/16 v4, 0x2000

    const/4 v6, 0x1

    goto :goto_558

    .end local v20    # "opti":I
    .restart local v0    # "opti":I
    :cond_59e
    move/from16 v20, v0

    .line 331
    .end local v0    # "opti":I
    .end local v3    # "i":I
    .restart local v20    # "opti":I
    invoke-virtual {v2}, Lcom/android/internal/util/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    goto :goto_5a9

    .line 307
    .end local v2    # "ipw":Lcom/android/internal/util/IndentingPrintWriter;
    .end local v20    # "opti":I
    .restart local v0    # "opti":I
    :cond_5a4
    move/from16 v20, v0

    .end local v0    # "opti":I
    .restart local v20    # "opti":I
    goto :goto_5a9

    .line 306
    .end local v20    # "opti":I
    .restart local v0    # "opti":I
    :cond_5a7
    move/from16 v20, v0

    .line 334
    .end local v0    # "opti":I
    .restart local v20    # "opti":I
    :goto_5a9
    const/16 v0, 0x800

    invoke-virtual {v14, v0}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v0

    const-string v2, ","

    const-string v7, ")"

    if-eqz v0, :cond_61d

    if-nez v11, :cond_61d

    .line 335
    if-nez v19, :cond_5cc

    iget-object v0, v1, Lcom/android/server/pm/DumpHelper;->mRequiredVerifierPackages:[Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_5cc

    .line 336
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v0

    if-eqz v0, :cond_5c7

    .line 337
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 339
    :cond_5c7
    const-string v0, "Verifiers:"

    invoke-virtual {v15, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 341
    :cond_5cc
    iget-object v0, v1, Lcom/android/server/pm/DumpHelper;->mRequiredVerifierPackages:[Ljava/lang/String;

    array-length v5, v0

    const/4 v6, 0x0

    :goto_5d0
    if-ge v6, v5, :cond_61a

    aget-object v3, v0, v6

    .line 342
    .local v3, "requiredVerifierPackage":Ljava/lang/String;
    if-nez v19, :cond_5f6

    .line 343
    const-string v4, "  Required: "

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v15, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 345
    const-string v4, " (uid="

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 346
    move-object/from16 v22, v0

    move-object/from16 v21, v12

    const/4 v4, 0x0

    const-wide/32 v12, 0x10000000

    .end local v12    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v21, "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-interface {v8, v3, v12, v13, v4}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    invoke-virtual {v15, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 348
    invoke-virtual {v15, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_611

    .line 350
    .end local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_5f6
    move-object/from16 v22, v0

    move-object/from16 v21, v12

    .end local v12    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const-string/jumbo v0, "vrfy,"

    invoke-virtual {v15, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 351
    invoke-virtual {v15, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 352
    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 353
    const/4 v0, 0x0

    const-wide/32 v12, 0x10000000

    invoke-interface {v8, v3, v12, v13, v0}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v4

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->println(I)V

    .line 341
    .end local v3    # "requiredVerifierPackage":Ljava/lang/String;
    :goto_611
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v13, p4

    move-object/from16 v12, v21

    move-object/from16 v0, v22

    goto :goto_5d0

    .end local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_61a
    move-object/from16 v21, v12

    .end local v12    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto :goto_61f

    .line 334
    .end local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_61d
    move-object/from16 v21, v12

    .line 359
    .end local v12    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_61f
    const/high16 v0, 0x20000

    invoke-virtual {v14, v0}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v0

    if-eqz v0, :cond_68b

    if-nez v11, :cond_68b

    .line 361
    iget-object v0, v1, Lcom/android/server/pm/DumpHelper;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    invoke-interface {v0}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->getProxy()Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;

    move-result-object v0

    .line 362
    .local v0, "proxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    invoke-interface {v0}, Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    .line 363
    .local v3, "verifierComponent":Landroid/content/ComponentName;
    if-eqz v3, :cond_681

    .line 364
    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 365
    .local v4, "verifierPackageName":Ljava/lang/String;
    if-nez v19, :cond_666

    .line 366
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v5

    if-eqz v5, :cond_644

    .line 367
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 369
    :cond_644
    const-string v5, "Domain Verifier:"

    invoke-virtual {v15, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 370
    const-string v5, "  Using: "

    invoke-virtual {v15, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 371
    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 372
    const-string v5, " (uid="

    invoke-virtual {v15, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 373
    const/4 v5, 0x0

    const-wide/32 v12, 0x10000000

    invoke-interface {v8, v4, v12, v13, v5}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v6

    invoke-virtual {v15, v6}, Ljava/io/PrintWriter;->print(I)V

    .line 375
    invoke-virtual {v15, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v12, 0x0

    goto :goto_680

    .line 376
    :cond_666
    if-eqz v4, :cond_67f

    .line 377
    const-string v5, "dv,"

    invoke-virtual {v15, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 378
    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 379
    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 380
    const-wide/32 v5, 0x10000000

    const/4 v12, 0x0

    invoke-interface {v8, v4, v5, v6, v12}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v5

    invoke-virtual {v15, v5}, Ljava/io/PrintWriter;->println(I)V

    goto :goto_680

    .line 376
    :cond_67f
    const/4 v12, 0x0

    .line 383
    .end local v4    # "verifierPackageName":Ljava/lang/String;
    :goto_680
    goto :goto_68c

    .line 384
    :cond_681
    const/4 v12, 0x0

    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 385
    const-string v4, "No Domain Verifier available!"

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_68c

    .line 359
    .end local v0    # "proxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .end local v3    # "verifierComponent":Landroid/content/ComponentName;
    :cond_68b
    const/4 v12, 0x0

    .line 389
    :goto_68c
    const/4 v0, 0x1

    invoke-virtual {v14, v0}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_698

    if-nez v11, :cond_698

    .line 391
    invoke-interface {v8, v0, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 394
    :cond_698
    const/4 v0, 0x2

    invoke-virtual {v14, v0}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v0

    if-eqz v0, :cond_6f7

    if-nez v11, :cond_6f7

    .line 396
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v0

    if-eqz v0, :cond_6aa

    .line 397
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 399
    :cond_6aa
    if-nez v19, :cond_6b1

    .line 400
    const-string v0, "Features:"

    invoke-virtual {v15, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 403
    :cond_6b1
    iget-object v0, v1, Lcom/android/server/pm/DumpHelper;->mAvailableFeatures:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6bb
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    nop

    if-eqz v3, :cond_6f7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/FeatureInfo;

    .line 404
    .local v3, "feat":Landroid/content/pm/FeatureInfo;
    if-nez v19, :cond_6e4

    .line 405
    invoke-virtual {v15, v10}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 406
    iget-object v4, v3, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 407
    iget v4, v3, Landroid/content/pm/FeatureInfo;->version:I

    if-lez v4, :cond_6e0

    .line 408
    const-string v4, " version="

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 409
    iget v4, v3, Landroid/content/pm/FeatureInfo;->version:I

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(I)V

    .line 411
    :cond_6e0
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    goto :goto_6f6

    .line 413
    :cond_6e4
    const-string v4, "feat,"

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 414
    iget-object v4, v3, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 415
    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 416
    iget v4, v3, Landroid/content/pm/FeatureInfo;->version:I

    invoke-virtual {v15, v4}, Ljava/io/PrintWriter;->println(I)V

    .line 418
    .end local v3    # "feat":Landroid/content/pm/FeatureInfo;
    :goto_6f6
    goto :goto_6bb

    .line 421
    :cond_6f7
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getComponentResolver()Lcom/android/server/pm/resolution/ComponentResolverApi;

    move-result-object v0

    .line 422
    .local v0, "componentResolver":Lcom/android/server/pm/resolution/ComponentResolverApi;
    nop

    nop

    if-nez v19, :cond_709

    .line 423
    const/4 v2, 0x4

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_709

    .line 424
    invoke-interface {v0, v15, v14, v11}, Lcom/android/server/pm/resolution/ComponentResolverApi;->dumpActivityResolvers(Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;Ljava/lang/String;)V

    .line 426
    :cond_709
    nop

    nop

    if-nez v19, :cond_718

    .line 427
    const/16 v2, 0x10

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_718

    .line 428
    invoke-interface {v0, v15, v14, v11}, Lcom/android/server/pm/resolution/ComponentResolverApi;->dumpReceiverResolvers(Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;Ljava/lang/String;)V

    .line 430
    :cond_718
    nop

    nop

    if-nez v19, :cond_727

    .line 431
    const/16 v2, 0x8

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_727

    .line 432
    invoke-interface {v0, v15, v14, v11}, Lcom/android/server/pm/resolution/ComponentResolverApi;->dumpServiceResolvers(Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;Ljava/lang/String;)V

    .line 434
    :cond_727
    nop

    nop

    if-nez v19, :cond_736

    .line 435
    const/16 v2, 0x20

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_736

    .line 436
    invoke-interface {v0, v15, v14, v11}, Lcom/android/server/pm/resolution/ComponentResolverApi;->dumpProviderResolvers(Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;Ljava/lang/String;)V

    .line 439
    :cond_736
    nop

    nop

    if-nez v19, :cond_745

    .line 440
    const/16 v2, 0x1000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_745

    .line 441
    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 444
    :cond_745
    nop

    nop

    if-nez v19, :cond_756

    .line 445
    const/16 v2, 0x2000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_756

    if-nez v11, :cond_756

    .line 446
    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 449
    :cond_756
    nop

    nop

    if-nez v19, :cond_765

    .line 450
    const/high16 v2, 0x40000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_765

    .line 451
    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 454
    :cond_765
    if-nez v19, :cond_778

    .line 455
    const/16 v2, 0x40

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_775

    .line 456
    move-object/from16 v13, v21

    .end local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v13, "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-interface {v8, v15, v11, v13, v14}, Lcom/android/server/pm/Computer;->dumpPermissions(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/util/ArraySet;Lcom/android/server/pm/DumpState;)V

    goto :goto_77a

    .line 455
    .end local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_775
    move-object/from16 v13, v21

    .end local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto :goto_77a

    .line 454
    .end local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_778
    move-object/from16 v13, v21

    .line 459
    .end local v21    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_77a
    nop

    nop

    if-nez v19, :cond_789

    .line 460
    const/16 v2, 0x400

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_789

    .line 461
    invoke-interface {v0, v8, v15, v14, v11}, Lcom/android/server/pm/resolution/ComponentResolverApi;->dumpContentProviders(Lcom/android/server/pm/Computer;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;Ljava/lang/String;)V

    .line 465
    :cond_789
    nop

    nop

    if-nez v19, :cond_798

    .line 466
    const/16 v2, 0x4000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_798

    .line 467
    invoke-interface {v8, v15, v11, v14}, Lcom/android/server/pm/Computer;->dumpKeySet(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/pm/DumpState;)V

    .line 470
    :cond_798
    const/16 v2, 0x80

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_7b4

    .line 471
    move-object/from16 v2, p1

    move-object/from16 v3, p3

    const/16 v6, 0x200

    move-object v4, v11

    move-object v5, v13

    move v12, v6

    move-object v6, v14

    move-object/from16 v23, v7

    move/from16 v12, v17

    move/from16 v7, v19

    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->dumpPackages(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/util/ArraySet;Lcom/android/server/pm/DumpState;Z)V

    goto :goto_7b8

    .line 470
    :cond_7b4
    move-object/from16 v23, v7

    move/from16 v12, v17

    .line 474
    :goto_7b8
    nop

    nop

    if-nez v19, :cond_7c7

    .line 475
    const/high16 v2, 0x4000000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_7c7

    .line 476
    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 479
    :cond_7c7
    const/16 v2, 0x100

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_7db

    .line 480
    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object v4, v11

    move-object v5, v13

    move-object v6, v14

    move/from16 v7, v19

    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->dumpSharedUsers(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/util/ArraySet;Lcom/android/server/pm/DumpState;Z)V

    .line 484
    :cond_7db
    nop

    nop

    if-nez v19, :cond_801

    .line 485
    const/high16 v2, 0x400000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_801

    if-nez v11, :cond_801

    .line 487
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v2

    if-eqz v2, :cond_7f2

    .line 488
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 490
    :cond_7f2
    const-string v2, "Package Changes:"

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 491
    iget-object v2, v1, Lcom/android/server/pm/DumpHelper;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    new-instance v3, Lcom/android/server/pm/DumpHelper$$ExternalSyntheticLambda0;

    invoke-direct {v3, v15}, Lcom/android/server/pm/DumpHelper$$ExternalSyntheticLambda0;-><init>(Ljava/io/PrintWriter;)V

    invoke-virtual {v2, v3}, Lcom/android/server/pm/ChangedPackagesTracker;->iterateAll(Ljava/util/function/BiConsumer;)V

    .line 519
    :cond_801
    nop

    nop

    if-nez v19, :cond_812

    .line 520
    const/high16 v2, 0x80000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_812

    if-nez v11, :cond_812

    .line 522
    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 525
    :cond_812
    nop

    nop

    if-nez v19, :cond_825

    .line 526
    const/high16 v2, 0x800000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_825

    if-nez v11, :cond_825

    .line 528
    iget-object v2, v1, Lcom/android/server/pm/DumpHelper;->mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    invoke-virtual {v2, v15, v14}, Lcom/android/server/pm/StorageEventHelper;->dumpLoadedVolumes(Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 531
    :cond_825
    nop

    nop

    if-nez v19, :cond_836

    .line 532
    const/high16 v2, 0x1000000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_836

    if-nez v11, :cond_836

    .line 534
    invoke-interface {v0, v15, v14}, Lcom/android/server/pm/resolution/ComponentResolverApi;->dumpServicePermissions(Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 537
    :cond_836
    nop

    nop

    if-nez v19, :cond_845

    .line 538
    const/high16 v2, 0x100000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_845

    .line 539
    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 542
    :cond_845
    nop

    nop

    if-nez v19, :cond_852

    .line 543
    invoke-virtual {v14, v12}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_852

    .line 544
    invoke-interface {v8, v12, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 547
    :cond_852
    const/16 v2, 0x200

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v3

    if-eqz v3, :cond_87f

    if-nez v11, :cond_87f

    .line 549
    if-nez v19, :cond_879

    .line 550
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v2

    if-eqz v2, :cond_867

    .line 551
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 553
    :cond_867
    const/16 v2, 0x200

    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 554
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 555
    const-string v2, "Package warning messages:"

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 556
    const/4 v2, 0x0

    invoke-static {v15, v2}, Lcom/android/server/pm/PackageManagerServiceUtils;->dumpCriticalInfo(Ljava/io/PrintWriter;Ljava/lang/String;)V

    goto :goto_87f

    .line 558
    :cond_879
    const-string/jumbo v2, "msg,"

    invoke-static {v15, v2}, Lcom/android/server/pm/PackageManagerServiceUtils;->dumpCriticalInfo(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 563
    :cond_87f
    :goto_87f
    nop

    nop

    if-nez v19, :cond_8a2

    .line 564
    const/high16 v2, 0x10000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_8a2

    if-nez v11, :cond_8a2

    .line 568
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v2

    if-eqz v2, :cond_896

    .line 569
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 571
    :cond_896
    iget-object v2, v1, Lcom/android/server/pm/DumpHelper;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    new-instance v3, Lcom/android/internal/util/IndentingPrintWriter;

    const/16 v4, 0x78

    invoke-direct {v3, v15, v10, v4}, Lcom/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Lcom/android/server/pm/PackageInstallerService;->dump(Lcom/android/internal/util/IndentingPrintWriter;)V

    .line 574
    :cond_8a2
    if-nez v19, :cond_8b1

    const/high16 v2, 0x2000000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_8b1

    .line 575
    const/high16 v2, 0x2000000

    invoke-interface {v8, v2, v9, v15, v14}, Lcom/android/server/pm/Computer;->dump(ILjava/io/FileDescriptor;Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V

    .line 578
    :cond_8b1
    nop

    nop

    if-nez v19, :cond_9a1

    .line 579
    const/high16 v2, 0x10000000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_9a1

    if-nez v11, :cond_9a1

    .line 581
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v2

    if-eqz v2, :cond_8c8

    .line 582
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 584
    :cond_8c8
    const-string v2, "Per UID read timeouts:"

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 585
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    Default timeouts flag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->getDefaultTimeouts()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 586
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    Known digesters list flag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->getKnownDigestersList()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 586
    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 589
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    Timeouts ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/server/pm/DumpHelper;->mPerUidReadTimeouts:[Landroid/os/incremental/PerUidReadTimeouts;

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 590
    iget-object v2, v1, Lcom/android/server/pm/DumpHelper;->mPerUidReadTimeouts:[Landroid/os/incremental/PerUidReadTimeouts;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_91d
    nop

    if-ge v4, v3, :cond_9a1

    aget-object v5, v2, v4

    .line 591
    .local v5, "item":Landroid/os/incremental/PerUidReadTimeouts;
    const-string v6, "        ("

    invoke-virtual {v15, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 592
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "uid="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v5, Landroid/os/incremental/PerUidReadTimeouts;->uid:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 593
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "minTimeUs="

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v12, v2

    move/from16 v16, v3

    iget-wide v2, v5, Landroid/os/incremental/PerUidReadTimeouts;->minTimeUs:J

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 594
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "minPendingTimeUs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, v5, Landroid/os/incremental/PerUidReadTimeouts;->minPendingTimeUs:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 595
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "maxPendingTimeUs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v5, Landroid/os/incremental/PerUidReadTimeouts;->maxPendingTimeUs:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 596
    move-object/from16 v2, v23

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 590
    .end local v5    # "item":Landroid/os/incremental/PerUidReadTimeouts;
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object v2, v12

    move/from16 v3, v16

    goto/16 :goto_91d

    .line 600
    :cond_9a1
    if-nez v19, :cond_9df

    .line 601
    const/high16 v2, 0x20000000

    invoke-virtual {v14, v2}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v2

    if-eqz v2, :cond_9d9

    if-nez v11, :cond_9d9

    .line 603
    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v2

    if-eqz v2, :cond_9b6

    .line 604
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 606
    :cond_9b6
    const-string v2, "Snapshot statistics:"

    invoke-virtual {v15, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 607
    iget-object v2, v1, Lcom/android/server/pm/DumpHelper;->mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

    invoke-static {}, Landroid/os/SystemClock;->currentTimeMicro()J

    move-result-wide v3

    .line 608
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getUsed()I

    move-result v5

    invoke-virtual {v14}, Lcom/android/server/pm/DumpState;->isBrief()Z

    move-result v16

    .line 607
    const-string v12, "   "

    move-object v6, v10

    move-object v10, v2

    move-object v2, v11

    .end local v11    # "packageName":Ljava/lang/String;
    .local v2, "packageName":Ljava/lang/String;
    move-object/from16 v11, p3

    move-object v7, v13

    .end local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v7, "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    move-object v8, v14

    .end local v14    # "dumpState":Lcom/android/server/pm/DumpState;
    .local v8, "dumpState":Lcom/android/server/pm/DumpState;
    move-wide v13, v3

    move-object v3, v15

    move v15, v5

    invoke-virtual/range {v10 .. v16}, Lcom/android/server/pm/SnapshotStatistics;->dump(Ljava/io/PrintWriter;Ljava/lang/String;JIZ)V

    goto :goto_9e4

    .line 601
    .end local v2    # "packageName":Ljava/lang/String;
    .end local v7    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v8    # "dumpState":Lcom/android/server/pm/DumpState;
    .restart local v11    # "packageName":Ljava/lang/String;
    .restart local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v14    # "dumpState":Lcom/android/server/pm/DumpState;
    :cond_9d9
    move-object v6, v10

    move-object v2, v11

    move-object v7, v13

    move-object v8, v14

    move-object v3, v15

    .end local v11    # "packageName":Ljava/lang/String;
    .end local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "dumpState":Lcom/android/server/pm/DumpState;
    .restart local v2    # "packageName":Ljava/lang/String;
    .restart local v7    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "dumpState":Lcom/android/server/pm/DumpState;
    goto :goto_9e4

    .line 600
    .end local v2    # "packageName":Ljava/lang/String;
    .end local v7    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v8    # "dumpState":Lcom/android/server/pm/DumpState;
    .restart local v11    # "packageName":Ljava/lang/String;
    .restart local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v14    # "dumpState":Lcom/android/server/pm/DumpState;
    :cond_9df
    move-object v6, v10

    move-object v2, v11

    move-object v7, v13

    move-object v8, v14

    move-object v3, v15

    .line 611
    .end local v11    # "packageName":Ljava/lang/String;
    .end local v13    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "dumpState":Lcom/android/server/pm/DumpState;
    .restart local v2    # "packageName":Ljava/lang/String;
    .restart local v7    # "permissionNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "dumpState":Lcom/android/server/pm/DumpState;
    :goto_9e4
    nop

    nop

    if-nez v19, :cond_a1a

    .line 612
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v8, v4}, Lcom/android/server/pm/DumpState;->isDumping(I)Z

    move-result v4

    if-eqz v4, :cond_a1a

    if-nez v2, :cond_a1a

    .line 614
    invoke-virtual {v8}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v4

    if-eqz v4, :cond_9fb

    .line 615
    invoke-virtual/range {p3 .. p3}, Ljava/io/PrintWriter;->println()V

    .line 617
    :cond_9fb
    const-string v4, "Protected broadcast actions:"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 618
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_a01
    iget-object v5, v1, Lcom/android/server/pm/DumpHelper;->mProtectedBroadcasts:Landroid/util/ArraySet;

    invoke-virtual {v5}, Landroid/util/ArraySet;->size()I

    move-result v5

    if-ge v4, v5, :cond_a1a

    .line 619
    invoke-virtual {v3, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 620
    iget-object v5, v1, Lcom/android/server/pm/DumpHelper;->mProtectedBroadcasts:Landroid/util/ArraySet;

    invoke-virtual {v5, v4}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 618
    add-int/lit8 v4, v4, 0x1

    goto :goto_a01

    .line 624
    .end local v4    # "i":I
    :cond_a1a
    return-void
.end method
