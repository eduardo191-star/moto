.class public Landroid/health/connect/aidl/ReadRecordsRequestParcel;
.super Ljava/lang/Object;
.source "ReadRecordsRequestParcel.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/health/connect/internal/PackageNameUnmasker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Landroid/health/connect/internal/PackageNameUnmasker<",
        "Landroid/health/connect/aidl/ReadRecordsRequestParcel;",
        ">;"
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/aidl/ReadRecordsRequestParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAscending:Z

.field private final blacklist mEndTime:J

.field private final blacklist mLocalTimeFilter:Z

.field private final blacklist mPackageFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPageSize:I

.field private final blacklist mPageToken:J

.field private final blacklist mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

.field private final blacklist mRecordType:I

.field private final blacklist mStartTime:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Landroid/health/connect/aidl/ReadRecordsRequestParcel$1;

    invoke-direct {v0}, Landroid/health/connect/aidl/ReadRecordsRequestParcel$1;-><init>()V

    sput-object v0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/ReadRecordsRequestUsingFilters;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/ReadRecordsRequestUsingFilters<",
            "*>;)V"
        }
    .end annotation

    .line 97
    .local p1, "request":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_28

    .line 99
    nop

    .line 100
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getDataOrigins()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/aidl/AggregateDataRequestParcel$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/aidl/AggregateDataRequestParcel$$ExternalSyntheticLambda0;-><init>()V

    .line 101
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 102
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    goto :goto_32

    .line 104
    :cond_28
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    .line 107
    :goto_32
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 108
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    if-nez v0, :cond_45

    .line 110
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    .line 111
    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    .line 112
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    goto :goto_65

    .line 114
    :cond_45
    nop

    .line 115
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterStartTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    .line 116
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterEndTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    .line 117
    nop

    .line 118
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->isLocalTimeFilter(Landroid/health/connect/TimeRangeFilter;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    .line 121
    :goto_65
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getRecordType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    move-result v0

    iput v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    .line 122
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getPageSize()I

    move-result v0

    iput v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    .line 123
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getPageToken()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    .line 124
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->isAscending()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    .line 125
    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/ReadRecordsRequestUsingIds;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/ReadRecordsRequestUsingIds<",
            "*>;)V"
        }
    .end annotation

    .line 83
    .local p1, "request":Landroid/health/connect/ReadRecordsRequestUsingIds;, "Landroid/health/connect/ReadRecordsRequestUsingIds<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    .line 85
    new-instance v0, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingIds;->getRecordIdFilters()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/health/connect/aidl/RecordIdFiltersParcel;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 86
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    .line 87
    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    .line 88
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v2

    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingIds;->getRecordType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    move-result v2

    iput v2, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    .line 89
    const/4 v2, -0x1

    iput v2, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    .line 90
    const/4 v2, 0x0

    iput-boolean v2, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    .line 93
    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    .line 94
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    .line 95
    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/aidl/RecordIdFiltersParcel;ILjava/util/List;JJIJZZ)V
    .registers 13
    .param p1, "recordIdFiltersParcel"    # Landroid/health/connect/aidl/RecordIdFiltersParcel;
    .param p2, "recordType"    # I
    .param p4, "startTime"    # J
    .param p6, "endTime"    # J
    .param p8, "pageSize"    # I
    .param p9, "pageToken"    # J
    .param p11, "ascending"    # Z
    .param p12, "localTimeFilter"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/aidl/RecordIdFiltersParcel;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JJIJZZ)V"
        }
    .end annotation

    .line 136
    .local p3, "packageFilters":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p1, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 138
    iput p2, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    .line 139
    iput-object p3, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    .line 140
    iput-wide p4, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    .line 141
    iput-wide p6, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    .line 142
    iput p8, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    .line 143
    iput-wide p9, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    .line 144
    iput-boolean p11, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    .line 145
    iput-boolean p12, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    .line 146
    return-void
.end method

.method protected constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    .line 75
    const-class v0, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 77
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 76
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    .line 81
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 187
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getEndTime()J
    .registers 3

    .line 161
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    return-wide v0
.end method

.method public blacklist getPackageFilters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 153
    iget-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getPageSize()I
    .registers 2

    .line 170
    iget v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    return v0
.end method

.method public blacklist getPageToken()J
    .registers 3

    .line 174
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    return-wide v0
.end method

.method public blacklist getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;
    .registers 2

    .line 166
    iget-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    return-object v0
.end method

.method public blacklist getRecordType()I
    .registers 2

    .line 149
    iget v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    return v0
.end method

.method public blacklist getStartTime()J
    .registers 3

    .line 157
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    return-wide v0
.end method

.method public blacklist isAscending()Z
    .registers 2

    .line 182
    iget-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    return v0
.end method

.method public blacklist toDdpRequestParcel(Ljava/lang/String;)Landroid/health/connect/aidl/ReadRecordsRequestParcel;
    .registers 16
    .param p1, "syntheticPackageName"    # Ljava/lang/String;

    .line 237
    iget-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 238
    return-object p0

    .line 241
    :cond_9
    new-instance v1, Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    iget v3, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    .line 244
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    iget-wide v5, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    iget-wide v7, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    iget v9, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    iget-wide v10, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    iget-boolean v12, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    iget-boolean v13, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    const/4 v2, 0x0

    invoke-direct/range {v1 .. v13}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;-><init>(Landroid/health/connect/aidl/RecordIdFiltersParcel;ILjava/util/List;JJIJZZ)V

    .line 241
    return-object v1
.end method

.method public blacklist toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsRequestParcel;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/aidl/ReadRecordsRequestParcel;"
        }
    .end annotation

    .line 210
    .local p1, "packageUnmasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    iget-object v1, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    iget v2, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    iget-object v3, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    .line 213
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v3

    iget-wide v4, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    iget-wide v6, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    iget v8, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    iget-wide v9, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    iget-boolean v11, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    iget-boolean v12, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    invoke-direct/range {v0 .. v12}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;-><init>(Landroid/health/connect/aidl/RecordIdFiltersParcel;ILjava/util/List;JJIJZZ)V

    .line 210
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

    .line 44
    invoke-virtual {p0, p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    move-result-object p1

    return-object p1
.end method

.method public blacklist usesLocalTimeFilter()Z
    .registers 2

    .line 191
    iget-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 196
    iget v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mStartTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 198
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mEndTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 199
    iget-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mLocalTimeFilter:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 200
    iget-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPackageFilters:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 201
    iget-object v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mRecordIdFiltersParcel:Landroid/health/connect/aidl/RecordIdFiltersParcel;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 202
    iget v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 203
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mPageToken:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 204
    iget-boolean v0, p0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->mAscending:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 205
    return-void
.end method
