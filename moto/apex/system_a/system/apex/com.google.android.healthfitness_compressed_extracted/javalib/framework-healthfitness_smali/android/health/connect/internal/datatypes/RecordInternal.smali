.class public abstract Landroid/health/connect/internal/datatypes/RecordInternal;
.super Ljava/lang/Object;
.source "RecordInternal.java"

# interfaces
.implements Landroid/health/connect/internal/PackageNameMasker;
.implements Landroid/health/connect/internal/PackageNameUnmasker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/health/connect/datatypes/Record;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/health/connect/internal/PackageNameMasker<",
        "Landroid/health/connect/internal/datatypes/RecordInternal<",
        "TT;>;>;",
        "Landroid/health/connect/internal/PackageNameUnmasker<",
        "Landroid/health/connect/internal/datatypes/RecordInternal<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private blacklist mAppInfoId:J

.field private blacklist mAppName:Ljava/lang/String;

.field private blacklist mClientRecordId:Ljava/lang/String;

.field private blacklist mClientRecordVersion:J

.field private blacklist mDeviceDataProviderId:J

.field private blacklist mDeviceInfoId:J

.field private blacklist mDeviceType:I

.field private blacklist mDisplayName:Ljava/lang/String;

.field private blacklist mLastModifiedTime:J

.field private blacklist mManufacturer:Ljava/lang/String;

.field private blacklist mModel:Ljava/lang/String;

.field private blacklist mPackageName:Ljava/lang/String;

.field private final blacklist mRecordIdentifier:I

.field private blacklist mRecordingMethod:I

.field private blacklist mRowId:I

.field private blacklist mUuid:Ljava/util/UUID;


# direct methods
.method constructor blacklist <init>()V
    .registers 4

    .line 68
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mLastModifiedTime:J

    .line 56
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordVersion:J

    .line 60
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceInfoId:J

    .line 61
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppInfoId:J

    .line 62
    const/4 v2, -0x1

    iput v2, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRowId:I

    .line 64
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceDataProviderId:J

    .line 69
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->constructRecordIdentifier()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRecordIdentifier:I

    .line 70
    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 5
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 76
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mLastModifiedTime:J

    .line 56
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordVersion:J

    .line 60
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceInfoId:J

    .line 61
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppInfoId:J

    .line 62
    const/4 v2, -0x1

    iput v2, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRowId:I

    .line 64
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceDataProviderId:J

    .line 77
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->constructRecordIdentifier()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRecordIdentifier:I

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 79
    .local v0, "uuidString":Ljava/lang/String;
    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    .line 80
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mUuid:Ljava/util/UUID;

    .line 82
    :cond_2a
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppName:Ljava/lang/String;

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mLastModifiedTime:J

    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordId:Ljava/lang/String;

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordVersion:J

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mManufacturer:Ljava/lang/String;

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mModel:Ljava/lang/String;

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceType:I

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRecordingMethod:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDisplayName:Ljava/lang/String;

    .line 92
    return-void
.end method

.method private blacklist constructRecordIdentifier()I
    .registers 3

    .line 116
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Landroid/health/connect/datatypes/Identifier;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/Identifier;

    .line 117
    .local v0, "annotation":Landroid/health/connect/datatypes/Identifier;
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/Identifier;

    invoke-interface {v1}, Landroid/health/connect/datatypes/Identifier;->recordIdentifier()I

    move-result v1

    return v1
.end method


