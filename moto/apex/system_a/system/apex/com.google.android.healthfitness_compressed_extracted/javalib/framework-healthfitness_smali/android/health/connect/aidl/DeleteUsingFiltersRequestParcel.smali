.class public Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;
.super Ljava/lang/Object;
.source "DeleteUsingFiltersRequestParcel.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/health/connect/internal/PackageNameUnmasker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Landroid/health/connect/internal/PackageNameUnmasker<",
        "Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;",
        ">;"
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mEndTime:J

.field private final blacklist mLocalTimeFilter:Z

.field private blacklist mPackageNameFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

.field private final blacklist mRecordTypeFilters:[I

.field private final blacklist mStartTime:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 43
    new-instance v0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel$1;

    invoke-direct {v0}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel$1;-><init>()V

    sput-object v0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/DeleteUsingFiltersRequest;)V
    .registers 4
    .param p1, "request"    # Landroid/health/connect/DeleteUsingFiltersRequest;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    nop

    .line 75
    invoke-virtual {p1}, Landroid/health/connect/DeleteUsingFiltersRequest;->getDataOrigins()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/aidl/AggregateDataRequestParcel$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/aidl/AggregateDataRequestParcel$$ExternalSyntheticLambda0;-><init>()V

    .line 76
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 77
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    .line 78
    nop

    .line 79
    invoke-virtual {p1}, Landroid/health/connect/DeleteUsingFiltersRequest;->getRecordTypes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel$$ExternalSyntheticLambda1;-><init>()V

    .line 80
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    .line 84
    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    .line 86
    invoke-virtual {p1}, Landroid/health/connect/DeleteUsingFiltersRequest;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    if-nez v0, :cond_49

    .line 88
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    .line 89
    iput-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    .line 90
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    goto :goto_69

    .line 92
    :cond_49
    nop

    .line 93
    invoke-virtual {p1}, Landroid/health/connect/DeleteUsingFiltersRequest;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterStartTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    .line 94
    invoke-virtual {p1}, Landroid/health/connect/DeleteUsingFiltersRequest;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterEndTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    .line 95
    nop

    .line 96
    invoke-virtual {p1}, Landroid/health/connect/DeleteUsingFiltersRequest;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->isLocalTimeFilter(Landroid/health/connect/TimeRangeFilter;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    .line 98
    :goto_69
    new-instance v0, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/health/connect/aidl/RecordIdFiltersParcel;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 99
    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/aidl/RecordIdFiltersParcel;Ljava/lang/String;)V
    .registers 6
    .param p1, "recordIdFiltersParcel"    # Landroid/health/connect/aidl/RecordIdFiltersParcel;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    .line 105
    const/4 v0, 0x0

    new-array v1, v0, [I

    iput-object v1, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    .line 106
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    .line 107
    iput-wide v1, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    .line 108
    iput-boolean v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    .line 109
    iput-object p1, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 110
    return-void
.end method

.method protected constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    .line 68
    const-class v0, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 70
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 69
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    iput-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 71
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/List;[IJJLandroid/health/connect/aidl/RecordIdFiltersParcel;Z)V
    .registers 9
    .param p2, "recordTypeFilters"    # [I
    .param p3, "startTime"    # J
    .param p5, "endTime"    # J
    .param p7, "recordIdFiltersParcel"    # Landroid/health/connect/aidl/RecordIdFiltersParcel;
    .param p8, "localTimeFilter"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[IJJ",
            "Landroid/health/connect/aidl/RecordIdFiltersParcel;",
            "Z)V"
        }
    .end annotation

    .line 131
    .local p1, "packageNameFilters":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p1, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    .line 133
    iput-object p2, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    .line 134
    iput-wide p3, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    .line 135
    iput-wide p5, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    .line 136
    iput-object p7, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 137
    iput-boolean p8, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    .line 138
    return-void
.end method

.method static synthetic blacklist lambda$getRecordTypeFilters$1(Landroid/health/connect/RecordIdFilter;)Ljava/lang/Integer;
    .registers 3
    .param p0, "recordIdFilter"    # Landroid/health/connect/RecordIdFilter;

    .line 146
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    .line 147
    invoke-virtual {p0}, Landroid/health/connect/RecordIdFilter;->getRecordType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    move-result v0

    .line 146
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$new$0(Ljava/lang/Class;)I
    .registers 2
    .param p0, "recordType"    # Ljava/lang/Class;

    .line 82
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    .line 83
    invoke-virtual {v0, p0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    move-result v0

    .line 82
    return v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 172
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getEndTime()J
    .registers 3

    .line 162
    iget-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    return-wide v0
.end method

.method public blacklist getPackageNameFilters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 117
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;
    .registers 2

    .line 113
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    return-object v0
.end method

.method public blacklist getRecordTypeFilters()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 141
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    if-eqz v0, :cond_34

    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 142
    invoke-virtual {v0}, Landroid/health/connect/aidl/RecordIdFiltersParcel;->getRecordIdFilters()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_34

    .line 143
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    invoke-virtual {v0}, Landroid/health/connect/aidl/RecordIdFiltersParcel;->getRecordIdFilters()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel$$ExternalSyntheticLambda0;-><init>()V

    .line 144
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 148
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 149
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 150
    invoke-interface {v0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    move-result-object v0

    .line 151
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 143
    return-object v0

    .line 154
    :cond_34
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStartTime()J
    .registers 3

    .line 158
    iget-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    return-wide v0
.end method

.method public blacklist isLocalTimeFilter()Z
    .registers 2

    .line 186
    iget-boolean v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    return v0
.end method

.method public blacklist setPackageNameFilters(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 121
    .local p1, "packages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    iput-object p1, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    .line 123
    return-void
.end method

.method public blacklist toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;"
        }
    .end annotation

    .line 199
    .local p1, "packageUnmasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    iget-object v1, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    .line 200
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    iget-wide v3, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    iget-wide v5, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    iget-object v7, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    iget-boolean v8, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;-><init>(Ljava/util/List;[IJJLandroid/health/connect/aidl/RecordIdFiltersParcel;Z)V

    .line 199
    return-object v0
.end method

.method public bridge synthetic blacklist toUnmasked(Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    move-result-object p1

    return-object p1
.end method

.method public blacklist usesIdFilters()Z
    .registers 2

    .line 166
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    invoke-virtual {v0}, Landroid/health/connect/aidl/RecordIdFiltersParcel;->getRecordIdFilters()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 167
    invoke-virtual {v0}, Landroid/health/connect/aidl/RecordIdFiltersParcel;->getRecordIdFilters()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 166
    :goto_17
    return v0
.end method

.method public blacklist usesNonIdFilters()Z
    .registers 5

    .line 190
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    array-length v0, v0

    if-nez v0, :cond_16

    iget-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_16

    iget-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 v0, 0x1

    :goto_17
    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 177
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mPackageNameFilters:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 178
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordTypeFilters:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 179
    iget-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mStartTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 180
    iget-wide v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mEndTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 181
    iget-boolean v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mLocalTimeFilter:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 182
    iget-object v0, p0, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 183
    return-void
.end method
