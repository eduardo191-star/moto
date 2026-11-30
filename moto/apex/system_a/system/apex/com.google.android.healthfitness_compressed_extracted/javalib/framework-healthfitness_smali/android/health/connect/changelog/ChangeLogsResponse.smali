.class public final Landroid/health/connect/changelog/ChangeLogsResponse;
.super Ljava/lang/Object;
.source "ChangeLogsResponse.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;,
        Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/changelog/ChangeLogsResponse;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDeletedLogs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDeletedMedicalResources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mHasMorePages:Z

.field private final blacklist mNextChangesToken:Ljava/lang/String;

.field private final blacklist mUpsertedMedicalResources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/MedicalResource;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mUpsertedRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 128
    new-instance v0, Landroid/health/connect/changelog/ChangeLogsResponse$1;

    invoke-direct {v0}, Landroid/health/connect/changelog/ChangeLogsResponse$1;-><init>()V

    sput-object v0, Landroid/health/connect/changelog/ChangeLogsResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/aidl/RecordsParcel;Ljava/util/List;Ljava/lang/String;Z)V
    .registers 7
    .param p1, "upsertedRecords"    # Landroid/health/connect/aidl/RecordsParcel;
    .param p3, "nextChangesToken"    # Ljava/lang/String;
    .param p4, "hasMorePages"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/aidl/RecordsParcel;",
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 67
    .local p2, "deletedLogs":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    nop

    .line 69
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->getInstance()Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    move-result-object v0

    .line 70
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/aidl/RecordsParcel;

    invoke-virtual {v1}, Landroid/health/connect/aidl/RecordsParcel;->getRecords()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->getExternalRecords(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    .line 71
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    .line 72
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    .line 73
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    .line 74
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    .line 75
    iput-boolean p4, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    .line 76
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 5
    .param p1, "in"    # Landroid/os/Parcel;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    nop

    .line 100
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->getInstance()Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    move-result-object v0

    const-class v1, Landroid/health/connect/aidl/RecordsParcel;

    .line 103
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-class v2, Landroid/health/connect/aidl/RecordsParcel;

    .line 102
    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/aidl/RecordsParcel;

    .line 105
    invoke-virtual {v1}, Landroid/health/connect/aidl/RecordsParcel;->getRecords()Ljava/util/List;

    move-result-object v1

    .line 101
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->getExternalRecords(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    .line 106
    const-class v0, Landroid/health/connect/aidl/DeletedLogsParcel;

    .line 107
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/health/connect/aidl/DeletedLogsParcel;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/aidl/DeletedLogsParcel;

    .line 108
    invoke-virtual {v0}, Landroid/health/connect/aidl/DeletedLogsParcel;->getDeletedLogs()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    .line 110
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    .line 111
    nop

    .line 112
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 116
    const-class v0, Landroid/health/connect/aidl/MedicalResourceListParcel;

    .line 114
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/health/connect/aidl/MedicalResourceListParcel;

    .line 113
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/aidl/MedicalResourceListParcel;

    .line 116
    invoke-virtual {v0}, Landroid/health/connect/aidl/MedicalResourceListParcel;->getMedicalResources()Ljava/util/List;

    move-result-object v0

    goto :goto_5e

    .line 117
    :cond_5a
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    :goto_5e
    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    .line 118
    nop

    .line 119
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 123
    const-class v0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;

    .line 121
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;

    .line 120
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;

    .line 123
    invoke-virtual {v0}, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->getDeletedMedicalResources()Ljava/util/List;

    move-result-object v0

    goto :goto_7e

    .line 124
    :cond_7a
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    :goto_7e
    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    .line 125
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/changelog/ChangeLogsResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/changelog/ChangeLogsResponse;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Z)V
    .registers 8
    .param p5, "nextChangesToken"    # Ljava/lang/String;
    .param p6, "hasMorePages"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;",
            ">;",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/MedicalResource;",
            ">;",
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 89
    .local p1, "upsertedRecords":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/Record;>;"
    .local p2, "deletedLogs":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;>;"
    .local p3, "upsertedMedicalResources":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/MedicalResource;>;"
    .local p4, "deletedMedicalResources":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    .line 91
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    .line 92
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    .line 93
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    .line 94
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    .line 95
    iput-boolean p6, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    .line 96
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 201
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 222
    instance-of v0, p1, Landroid/health/connect/changelog/ChangeLogsResponse;

    const/4 v1, 0x0

    if-eqz v0, :cond_44

    move-object v0, p1

    check-cast v0, Landroid/health/connect/changelog/ChangeLogsResponse;

    .line 223
    .local v0, "that":Landroid/health/connect/changelog/ChangeLogsResponse;
    iget-boolean v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    iget-boolean v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    if-ne v2, v3, :cond_42

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    .line 224
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    .line 225
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    .line 226
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    .line 227
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    .line 228
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    const/4 v1, 0x1

    goto :goto_43

    :cond_42
    nop

    .line 223
    :goto_43
    return v1

    .line 222
    .end local v0    # "that":Landroid/health/connect/changelog/ChangeLogsResponse;
    :cond_44
    return v1
.end method

.method public whitelist getDeletedLogs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;",
            ">;"
        }
    .end annotation

    .line 162
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getDeletedMedicalResources()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;",
            ">;"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getNextChangesToken()Ljava/lang/String;
    .registers 2

    .line 191
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getUpsertedMedicalResources()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/MedicalResource;",
            ">;"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getUpsertedRecords()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    return-object v0
.end method

.method public whitelist hasMorePages()Z
    .registers 2

    .line 196
    iget-boolean v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 7

    .line 233
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    iget-object v3, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    iget-object v4, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    iget-boolean v5, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    .line 239
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object v0

    .line 233
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 7
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 206
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedRecords:Ljava/util/List;

    .line 207
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda0;-><init>()V

    .line 208
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 209
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 210
    .local v0, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    new-instance v1, Landroid/health/connect/aidl/RecordsParcel;

    invoke-direct {v1, v0}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 211
    new-instance v1, Landroid/health/connect/aidl/DeletedLogsParcel;

    iget-object v3, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    invoke-direct {v1, v3}, Landroid/health/connect/aidl/DeletedLogsParcel;-><init>(Ljava/util/List;)V

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 212
    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mNextChangesToken:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 213
    iget-boolean v1, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mHasMorePages:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 214
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v1

    if-eqz v1, :cond_50

    .line 215
    new-instance v1, Landroid/health/connect/aidl/MedicalResourceListParcel;

    iget-object v3, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mUpsertedMedicalResources:Ljava/util/List;

    invoke-direct {v1, v3}, Landroid/health/connect/aidl/MedicalResourceListParcel;-><init>(Ljava/util/List;)V

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 216
    new-instance v1, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;

    iget-object v3, p0, Landroid/health/connect/changelog/ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    invoke-direct {v1, v3}, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;-><init>(Ljava/util/List;)V

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 218
    :cond_50
    return-void
.end method
