.class public final Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;
.super Ljava/lang/Object;
.source "DeletedMedicalResourcesParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDeletedMedicalResources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$MzbiMPc5vi0Tces8M2J-fzfgS7U(Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;Landroid/os/Parcel;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->writeToParcelInternal(Landroid/os/Parcel;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel$1;

    invoke-direct {v0}, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel$1;-><init>()V

    sput-object v0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 10
    .param p1, "in"    # Landroid/os/Parcel;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {p1}, Landroid/health/connect/internal/ParcelUtils;->getParcelForSharedMemoryIfRequired(Landroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object p1

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 65
    .local v0, "size":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->mDeletedMedicalResources:Ljava/util/List;

    .line 66
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_13
    if-ge v1, v0, :cond_38

    .line 67
    const-class v2, Landroid/health/connect/MedicalResourceId;

    .line 69
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const-class v3, Landroid/health/connect/MedicalResourceId;

    .line 68
    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/MedicalResourceId;

    .line 70
    .local v2, "id":Landroid/health/connect/MedicalResourceId;
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 71
    .local v3, "time":J
    iget-object v5, p0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->mDeletedMedicalResources:Ljava/util/List;

    new-instance v6, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;

    .line 72
    invoke-static {v3, v4}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;-><init>(Landroid/health/connect/MedicalResourceId;Ljava/time/Instant;)V

    .line 71
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    .end local v2    # "id":Landroid/health/connect/MedicalResourceId;
    .end local v3    # "time":J
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 74
    .end local v1    # "i":I
    :cond_38
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/aidl/DeletedMedicalResourcesParcel-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;",
            ">;)V"
        }
    .end annotation

    .line 58
    .local p1, "deletedMedicalResources":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->mDeletedMedicalResources:Ljava/util/List;

    .line 60
    return-void
.end method

.method private blacklist writeToParcelInternal(Landroid/os/Parcel;)V
    .registers 6
    .param p1, "dest"    # Landroid/os/Parcel;

    .line 92
    iget-object v0, p0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->mDeletedMedicalResources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    iget-object v0, p0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->mDeletedMedicalResources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;

    .line 94
    .local v1, "deletedMedicalResource":Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;
    invoke-virtual {v1}, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->getDeletedMedicalResourceId()Landroid/health/connect/MedicalResourceId;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 95
    invoke-virtual {v1}, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->getDeletedTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 96
    .end local v1    # "deletedMedicalResource":Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;
    goto :goto_f

    .line 97
    :cond_2f
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 83
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getDeletedMedicalResources()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;",
            ">;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;->mDeletedMedicalResources:Ljava/util/List;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 88
    new-instance v0, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/health/connect/aidl/DeletedMedicalResourcesParcel$$ExternalSyntheticLambda0;-><init>(Landroid/health/connect/aidl/DeletedMedicalResourcesParcel;)V

    invoke-static {p1, p2, v0}, Landroid/health/connect/internal/ParcelUtils;->putToRequiredMemory(Landroid/os/Parcel;ILandroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;)V

    .line 89
    return-void
.end method
