.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;
.super Ljava/lang/Object;
.source "MdnsRecordRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;
    }
.end annotation


# static fields
.field private static final DEFAULT_NAME_RECORDS_TTL_MILLIS:J

.field private static final DEFAULT_NON_NAME_RECORDS_TTL_MILLIS:J

.field private static final DNS_SD_SERVICE_TYPE:[Ljava/lang/String;


# instance fields
.field private final mDelayGenerator:Ljava/util/Random;

.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;

.field private final mDeviceHostname:[Ljava/lang/String;

.field private final mGeneralRecords:Ljava/util/List;

.field private final mLooper:Landroid/os/Looper;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final mServices:Landroid/util/SparseArray;


# direct methods
.method public static synthetic $r8$lambda$6QfPABSeRfnTBB0V9brLA_2qn9U(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;Ljava/util/ArrayList;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->lambda$restartProbingForHostname$5(Ljava/util/ArrayList;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7TiQUBtHcb_kRWUB_bvb_QLTC9g(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
    .registers 9

    .line 606
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 607
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 613
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->getPointer()[Ljava/lang/String;

    move-result-object v7

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    return-object v0
.end method

.method public static synthetic $r8$lambda$A3N1LowkEBdVkMn_KcFE4LkcdwM(Ljava/util/List;[Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 1041
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1042
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$Bo5mz_-PftrK9gtMCvBF0iM2Svg(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)V
    .registers 2

    .line 1369
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$GTI2_ukL4da5Nz2qmf43t3Q1Ek0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 2

    .line 886
    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$Lur5K1V6tFm5RcCTu7XBYt6dL-Y(Ljava/util/List;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 3

    .line 1357
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    .line 1358
    :cond_7
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$V2K_s3biqyk5mGgu_ecDaTBNFN4(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 5

    .line 600
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastSentTimeMs:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$e_AifyAKx-25PAFSsVn9u-FFczs(Ljava/util/List;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 3

    .line 1376
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1377
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_1a
    return-void
.end method

.method public static synthetic $r8$lambda$ffIzS3qvcirVmXNIhJeNEKsYi78(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 1

    .line 771
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->isSharedName:Z

    return p0
.end method

.method public static synthetic $r8$lambda$h6JCJaJlCZGJg9dV_FWLON7_C60(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;Ljava/util/ArrayList;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->lambda$restartAnnouncingForHostname$6(Ljava/util/ArrayList;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jE8_3QB6dAiAy-xdAS2wNmxBYS8(Ljava/util/Set;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 3

    .line 1143
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_1f

    .line 1146
    :cond_7
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1147
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1f
    :goto_1f
    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_NAME_RECORDS_TTL_MILLIS()J
    .registers 2

    .line 0
    sget-wide v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DEFAULT_NAME_RECORDS_TTL_MILLIS:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_NON_NAME_RECORDS_TTL_MILLIS()J
    .registers 2

    .line 0
    sget-wide v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DEFAULT_NON_NAME_RECORDS_TTL_MILLIS:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetDNS_SD_SERVICE_TYPE()[Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DNS_SD_SERVICE_TYPE:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smhasKeyRecord(Landroid/net/nsd/NsdServiceInfo;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->hasKeyRecord(Landroid/net/nsd/NsdServiceInfo;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smhasSrvRecord(Landroid/net/nsd/NsdServiceInfo;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->hasSrvRecord(Landroid/net/nsd/NsdServiceInfo;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisSubtypePtrRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->isSubtypePtrRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 4

    const-wide/32 v0, 0x1d4c0

    .line 83
    sput-wide v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DEFAULT_NAME_RECORDS_TTL_MILLIS:J

    const-wide/32 v0, 0x44aa20

    .line 85
    sput-wide v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DEFAULT_NON_NAME_RECORDS_TTL_MILLIS:J

    .line 88
    const-string v0, "_udp"

    const-string v1, "local"

    const-string v2, "_services"

    const-string v3, "_dns-sd"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DNS_SD_SERVICE_TYPE:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;[Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 6

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDelayGenerator:Ljava/util/Random;

    .line 100
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    .line 121
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeviceHostname:[Ljava/lang/String;

    .line 122
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mLooper:Landroid/os/Looper;

    .line 123
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;

    .line 124
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;[Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 5

    .line 115
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;[Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-void
.end method

.method private static addNonSharedRecordsToMap(Ljava/util/Iterator;Ljava/util/Map;Ljava/util/List;)V
    .registers 6

    .line 1036
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1037
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1038
    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->isSharedName:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    instance-of v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;

    if-eqz v2, :cond_17

    goto :goto_0

    .line 1039
    :cond_17
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda12;

    invoke-direct {v2, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda12;-><init>(Ljava/util/List;)V

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 1044
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2a
    return-void
.end method

.method private varargs addNsecRecordsForUniqueNames(Ljava/util/List;[Ljava/util/Iterator;)V
    .registers 16

    .line 966
    new-instance v0, Ljava/util/TreeMap;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda8;-><init>()V

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 970
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 971
    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v4, v2, :cond_1c

    aget-object v5, p2, v4

    .line 972
    invoke-static {v5, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->addNonSharedRecordsToMap(Ljava/util/Iterator;Ljava/util/Map;Ljava/util/List;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 975
    :cond_1c
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_20
    if-ge v3, p2, :cond_86

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    move-object v5, v2

    check-cast v5, [Ljava/lang/String;

    .line 976
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 979
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {p0, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->countUniqueRecords([Ljava/lang/String;)I

    move-result v6

    if-eq v4, v6, :cond_3c

    goto :goto_20

    .line 984
    :cond_3c
    new-instance v4, Landroid/util/ArraySet;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v4, v6}, Landroid/util/ArraySet;-><init>(I)V

    .line 985
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide v6, 0x7fffffffffffffffL

    move-wide v9, v6

    :goto_4f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_74

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 986
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v7

    cmp-long v7, v9, v7

    if-lez v7, :cond_68

    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v7

    move-wide v9, v7

    .line 987
    :cond_68
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4f

    .line 990
    :cond_74
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;

    const/4 v8, 0x1

    .line 996
    invoke-static {v4}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v12

    const-wide/16 v6, 0x0

    move-object v11, v5

    move-object v4, v2

    invoke-direct/range {v4 .. v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;[I)V

    .line 990
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_86
    return-void
.end method

.method private addReplyFromService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;Ljava/lang/String;ZJLjava/util/Set;Ljava/util/Set;Ljava/util/List;Z)Z
    .registers 38

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p11

    .line 848
    invoke-interface/range {p10 .. p10}, Ljava/util/Set;->size()I

    move-result v5

    .line 849
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    move v10, v9

    move v11, v10

    :goto_17
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/4 v13, 0x1

    if-eqz v12, :cond_c9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 855
    iget-object v14, v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v14}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v14

    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_35

    goto :goto_17

    .line 858
    :cond_35
    iget-boolean v14, v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->isSharedName:Z

    xor-int/2addr v14, v13

    or-int/2addr v8, v14

    .line 861
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v14

    const/16 v15, 0xff

    if-eq v14, v15, :cond_50

    .line 862
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v14

    move/from16 p2, v13

    iget-object v13, v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v13

    if-eq v14, v13, :cond_52

    goto :goto_17

    :cond_50
    move/from16 p2, v13

    .line 865
    :cond_52
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRecordClass()I

    move-result v13

    if-eq v13, v15, :cond_65

    .line 866
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRecordClass()I

    move-result v13

    iget-object v14, v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v14}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRecordClass()I

    move-result v14

    if-eq v13, v14, :cond_65

    goto :goto_17

    .line 880
    :cond_65
    iget-object v9, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isKnownAnswerSuppressionEnabled()Z

    move-result v9

    if-eqz v9, :cond_7a

    iget-object v9, v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    move-object/from16 v13, p12

    .line 881
    invoke-direct {v0, v9, v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->isKnownAnswer(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;)Z

    move-result v9

    if-eqz v9, :cond_7c

    :goto_77
    move/from16 v9, p2

    goto :goto_17

    :cond_7a
    move-object/from16 v13, p12

    :cond_7c
    if-eqz v1, :cond_8c

    .line 885
    new-instance v9, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda7;

    invoke-direct {v9, v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda7;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)V

    .line 886
    invoke-static {v1, v9}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v9

    if-eqz v9, :cond_8c

    move/from16 v9, p2

    goto :goto_8d

    :cond_8c
    move v9, v7

    :goto_8d
    or-int/2addr v10, v9

    if-ne v12, v2, :cond_93

    move/from16 v9, p2

    goto :goto_94

    :cond_93
    move v9, v7

    :goto_94
    or-int/2addr v11, v9

    if-eqz p7, :cond_a1

    .line 891
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->isUnicastReplyRequested()Z

    move-result v9

    if-nez v9, :cond_9e

    goto :goto_a1

    :cond_9e
    move-object/from16 v14, p10

    goto :goto_c5

    :cond_a1
    :goto_a1
    const-wide/16 v16, 0x0

    if-eqz p13, :cond_b6

    const-wide/16 v18, 0x3e8

    .line 893
    iget-wide v14, v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastAdvertisedOnIpv4TimeMs:J

    cmp-long v9, v14, v16

    if-lez v9, :cond_9e

    sub-long v14, p8, v14

    cmp-long v9, v14, v18

    if-gez v9, :cond_9e

    :goto_b3
    move-object/from16 v14, p10

    goto :goto_77

    :cond_b6
    const-wide/16 v18, 0x3e8

    .line 899
    iget-wide v14, v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastAdvertisedOnIpv6TimeMs:J

    cmp-long v9, v14, v16

    if-lez v9, :cond_9e

    sub-long v14, p8, v14

    cmp-long v9, v14, v18

    if-gez v9, :cond_9e

    goto :goto_b3

    .line 907
    :goto_c5
    invoke-interface {v14, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_77

    :cond_c9
    move-object/from16 v14, p10

    move/from16 p2, v13

    if-eqz v8, :cond_f5

    if-nez v9, :cond_f5

    .line 915
    new-instance v15, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;

    .line 916
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v16

    sget-wide v20, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DEFAULT_NAME_RECORDS_TTL_MILLIS:J

    .line 922
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v22

    .line 923
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v23

    const-wide/16 v17, 0x0

    const/16 v19, 0x1

    invoke-direct/range {v15 .. v23}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;[I)V

    .line 924
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    const/4 v6, 0x0

    invoke-direct {v1, v6, v15, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 929
    :cond_f5
    invoke-interface {v14}, Ljava/util/Set;->size()I

    move-result v1

    if-ne v1, v5, :cond_fc

    return v7

    :cond_fc
    if-eqz v10, :cond_108

    if-eqz v3, :cond_103

    .line 934
    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_103
    if-eqz v2, :cond_108

    .line 937
    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_108
    if-nez v10, :cond_10c

    if-eqz v11, :cond_115

    :cond_10c
    move-object/from16 v1, p6

    .line 943
    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getInetAddressRecordsForHostname(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_115
    return p2
.end method

.method private conflictForHost(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;
    .registers 5

    .line 1303
    iget-object p0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_b

    .line 1304
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1308
    :cond_b
    iget-object p0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1a

    iget-object p0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->hostKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-nez p0, :cond_1a

    .line 1309
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1313
    :cond_1a
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_89

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    aget-object p0, p0, v0

    const-string v0, "local"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    goto :goto_89

    .line 1319
    :cond_32
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    iget-object v0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v0}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    .line 1318
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_48

    .line 1320
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1325
    :cond_48
    instance-of p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    if-eqz p0, :cond_58

    move-object v0, p1

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 1326
    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->hasInetAddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 1327
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1329
    :cond_58
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    if-eqz v0, :cond_67

    iget-object v1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->hostKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    invoke-static {p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->equals(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p1

    if-eqz p1, :cond_67

    .line 1330
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1335
    :cond_67
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z

    move-result p1

    if-eqz p1, :cond_70

    .line 1336
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    :cond_70
    if-eqz p0, :cond_7d

    .line 1338
    iget-object p0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_7d

    .line 1339
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    :cond_7d
    if-eqz v0, :cond_86

    .line 1341
    iget-object p0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->hostKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz p0, :cond_86

    .line 1342
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1345
    :cond_86
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1314
    :cond_89
    :goto_89
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0
.end method

.method private static conflictForService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;
    .registers 4

    .line 1272
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz v0, :cond_d

    .line 1273
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v0

    goto :goto_19

    .line 1274
    :cond_d
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz v0, :cond_56

    .line 1275
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v0

    .line 1280
    :goto_19
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 1281
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1286
    :cond_26
    instance-of v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    if-eqz v0, :cond_35

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->equals(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 1287
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1289
    :cond_35
    instance-of v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    if-eqz v0, :cond_44

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->txtRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->equals(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 1290
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1292
    :cond_44
    instance-of v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    if-eqz v0, :cond_53

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->equals(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p0

    if-eqz p0, :cond_53

    .line 1293
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1296
    :cond_53
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0

    .line 1277
    :cond_56
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0
.end method

.method private static countUniqueRecords(Ljava/util/List;[Ljava/lang/String;)I
    .registers 5

    .line 1013
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_5
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1014
    iget-boolean v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->isSharedName:Z

    if-nez v2, :cond_5

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_24
    return v0
.end method

.method private countUniqueRecords([Ljava/lang/String;)I
    .registers 5

    .line 1002
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->countUniqueRecords(Ljava/util/List;[Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 1004
    :goto_7
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 1005
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    .line 1006
    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->allRecords:Ljava/util/List;

    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->countUniqueRecords(Ljava/util/List;[Ljava/lang/String;)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_21
    return v0
.end method

.method private static equals(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 1527
    :cond_4
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private forEachActiveServiceRegistrationWithHostname(Ljava/lang/String;Ljava/util/function/BiConsumer;)V
    .registers 7

    const/4 v0, 0x0

    .line 1395
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_34

    .line 1396
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 1397
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    .line 1398
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isActive()Z

    move-result v3

    if-nez v3, :cond_1e

    goto :goto_31

    .line 1399
    :cond_1e
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v3}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 1400
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1, v2}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_31
    :goto_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_34
    return-void
.end method

.method private static forEachAddressRecord(Ljava/util/List;Ljava/util/function/Consumer;)V
    .registers 4

    .line 1386
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1387
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    instance-of v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    if-eqz v1, :cond_4

    .line 1388
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_4

    :cond_1a
    return-void
.end method

.method private getInetAddressRecordsForHostname(Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 1350
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1351
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1352
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda10;

    invoke-direct {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda10;-><init>(Ljava/util/List;)V

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->forEachAddressRecord(Ljava/util/List;Ljava/util/function/Consumer;)V

    return-object v0

    .line 1354
    :cond_16
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda11;-><init>(Ljava/util/List;)V

    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->forEachActiveServiceRegistrationWithHostname(Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method public static getReverseDnsAddress(Ljava/net/InetAddress;)[Ljava/lang/String;
    .registers 4

    .line 1493
    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    .line 1494
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1495
    instance-of p0, p0, Ljava/net/Inet4Address;

    if-eqz p0, :cond_28

    .line 1496
    array-length p0, v0

    add-int/lit8 p0, p0, -0x1

    :goto_10
    if-ltz p0, :cond_22

    .line 1497
    aget-byte v2, v0, p0

    invoke-static {v2}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, -0x1

    goto :goto_10

    .line 1499
    :cond_22
    const-string p0, "in-addr"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_47

    .line 1501
    :cond_28
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    .line 1503
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_32
    if-ltz v0, :cond_42

    .line 1504
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_32

    .line 1506
    :cond_42
    const-string p0, "ip6"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1508
    :goto_47
    const-string p0, "arpa"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    .line 1510
    new-array p0, p0, [Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private getServiceByNameAndType(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .line 529
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_3f

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_3f

    :cond_e
    const/4 v0, 0x0

    .line 532
    :goto_f
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_3f

    .line 533
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 534
    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 535
    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 536
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p0

    return p0

    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_3f
    :goto_3f
    return v1
.end method

.method private static hasInetAddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z
    .registers 3

    .line 1210
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1211
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private static hasKeyRecord(Landroid/net/nsd/NsdServiceInfo;)Z
    .registers 1

    .line 1520
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getPublicKey()[B

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private static hasSrvRecord(Landroid/net/nsd/NsdServiceInfo;)Z
    .registers 1

    .line 1515
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private isKnownAnswer(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;)Z
    .registers 9

    .line 822
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 823
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v2

    const-wide/16 v4, 0x2

    div-long/2addr v2, v4

    cmp-long p2, v0, v2

    if-lez p2, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_27
    const/4 p0, 0x0

    return p0
.end method

.method private static isSubtypePtrRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 3

    .line 1113
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    instance-of v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1116
    :cond_8
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object p0

    .line 1117
    array-length p0, p0

    const/4 v0, 0x4

    if-le p0, v0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    return v1
.end method

.method private isTruncatedKnownAnswerPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)Z
    .registers 4

    .line 665
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isKnownAnswerSuppressionEnabled()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_24

    iget p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->flags:I

    const v1, 0x8000

    and-int/2addr p0, v1

    if-eqz p0, :cond_12

    goto :goto_24

    .line 671
    :cond_12
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_24

    iget-object p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-eqz p0, :cond_24

    const/4 p0, 0x1

    return p0

    :cond_24
    :goto_24
    return v0
.end method

.method private synthetic lambda$restartAnnouncingForHostname$6(Ljava/util/ArrayList;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 5

    .line 1086
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1089
    :cond_7
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->makeAnnouncementInfo(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private synthetic lambda$restartProbingForHostname$5(Ljava/util/ArrayList;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 5

    .line 1067
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1070
    :cond_7
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->makeProbingInfo(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private makeAnnouncementInfo(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;
    .registers 8

    .line 1129
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1130
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1133
    iget-object v2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 1134
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1135
    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 1140
    :cond_2e
    iget-object v2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 1141
    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda9;

    invoke-direct {v3, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda9;-><init>(Ljava/util/Set;)V

    .line 1140
    invoke-direct {p0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->forEachActiveServiceRegistrationWithHostname(Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 1152
    :cond_3c
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->getFilteredAllRecords()Ljava/util/List;

    move-result-object p2

    .line 1154
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_44
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_56

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1155
    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_44

    :cond_56
    const/4 v2, 0x2

    .line 1159
    new-array v2, v2, [Ljava/util/Iterator;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    .line 1160
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    aput-object p2, v2, v3

    .line 1159
    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->addNsecRecordsForUniqueNames(Ljava/util/List;[Ljava/util/Iterator;)V

    .line 1162
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;-><init>(ILjava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method private makeProbingInetAddressRecords(Landroid/net/nsd/NsdServiceInfo;)Ljava/util/List;
    .registers 4

    .line 1366
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1367
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1368
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIncludeInetAddressRecordsInProbing:Z

    if-eqz p1, :cond_1f

    .line 1369
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->forEachAddressRecord(Ljava/util/List;Ljava/util/function/Consumer;)V

    :cond_1f
    return-object v0

    .line 1373
    :cond_20
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    .line 1372
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->forEachActiveServiceRegistrationWithHostname(Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method private makeProbingInfo(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;
    .registers 16

    .line 544
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 547
    iget-object v1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz v1, :cond_30

    .line 548
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    .line 549
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v3

    .line 552
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v7

    .line 553
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServicePriority()I

    move-result v9

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceWeight()I

    move-result v10

    .line 554
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServicePort()I

    move-result v11

    .line 555
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v12

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;-><init>([Ljava/lang/String;JZJIII[Ljava/lang/String;)V

    .line 549
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 559
    :cond_30
    iget-object v1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->makeProbingInetAddressRecords(Landroid/net/nsd/NsdServiceInfo;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 560
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v3

    .line 563
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v7

    .line 564
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->getInet4Address()Ljava/net/Inet4Address;

    move-result-object v4

    if-nez v4, :cond_5c

    .line 565
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->getInet6Address()Ljava/net/Inet6Address;

    move-result-object v1

    :goto_5a
    move-object v9, v1

    goto :goto_61

    .line 566
    :cond_5c
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->getInet4Address()Ljava/net/Inet4Address;

    move-result-object v1

    goto :goto_5a

    :goto_61
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;JZJLjava/net/InetAddress;)V

    .line 560
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    .line 569
    :cond_6b
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 570
    iget-object v1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz v1, :cond_7b

    .line 571
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 573
    :cond_7b
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->hostKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz p2, :cond_86

    .line 574
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 576
    :cond_86
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v1, 0x0

    :goto_8b
    if-ge v1, p2, :cond_ad

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    .line 577
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    .line 578
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v4

    .line 581
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v8

    .line 582
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;->getRData()[B

    move-result-object v10

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;-><init>([Ljava/lang/String;JZJ[B)V

    .line 577
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8b

    .line 584
    :cond_ad
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;-><init>(ILjava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public addService(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;)I
    .registers 12

    .line 501
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_41

    .line 507
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getServiceByNameAndType(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_29

    .line 509
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    iget-boolean v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->exiting:Z

    if-eqz v1, :cond_23

    goto :goto_29

    .line 510
    :cond_23
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NameConflictException;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NameConflictException;-><init>(I)V

    throw p0

    .line 513
    :cond_29
    :goto_29
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeviceHostname:[Ljava/lang/String;

    const/4 v5, 0x0

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    const/4 v4, 0x0

    move-object v3, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;-><init>([Ljava/lang/String;Landroid/net/nsd/NsdServiceInfo;IILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    .line 517
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 520
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->remove(I)V

    return v0

    .line 502
    :cond_41
    const-string p0, "Service ID must not be reused across registrations: "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0
.end method

.method public clearServices()[I
    .registers 5

    .line 656
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 657
    :goto_9
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 660
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    if-ge v1, v2, :cond_1c

    .line 658
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 660
    :cond_1c
    invoke-virtual {v3}, Landroid/util/SparseArray;->clear()V

    return-object v0
.end method

.method public exitService(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$ExitAnnouncementInfo;
    .registers 4

    .line 594
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    const/4 v0, 0x0

    if-nez p0, :cond_c

    return-object v0

    .line 596
    :cond_c
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isActive()Z

    move-result v1

    if-nez v1, :cond_13

    return-object v0

    :cond_13
    const/4 v1, 0x1

    .line 598
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->exiting:Z

    .line 600
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->getFilteredPtrRecords()Ljava/util/List;

    move-result-object p0

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda5;-><init>()V

    .line 599
    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->filter(Ljava/util/Collection;Ljava/util/function/Predicate;)Ljava/util/ArrayList;

    move-result-object p0

    .line 601
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2a

    return-object v0

    .line 604
    :cond_2a
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->map(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/ArrayList;

    move-result-object p0

    .line 618
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$ExitAnnouncementInfo;

    invoke-direct {v0, p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$ExitAnnouncementInfo;-><init>(ILjava/util/List;)V

    return-object v0
.end method

.method public getConflictingServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)Ljava/util/Map;
    .registers 10

    .line 1227
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 1228
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_90

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 1229
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 1230
    :goto_1e
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_60

    .line 1231
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    .line 1232
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isActive()Z

    move-result v6

    if-nez v6, :cond_35

    goto :goto_5a

    .line 1235
    :cond_35
    invoke-static {v1, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->conflictForService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    move-result-object v6

    .line 1236
    invoke-direct {p0, v1, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->conflictForHost(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    move-result-object v5

    .line 1239
    sget-object v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    if-eq v6, v7, :cond_5d

    if-ne v5, v7, :cond_44

    goto :goto_5d

    .line 1246
    :cond_44
    sget-object v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    if-ne v6, v7, :cond_4a

    const/4 v6, 0x1

    goto :goto_4b

    :cond_4a
    move v6, v3

    :goto_4b
    if-ne v5, v7, :cond_4f

    or-int/lit8 v6, v6, 0x2

    :cond_4f
    if-eqz v6, :cond_5a

    .line 1254
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    .line 1255
    invoke-virtual {v2, v5, v6}, Landroid/util/SparseIntArray;->put(II)V

    :cond_5a
    :goto_5a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 1241
    :cond_5d
    :goto_5d
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->clear()V

    :cond_60
    move v1, v3

    .line 1258
    :goto_61
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v4

    if-ge v1, v4, :cond_b

    .line 1259
    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 1260
    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 1261
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v6, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1262
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    or-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_61

    :cond_90
    return-object v0
.end method

.method public getHostnameForServiceId(I)Ljava/lang/String;
    .registers 2

    .line 1050
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 1054
    :cond_c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOffloadPacket(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
    .registers 9

    .line 1172
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-eqz v0, :cond_73

    .line 1176
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1179
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->ptrRecords:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1180
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetmAdvertisingOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->skipSubtypeAnnouncements()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->isSubtypePtrRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result v2

    if-eqz v2, :cond_32

    goto :goto_15

    .line 1184
    :cond_32
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 1186
    :cond_38
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz p1, :cond_41

    .line 1187
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1189
    :cond_41
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->txtRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    if-eqz p1, :cond_4a

    .line 1190
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1193
    :cond_4a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_50
    :goto_50
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_66

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1194
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    if-eqz v0, :cond_50

    .line 1195
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    .line 1200
    :cond_66
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    const v2, 0x8400

    .line 1201
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move-object v5, v3

    move-object v6, v3

    .line 1204
    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(ILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v1

    .line 1173
    :cond_73
    const-string p0, "Service is not registered: "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getReply(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    .line 682
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;->elapsedRealTime()J

    move-result-wide v8

    .line 683
    invoke-virtual/range {p2 .. p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    instance-of v13, v1, Ljava/net/Inet4Address;

    .line 690
    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    .line 691
    new-instance v11, Ljava/util/LinkedHashSet;

    invoke-direct {v11}, Ljava/util/LinkedHashSet;-><init>()V

    .line 693
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isUnicastReplyEnabled()Z

    move-result v7

    .line 695
    iget-object v1, v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move/from16 v16, v7

    :goto_28
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v17, 0x0

    const/4 v2, 0x1

    if-eqz v1, :cond_b6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    move v3, v2

    .line 697
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    const/4 v6, 0x0

    .line 701
    sget-object v12, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move v4, v3

    const/4 v3, 0x0

    move v5, v4

    const/4 v4, 0x0

    move/from16 v18, v5

    const/4 v5, 0x0

    move-object/from16 v19, v15

    move/from16 v15, v18

    .line 697
    invoke-direct/range {v0 .. v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->addReplyFromService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;Ljava/lang/String;ZJLjava/util/Set;Ljava/util/Set;Ljava/util/List;Z)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 702
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->isUnicastReplyRequested()Z

    move-result v2

    and-int v16, v16, v2

    :cond_54
    move/from16 v2, v17

    .line 706
    :goto_56
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_b2

    .line 707
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    .line 708
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isActive()Z

    move-result v4

    if-eqz v4, :cond_72

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z

    move-result v4

    if-eqz v4, :cond_77

    :cond_72
    move/from16 v17, v2

    move/from16 v18, v15

    goto :goto_ad

    :cond_77
    move/from16 v17, v2

    .line 711
    iget-object v2, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->allRecords:Ljava/util/List;

    iget-object v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->ptrRecords:Ljava/util/List;

    move-object v5, v4

    iget-object v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    move-object v6, v5

    iget-object v5, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->txtRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    iget-object v12, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 713
    invoke-virtual {v12}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v18, v3

    move-object v3, v6

    move-object v6, v12

    iget-object v12, v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    move-object/from16 v28, v18

    move/from16 v18, v15

    move-object/from16 v15, v28

    .line 711
    invoke-direct/range {v0 .. v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->addReplyFromService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;Ljava/lang/String;ZJLjava/util/Set;Ljava/util/Set;Ljava/util/List;Z)Z

    move-result v2

    if-eqz v2, :cond_ad

    .line 716
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->isUnicastReplyRequested()Z

    move-result v2

    and-int v16, v16, v2

    .line 717
    iget v2, v15, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->repliedServiceCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v15, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->repliedServiceCount:I

    .line 718
    iget v2, v15, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v15, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    :cond_ad
    :goto_ad
    add-int/lit8 v2, v17, 0x1

    move/from16 v15, v18

    goto :goto_56

    :cond_b2
    move-object/from16 v15, v19

    goto/16 :goto_28

    :cond_b6
    move/from16 v18, v2

    .line 727
    invoke-interface {v11, v10}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 729
    new-instance v1, Ljava/util/ArrayList;

    .line 730
    invoke-interface {v11}, Ljava/util/Set;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 731
    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c8
    :goto_c8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 735
    iget-object v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c8

    .line 736
    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c8

    :cond_e2
    const/4 v2, 0x2

    .line 745
    new-array v2, v2, [Ljava/util/Iterator;

    .line 746
    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    aput-object v3, v2, v17

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    aput-object v3, v2, v18

    .line 745
    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->addNsecRecordsForUniqueNames(Ljava/util/List;[Ljava/util/Iterator;)V

    .line 748
    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v2

    if-nez v2, :cond_108

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_108

    .line 760
    invoke-direct/range {p0 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->isTruncatedKnownAnswerPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)Z

    move-result v2

    if-nez v2, :cond_108

    const/4 v0, 0x0

    return-object v0

    .line 767
    :cond_108
    iget v2, v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->flags:I

    and-int/lit16 v2, v2, 0x200

    const/16 v3, 0x64

    if-eqz v2, :cond_11d

    .line 769
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDelayGenerator:Ljava/util/Random;

    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-long v2, v0

    const-wide/16 v4, 0x190

    :goto_119
    add-long/2addr v2, v4

    :goto_11a
    move-wide/from16 v23, v2

    goto :goto_140

    .line 770
    :cond_11d
    iget-object v2, v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    move/from16 v15, v18

    if-gt v2, v15, :cond_136

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda3;-><init>()V

    .line 771
    invoke-static {v10, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/Collection;Ljava/util/function/Predicate;)Z

    move-result v2

    if-eqz v2, :cond_133

    goto :goto_136

    :cond_133
    const-wide/16 v2, 0x0

    goto :goto_11a

    .line 778
    :cond_136
    :goto_136
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDelayGenerator:Ljava/util/Random;

    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-long v2, v0

    const-wide/16 v4, 0x14

    goto :goto_119

    :goto_140
    if-eqz v16, :cond_145

    move-object/from16 v25, p2

    goto :goto_14f

    :cond_145
    if-eqz v13, :cond_14c

    .line 794
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV4_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    :goto_149
    move-object/from16 v25, v0

    goto :goto_14f

    .line 796
    :cond_14c
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV6_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    goto :goto_149

    .line 800
    :goto_14f
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 801
    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15c
    :goto_15c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_183

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    add-long v4, v8, v23

    .line 803
    iput-wide v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastSentTimeMs:J

    if-nez v16, :cond_175

    if-eqz v13, :cond_173

    .line 806
    iput-wide v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastAdvertisedOnIpv4TimeMs:J

    goto :goto_175

    .line 808
    :cond_173
    iput-wide v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastAdvertisedOnIpv6TimeMs:J

    .line 812
    :cond_175
    :goto_175
    iget-object v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15c

    .line 813
    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15c

    .line 817
    :cond_183
    new-instance v20, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v26, p2

    move-object/from16 v21, v0

    move-object/from16 v22, v1

    move-object/from16 v27, v2

    invoke-direct/range {v20 .. v27}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplyInfo;-><init>(Ljava/util/List;Ljava/util/List;JLjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;Ljava/util/List;)V

    return-object v20
.end method

.method public getSentPacketCount(I)I
    .registers 2

    .line 645
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 647
    :cond_c
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    return p0
.end method

.method public getServiceRepliedRequestsCount(I)I
    .registers 2

    .line 636
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 638
    :cond_c
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->repliedServiceCount:I

    return p0
.end method

.method public getServicesCount()I
    .registers 1

    .line 629
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    return p0
.end method

.method public hasActiveService(I)Z
    .registers 2

    .line 1433
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 1436
    :cond_c
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->exiting:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isProbing(I)Z
    .registers 2

    .line 1423
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 1426
    :cond_c
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z

    move-result p0

    return p0
.end method

.method public onAdvertisementSent(II)V
    .registers 6

    .line 1460
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez p1, :cond_b

    return-void

    .line 1463
    :cond_b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$Dependencies;->elapsedRealTime()J

    move-result-wide v0

    .line 1464
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->getFilteredAllRecords()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 1465
    iput-wide v0, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastSentTimeMs:J

    .line 1466
    iput-wide v0, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastAdvertisedOnIpv4TimeMs:J

    .line 1467
    iput-wide v0, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->lastAdvertisedOnIpv6TimeMs:J

    goto :goto_19

    .line 1469
    :cond_2c
    iget p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    add-int/2addr p0, p2

    iput p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    return-void
.end method

.method public onProbingSent(II)V
    .registers 3

    .line 1476
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez p0, :cond_b

    return-void

    .line 1478
    :cond_b
    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    add-int/2addr p1, p2

    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    return-void
.end method

.method public onProbingSucceeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;
    .registers 4

    .line 1102
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result p1

    .line 1103
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-eqz v0, :cond_17

    const/4 v1, 0x0

    .line 1107
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->setProbing(Z)V

    .line 1109
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->makeAnnouncementInfo(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;

    move-result-object p0

    return-object p0

    .line 1105
    :cond_17
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Service is not registered: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeService(I)V
    .registers 2

    .line 622
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public renameServiceForConflict(ILandroid/net/nsd/NsdServiceInfo;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;
    .registers 10

    .line 1446
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    move-object v1, v0

    .line 1449
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    move-object v2, v1

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeviceHostname:[Ljava/lang/String;

    iget v3, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->repliedServiceCount:I

    iget v4, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->-$$Nest$fgetmAdvertisingOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    move-result-object v5

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;-><init>([Ljava/lang/String;Landroid/net/nsd/NsdServiceInfo;IILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    .line 1452
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1453
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->makeProbingInfo(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    move-result-object p0

    return-object p0
.end method

.method public restartAnnouncingForHostname(Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 1082
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1083
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;Ljava/util/ArrayList;)V

    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->forEachActiveServiceRegistrationWithHostname(Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method public restartProbingForHostname(Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 1063
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1064
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;Ljava/util/ArrayList;)V

    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->forEachActiveServiceRegistrationWithHostname(Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method public setServiceProbing(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;
    .registers 4

    .line 1411
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    const/4 v1, 0x1

    .line 1414
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->setProbing(Z)V

    .line 1416
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->makeProbingInfo(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    move-result-object p0

    return-object p0
.end method

.method public updateAddresses(Ljava/util/List;)V
    .registers 23

    move-object/from16 v0, p0

    .line 440
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 441
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/LinkAddress;

    .line 442
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsIgnoreTemporaryIPv6AddressesEnabled:Z

    if-eqz v3, :cond_2d

    invoke-virtual {v2}, Landroid/net/LinkAddress;->isIpv6()Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 443
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getFlags()I

    move-result v3

    sget v4, Landroid/system/OsConstants;->IFA_F_TEMPORARY:I

    and-int/2addr v3, v4

    if-eqz v3, :cond_2d

    goto :goto_b

    .line 447
    :cond_2d
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getReverseDnsAddress(Ljava/net/InetAddress;)[Ljava/lang/String;

    move-result-object v5

    .line 448
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    new-instance v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    sget-wide v18, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->DEFAULT_NAME_RECORDS_TTL_MILLIS:J

    iget-object v11, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeviceHostname:[Ljava/lang/String;

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    move-wide/from16 v9, v18

    invoke-direct/range {v4 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {v12, v5, v4, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 458
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mGeneralRecords:Ljava/util/List;

    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v13, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    iget-object v14, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mDeviceHostname:[Ljava/lang/String;

    const/16 v17, 0x1

    .line 465
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v20

    const-wide/16 v15, 0x0

    invoke-direct/range {v13 .. v20}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;JZJLjava/net/InetAddress;)V

    invoke-direct {v4, v5, v13, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    .line 458
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_69
    return-void
.end method

.method public updateService(ILjava/util/Set;)V
    .registers 5

    .line 477
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    if-eqz v0, :cond_16

    .line 482
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v0, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->withSubtypes(Ljava/util/Set;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    move-result-object p2

    .line 484
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->mServices:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void

    .line 479
    :cond_16
    const-string p0, "Service ID must already exist for an update request: "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method
