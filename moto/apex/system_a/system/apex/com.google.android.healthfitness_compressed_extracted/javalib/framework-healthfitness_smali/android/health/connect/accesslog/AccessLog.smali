.class public final Landroid/health/connect/accesslog/AccessLog;
.super Ljava/lang/Object;
.source "AccessLog.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/accesslog/AccessLog$OperationType;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/accesslog/AccessLog;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAccessTime:Ljava/time/Instant;

.field private blacklist mIsMedicalDataSourceAccessed:Z

.field private blacklist mMedicalResourceTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mOperationType:I

.field private final blacklist mPackageName:Ljava/lang/String;

.field private final blacklist mRecordTypesList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 139
    new-instance v0, Landroid/health/connect/accesslog/AccessLog$1;

    invoke-direct {v0}, Landroid/health/connect/accesslog/AccessLog$1;-><init>()V

    sput-object v0, Landroid/health/connect/accesslog/AccessLog;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 11
    .param p1, "in"    # Landroid/os/Parcel;

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    .line 59
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mMedicalResourceTypes:Ljava/util/Set;

    .line 60
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/health/connect/accesslog/AccessLog;->mIsMedicalDataSourceAccessed:Z

    .line 121
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v1

    .line 123
    .local v1, "healthConnectMappings":Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 124
    .local v2, "recordTypes":[I
    array-length v3, v2

    move v4, v0

    :goto_24
    if-ge v4, v3, :cond_3e

    aget v5, v2, v4

    .line 125
    .local v5, "recordType":I
    iget-object v6, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    .line 126
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Class;

    .line 125
    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    .end local v5    # "recordType":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    .line 128
    :cond_3e
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Landroid/health/connect/accesslog/AccessLog;->mPackageName:Ljava/lang/String;

    .line 129
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v3

    iput-object v3, p0, Landroid/health/connect/accesslog/AccessLog;->mAccessTime:Ljava/time/Instant;

    .line 130
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Landroid/health/connect/accesslog/AccessLog;->mOperationType:I

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 132
    .local v3, "medicalResourceTypes":[I
    array-length v4, v3

    :goto_65
    if-ge v0, v4, :cond_75

    aget v5, v3, v0

    .line 133
    .local v5, "medicalResourceType":I
    iget-object v6, p0, Landroid/health/connect/accesslog/AccessLog;->mMedicalResourceTypes:Ljava/util/Set;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 132
    .end local v5    # "medicalResourceType":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_65

    .line 135
    :cond_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/accesslog/AccessLog;->mIsMedicalDataSourceAccessed:Z

    .line 136
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/accesslog/AccessLog-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/accesslog/AccessLog;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;JILjava/util/Set;Z)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "accessTimeInMillis"    # J
    .param p4, "operationType"    # I
    .param p6, "isMedicalDataSourceAccessed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JI",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .line 106
    .local p5, "medicalResourceTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    .line 59
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mMedicalResourceTypes:Ljava/util/Set;

    .line 60
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/health/connect/accesslog/AccessLog;->mIsMedicalDataSourceAccessed:Z

    .line 107
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    invoke-static {p4}, Landroid/health/connect/accesslog/AccessLog$OperationType;->-$$Nest$smvalidateOperationType(I)V

    .line 109
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    invoke-interface {p5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 111
    .local v1, "medicalResourceType":I
    invoke-static {v1}, Landroid/health/connect/datatypes/MedicalResource;->validateMedicalResourceType(I)V

    .line 112
    .end local v1    # "medicalResourceType":I
    goto :goto_21

    .line 113
    :cond_35
    iput-object p1, p0, Landroid/health/connect/accesslog/AccessLog;->mPackageName:Ljava/lang/String;

    .line 114
    invoke-static {p2, p3}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mAccessTime:Ljava/time/Instant;

    .line 115
    iput p4, p0, Landroid/health/connect/accesslog/AccessLog;->mOperationType:I

    .line 116
    iput-object p5, p0, Landroid/health/connect/accesslog/AccessLog;->mMedicalResourceTypes:Ljava/util/Set;

    .line 117
    iput-boolean p6, p0, Landroid/health/connect/accesslog/AccessLog;->mIsMedicalDataSourceAccessed:Z

    .line 118
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/util/List;JI)V
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
    .param p3, "accessTimeInMillis"    # J
    .param p5, "operationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;JI)V"
        }
    .end annotation

    .line 76
    .local p2, "recordTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    .line 59
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mMedicalResourceTypes:Ljava/util/Set;

    .line 60
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/health/connect/accesslog/AccessLog;->mIsMedicalDataSourceAccessed:Z

    .line 77
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iput-object p1, p0, Landroid/health/connect/accesslog/AccessLog;->mPackageName:Ljava/lang/String;

    .line 81
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    .line 82
    .local v0, "healthConnectMappings":Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_24
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 83
    .local v2, "recordType":I
    iget-object v3, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    .line 84
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    .line 83
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    .end local v2    # "recordType":I
    goto :goto_24

    .line 86
    :cond_48
    invoke-static {p3, p4}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/accesslog/AccessLog;->mAccessTime:Ljava/time/Instant;

    .line 87
    iput p5, p0, Landroid/health/connect/accesslog/AccessLog;->mOperationType:I

    .line 88
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 224
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getAccessTime()Ljava/time/Instant;
    .registers 2

    .line 167
    iget-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mAccessTime:Ljava/time/Instant;

    return-object v0
.end method

.method public whitelist getMedicalResourceTypes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 181
    iget-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mMedicalResourceTypes:Ljava/util/Set;

    return-object v0
.end method

.method public whitelist getOperationType()I
    .registers 2

    .line 173
    iget v0, p0, Landroid/health/connect/accesslog/AccessLog;->mOperationType:I

    return v0
.end method

.method public whitelist getPackageName()Ljava/lang/String;
    .registers 2

    .line 161
    iget-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getRecordTypes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation

    .line 155
    iget-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    return-object v0
.end method

.method public whitelist isMedicalDataSourceAccessed()Z
    .registers 2

    .line 187
    iget-boolean v0, p0, Landroid/health/connect/accesslog/AccessLog;->mIsMedicalDataSourceAccessed:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 8
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 236
    iget-object v0, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 237
    .local v0, "recordTypeCount":I
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v1

    .line 238
    .local v1, "healthConnectMappings":Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    new-array v2, v0, [I

    .line 239
    .local v2, "recordTypes":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_d
    if-ge v3, v0, :cond_20

    .line 240
    iget-object v4, p0, Landroid/health/connect/accesslog/AccessLog;->mRecordTypesList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    invoke-virtual {v1, v4}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    move-result v4

    aput v4, v2, v3

    .line 239
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 242
    .end local v3    # "i":I
    :cond_20
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 243
    iget-object v3, p0, Landroid/health/connect/accesslog/AccessLog;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 244
    iget-object v3, p0, Landroid/health/connect/accesslog/AccessLog;->mAccessTime:Ljava/time/Instant;

    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/os/Parcel;->writeLong(J)V

    .line 245
    iget v3, p0, Landroid/health/connect/accesslog/AccessLog;->mOperationType:I

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 246
    iget-object v3, p0, Landroid/health/connect/accesslog/AccessLog;->mMedicalResourceTypes:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 247
    iget-boolean v3, p0, Landroid/health/connect/accesslog/AccessLog;->mIsMedicalDataSourceAccessed:Z

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 248
    return-void
.end method
