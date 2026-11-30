.class public final Landroid/health/connect/ReadRecordsRequestUsingFilters;
.super Landroid/health/connect/ReadRecordsRequest;
.source "ReadRecordsRequestUsingFilters.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/health/connect/datatypes/Record;",
        ">",
        "Landroid/health/connect/ReadRecordsRequest<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final blacklist mAscending:Z

.field private final blacklist mDataOrigins:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDeviceId:Ljava/lang/String;

.field private final blacklist mPageSize:I

.field private final blacklist mPageToken:J

.field private final blacklist mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/TimeRangeFilter;Ljava/lang/Class;Ljava/util/Set;IJZLjava/lang/String;)V
    .registers 10
    .param p1, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;
    .param p4, "pageSize"    # I
    .param p5, "pageToken"    # J
    .param p7, "ascending"    # Z
    .param p8, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/TimeRangeFilter;",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;IJZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 66
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    .local p2, "recordType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p3, "dataOrigins":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/datatypes/DataOrigin;>;"
    invoke-direct {p0, p2}, Landroid/health/connect/ReadRecordsRequest;-><init>(Ljava/lang/Class;)V

    .line 67
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    iput-object p1, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    .line 69
    iput-object p3, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mDataOrigins:Ljava/util/Set;

    .line 70
    iput p4, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mPageSize:I

    .line 71
    invoke-static {p5, p6, p7}, Landroid/health/connect/PageTokenWrapper;->from(JZ)Landroid/health/connect/PageTokenWrapper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/PageTokenWrapper;->isAscending()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mAscending:Z

    .line 72
    iput-wide p5, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mPageToken:J

    .line 73
    iput-object p8, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mDeviceId:Ljava/lang/String;

    .line 74
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/TimeRangeFilter;Ljava/lang/Class;Ljava/util/Set;IJZLjava/lang/String;Landroid/health/connect/ReadRecordsRequestUsingFilters-IA;)V
    .registers 10

    invoke-direct/range {p0 .. p8}, Landroid/health/connect/ReadRecordsRequestUsingFilters;-><init>(Landroid/health/connect/TimeRangeFilter;Ljava/lang/Class;Ljava/util/Set;IJZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public whitelist getDataOrigins()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation

    .line 87
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    iget-object v0, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mDataOrigins:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getDeviceId()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 115
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    iget-object v0, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getPageSize()I
    .registers 2

    .line 93
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    iget v0, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mPageSize:I

    return v0
.end method

.method public whitelist getPageToken()J
    .registers 3

    .line 98
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mPageToken:J

    return-wide v0
.end method

.method public whitelist getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;
    .registers 2

    .line 79
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    iget-object v0, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    return-object v0
.end method

.method public whitelist isAscending()Z
    .registers 2

    .line 103
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    iget-boolean v0, p0, Landroid/health/connect/ReadRecordsRequestUsingFilters;->mAscending:Z

    return v0
.end method

.method public blacklist toReadRecordsRequestParcel()Landroid/health/connect/aidl/ReadRecordsRequestParcel;
    .registers 2

    .line 125
    .local p0, "this":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<TT;>;"
    new-instance v0, Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    invoke-direct {v0, p0}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;-><init>(Landroid/health/connect/ReadRecordsRequestUsingFilters;)V

    return-object v0
.end method