# virtual methods
.method blacklist buildMetaData()Landroid/health/connect/datatypes/Metadata;
    .registers 6

    .line 340
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    new-instance v0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v0

    .line 342
    .local v0, "dataOrigin":Landroid/health/connect/datatypes/DataOrigin;
    new-instance v1, Landroid/health/connect/datatypes/Device$Builder;

    invoke-direct {v1}, Landroid/health/connect/datatypes/Device$Builder;-><init>()V

    .line 344
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getManufacturer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/health/connect/datatypes/Device$Builder;->setManufacturer(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    move-result-object v1

    .line 345
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceType()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/health/connect/datatypes/Device$Builder;->setType(I)Landroid/health/connect/datatypes/Device$Builder;

    move-result-object v1

    .line 346
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getModel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/health/connect/datatypes/Device$Builder;->setModel(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    move-result-object v1

    .line 347
    .local v1, "deviceBuilder":Landroid/health/connect/datatypes/Device$Builder;
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceDataProvidersApi()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 348
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/health/connect/datatypes/Device$Builder;->setDisplayName(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    .line 351
    :cond_3b
    new-instance v2, Landroid/health/connect/datatypes/Metadata$Builder;

    invoke-direct {v2}, Landroid/health/connect/datatypes/Metadata$Builder;-><init>()V

    .line 353
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/health/connect/datatypes/Metadata$Builder;->setClientRecordId(Ljava/lang/String;)Landroid/health/connect/datatypes/Metadata$Builder;

    move-result-object v2

    .line 354
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordVersion()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/health/connect/datatypes/Metadata$Builder;->setClientRecordVersion(J)Landroid/health/connect/datatypes/Metadata$Builder;

    move-result-object v2

    .line 355
    invoke-virtual {v2, v0}, Landroid/health/connect/datatypes/Metadata$Builder;->setDataOrigin(Landroid/health/connect/datatypes/DataOrigin;)Landroid/health/connect/datatypes/Metadata$Builder;

    move-result-object v2

    .line 356
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getLastModifiedTime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/health/connect/datatypes/Metadata$Builder;->setLastModifiedTime(Ljava/time/Instant;)Landroid/health/connect/datatypes/Metadata$Builder;

    move-result-object v2

    .line 357
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordingMethod()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/health/connect/datatypes/Metadata$Builder;->setRecordingMethod(I)Landroid/health/connect/datatypes/Metadata$Builder;

    move-result-object v2

    .line 358
    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device$Builder;->build()Landroid/health/connect/datatypes/Device;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/health/connect/datatypes/Metadata$Builder;->setDevice(Landroid/health/connect/datatypes/Device;)Landroid/health/connect/datatypes/Metadata$Builder;

    move-result-object v2

    .line 359
    .local v2, "builder":Landroid/health/connect/datatypes/Metadata$Builder;
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    move-result-object v3

    .line 360
    .local v3, "id":Ljava/util/UUID;
    if-eqz v3, :cond_7d

    .line 361
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/health/connect/datatypes/Metadata$Builder;->setId(Ljava/lang/String;)Landroid/health/connect/datatypes/Metadata$Builder;

    .line 363
    :cond_7d
    invoke-virtual {v2}, Landroid/health/connect/datatypes/Metadata$Builder;->build()Landroid/health/connect/datatypes/Metadata;

    move-result-object v4

    return-object v4
.end method

.method public blacklist getAppInfoId()J
    .registers 3

    .line 282
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppInfoId:J

    return-wide v0
.end method

.method public blacklist getAppName()Ljava/lang/String;
    .registers 2

    .line 197
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getClientRecordId()Ljava/lang/String;
    .registers 2

    .line 219
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getClientRecordVersion()J
    .registers 3

    .line 229
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordVersion:J

    return-wide v0
.end method

.method public blacklist getDeviceDataProviderId()J
    .registers 3

    .line 321
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceDataProviderId:J

    return-wide v0
.end method

.method public blacklist getDeviceInfoId()J
    .registers 3

    .line 272
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceInfoId:J

    return-wide v0
.end method

.method public blacklist getDeviceType()I
    .registers 2

    .line 262
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceType:I

    return v0
.end method

.method public blacklist getDisplayName()Ljava/lang/String;
    .registers 2

    .line 293
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getLastModifiedTime()J
    .registers 3

    .line 208
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mLastModifiedTime:J

    return-wide v0
.end method

.method public abstract blacklist getLocalDate()Ljava/time/LocalDate;
.end method

.method public blacklist getManufacturer()Ljava/lang/String;
    .registers 2

    .line 240
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mManufacturer:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getModel()Ljava/lang/String;
    .registers 2

    .line 251
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mModel:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 170
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public abstract blacklist getRecordTime()J
.end method

.method public blacklist getRecordType()I
    .registers 2

    .line 122
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRecordIdentifier:I

    return v0
.end method

.method public blacklist getRecordingMethod()I
    .registers 2

    .line 306
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRecordingMethod:I

    return v0
.end method

.method public blacklist getRowId()I
    .registers 2

    .line 181
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRowId:I

    return v0
.end method

.method public blacklist getUuid()Ljava/util/UUID;
    .registers 2

    .line 148
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mUuid:Ljava/util/UUID;

    return-object v0
.end method

.method abstract blacklist populateRecordTo(Landroid/os/Parcel;)V
.end method

.method public blacklist setAppInfoId(J)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 3
    .param p1, "appInfoId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 287
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppInfoId:J

    .line 288
    return-object p0
.end method

.method public blacklist setAppName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "appName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 203
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppName:Ljava/lang/String;

    .line 204
    return-object p0
.end method

.method public blacklist setClientRecordId(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "clientRecordId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 224
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordId:Ljava/lang/String;

    .line 225
    return-object p0
.end method

.method public blacklist setClientRecordVersion(J)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 3
    .param p1, "clientRecordVersion"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 234
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordVersion:J

    .line 235
    return-object p0
.end method

.method public blacklist setDeviceDataProviderId(J)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 3
    .param p1, "deviceDataProviderId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 330
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceDataProviderId:J

    .line 331
    return-object p0
.end method

.method public blacklist setDeviceInfoId(J)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 3
    .param p1, "deviceInfoId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 277
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceInfoId:J

    .line 278
    return-object p0
.end method

.method public blacklist setDeviceType(I)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "deviceType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 267
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceType:I

    .line 268
    return-object p0
.end method

.method public blacklist setDisplayName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "displayName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 299
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDisplayName:Ljava/lang/String;

    .line 300
    return-object p0
.end method

.method public blacklist setLastModifiedTime(J)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 3
    .param p1, "lastModifiedTime"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 213
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mLastModifiedTime:J

    .line 214
    return-object p0
.end method

.method public blacklist setManufacturer(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "manufacturer"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 245
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mManufacturer:Ljava/lang/String;

    .line 246
    return-object p0
.end method

.method public blacklist setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 5
    .param p1, "metaData"    # Landroid/health/connect/datatypes/Metadata;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/Metadata;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 369
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setUuid(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 370
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getDataOrigin()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/DataOrigin;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 371
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getLastModifiedTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/RecordInternal;->setLastModifiedTime(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 372
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getClientRecordId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setClientRecordId(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 373
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getClientRecordVersion()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/RecordInternal;->setClientRecordVersion(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 374
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getDevice()Landroid/health/connect/datatypes/Device;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setManufacturer(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 375
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getDevice()Landroid/health/connect/datatypes/Device;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setModel(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 376
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getDevice()Landroid/health/connect/datatypes/Device;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceType(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 377
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getRecordingMethod()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setRecordingMethod(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 378
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceDataProvidersApi()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 379
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Metadata;->getDevice()Landroid/health/connect/datatypes/Device;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/datatypes/Device;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDisplayName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 381
    :cond_6c
    return-object p0
.end method

.method public blacklist setModel(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "model"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 256
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mModel:Ljava/lang/String;

    .line 257
    return-object p0
.end method

.method public blacklist setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 175
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    .line 176
    return-object p0
.end method

.method public blacklist setRecordingMethod(I)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "recordingMethod"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 312
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRecordingMethod:I

    .line 313
    return-object p0
.end method

.method public blacklist setRowId(I)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "rowId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 186
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRowId:I

    .line 187
    return-object p0
.end method

.method public blacklist setUuid(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 3
    .param p1, "uuid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 159
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    if-eqz p1, :cond_10

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_10

    .line 164
    :cond_9
    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mUuid:Ljava/util/UUID;

    .line 165
    return-object p0

    .line 160
    :cond_10
    :goto_10
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mUuid:Ljava/util/UUID;

    .line 161
    return-object p0
.end method

.method public blacklist setUuid(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2
    .param p1, "uuid"    # Ljava/util/UUID;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/UUID;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 153
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mUuid:Ljava/util/UUID;

    .line 154
    return-object p0
.end method

.method public abstract blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public blacklist toMasked(Ljava/util/function/Function;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 97
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    .local p1, "packageMasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    iget-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 98
    return-object p0

    .line 101
    :cond_a
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist toMasked(Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 48
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object p1

    return-object p1
.end method

.method public blacklist toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 107
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    .local p1, "packageUnmasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    iget-object v1, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 108
    return-object p0

    .line 111
    :cond_a
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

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

    .line 48
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object p1

    return-object p1
.end method

.method public final blacklist writeToParcel(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 131
    .local p0, "this":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<TT;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mUuid:Ljava/util/UUID;

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_d

    :cond_7
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mUuid:Ljava/util/UUID;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_d
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 133
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mAppName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 134
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mLastModifiedTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 135
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 136
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mClientRecordVersion:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 137
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mManufacturer:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mModel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 139
    iget v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDeviceType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 140
    iget v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mRecordingMethod:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 141
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/RecordInternal;->mDisplayName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->populateRecordTo(Landroid/os/Parcel;)V

    .line 144
    return-void
.end method
