.class public final Landroid/net/thread/ThreadNetworkSpecifier;
.super Landroid/net/NetworkSpecifier;
.source "ThreadNetworkSpecifier.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/thread/ThreadNetworkSpecifier$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/thread/ThreadNetworkSpecifier;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist REDACT_FOR_THREAD_NETWORK_PRIVILEGED:J = 0x8L

.field private static final blacklist UNKNOWN_NETWORK_NAME:Ljava/lang/String; = "UNKNOWN"


# instance fields
.field private final blacklist mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

.field private final blacklist mShouldCreatePartitionIfNotFound:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActiveDataset(Landroid/net/thread/ThreadNetworkSpecifier;)Landroid/net/thread/ActiveOperationalDataset;
    .registers 1

    iget-object p0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmShouldCreatePartitionIfNotFound(Landroid/net/thread/ThreadNetworkSpecifier;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 187
    new-instance v0, Landroid/net/thread/ThreadNetworkSpecifier$1;

    invoke-direct {v0}, Landroid/net/thread/ThreadNetworkSpecifier$1;-><init>()V

    sput-object v0, Landroid/net/thread/ThreadNetworkSpecifier;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/thread/ThreadNetworkSpecifier$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    .line 60
    invoke-direct {p0}, Landroid/net/NetworkSpecifier;-><init>()V

    .line 61
    invoke-static {p1}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->-$$Nest$fgetmActiveDataset(Landroid/net/thread/ThreadNetworkSpecifier$Builder;)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v0

    iput-object v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    .line 62
    invoke-static {p1}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->-$$Nest$fgetmShouldCreatePartitionIfNotFound(Landroid/net/thread/ThreadNetworkSpecifier$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    .line 63
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/thread/ThreadNetworkSpecifier$Builder;Landroid/net/thread/ThreadNetworkSpecifier-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/thread/ThreadNetworkSpecifier;-><init>(Landroid/net/thread/ThreadNetworkSpecifier$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist canBeSatisfiedBy(Landroid/net/NetworkSpecifier;)Z
    .registers 5
    .param p1, "other"    # Landroid/net/NetworkSpecifier;

    .line 98
    instance-of v0, p1, Landroid/net/thread/ThreadNetworkSpecifier;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 99
    return v1

    .line 102
    :cond_6
    move-object v0, p1

    check-cast v0, Landroid/net/thread/ThreadNetworkSpecifier;

    .line 103
    .local v0, "otherSpecifier":Landroid/net/thread/ThreadNetworkSpecifier;
    iget-object v2, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    if-nez v2, :cond_f

    .line 104
    const/4 v1, 0x1

    return v1

    .line 105
    :cond_f
    iget-object v2, v0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    if-nez v2, :cond_14

    .line 106
    return v1

    .line 108
    :cond_14
    iget-object v1, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    .line 109
    invoke-virtual {v1}, Landroid/net/thread/ActiveOperationalDataset;->getNetworkKey()[B

    move-result-object v1

    iget-object v2, v0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    invoke-virtual {v2}, Landroid/net/thread/ActiveOperationalDataset;->getNetworkKey()[B

    move-result-object v2

    .line 108
    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1
.end method

.method public whitelist describeContents()I
    .registers 2

    .line 178
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "other"    # Ljava/lang/Object;

    .line 149
    instance-of v0, p1, Landroid/net/thread/ThreadNetworkSpecifier;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 150
    return v1

    .line 151
    :cond_6
    const/4 v0, 0x1

    if-ne p0, p1, :cond_a

    .line 152
    return v0

    .line 155
    :cond_a
    move-object v2, p1

    check-cast v2, Landroid/net/thread/ThreadNetworkSpecifier;

    .line 157
    .local v2, "otherSpecifier":Landroid/net/thread/ThreadNetworkSpecifier;
    iget-object v3, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    iget-object v4, v2, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    iget-boolean v3, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    iget-boolean v4, v2, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    if-ne v3, v4, :cond_1e

    move v1, v0

    :cond_1e
    return v1
.end method

.method public whitelist getActiveOperationalDataset()Landroid/net/thread/ActiveOperationalDataset;
    .registers 2

    .line 68
    iget-object v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    return-object v0
.end method

.method public whitelist getApplicableRedactions()J
    .registers 3

    .line 144
    const-wide/16 v0, 0x9

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 164
    iget-object v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    iget-boolean v1, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist redact(J)Landroid/net/NetworkSpecifier;
    .registers 10
    .param p1, "redactions"    # J

    .line 115
    iget-object v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    if-nez v0, :cond_e

    .line 116
    new-instance v0, Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    invoke-direct {v0, p0}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;-><init>(Landroid/net/thread/ThreadNetworkSpecifier;)V

    invoke-virtual {v0}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->build()Landroid/net/thread/ThreadNetworkSpecifier;

    move-result-object v0

    return-object v0

    .line 119
    :cond_e
    new-instance v0, Landroid/net/thread/ActiveOperationalDataset$Builder;

    iget-object v1, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    invoke-direct {v0, v1}, Landroid/net/thread/ActiveOperationalDataset$Builder;-><init>(Landroid/net/thread/ActiveOperationalDataset;)V

    .line 120
    .local v0, "redactedDatasetBuilder":Landroid/net/thread/ActiveOperationalDataset$Builder;
    const-wide/16 v1, 0x8

    and-long/2addr v1, p1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const-wide/16 v5, 0x1

    if-nez v1, :cond_26

    and-long v1, p1, v5

    cmp-long v1, v1, v3

    if-eqz v1, :cond_3a

    .line 122
    :cond_26
    const/16 v1, 0x10

    new-array v2, v1, [B

    invoke-virtual {v0, v2}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setNetworkKey([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    .line 123
    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setPskc([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    .line 124
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v0, v1}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setUnknownTlvs(Landroid/util/SparseArray;)Landroid/net/thread/ActiveOperationalDataset$Builder;

    .line 127
    :cond_3a
    and-long v1, p1, v5

    cmp-long v1, v1, v3

    if-eqz v1, :cond_58

    .line 128
    const/16 v1, 0x8

    new-array v2, v1, [B

    invoke-virtual {v0, v2}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setExtendedPanId([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    .line 129
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setPanId(I)Landroid/net/thread/ActiveOperationalDataset$Builder;

    .line 130
    const-string v2, "UNKNOWN"

    invoke-virtual {v0, v2}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setNetworkName(Ljava/lang/String;)Landroid/net/thread/ActiveOperationalDataset$Builder;

    .line 131
    new-array v1, v1, [B

    fill-array-data v1, :array_70

    invoke-virtual {v0, v1}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setMeshLocalPrefix([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    .line 135
    :cond_58
    new-instance v1, Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    invoke-direct {v1}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;-><init>()V

    .line 136
    invoke-virtual {v0}, Landroid/net/thread/ActiveOperationalDataset$Builder;->build()Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->setActiveOperationalDataset(Landroid/net/thread/ActiveOperationalDataset;)Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    move-result-object v1

    iget-boolean v2, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    .line 137
    invoke-virtual {v1, v2}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->setShouldCreatePartitionIfNotFound(Z)Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    move-result-object v1

    .line 138
    invoke-virtual {v1}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->build()Landroid/net/thread/ThreadNetworkSpecifier;

    move-result-object v1

    .line 135
    return-object v1

    :array_70
    .array-data 1
        -0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public whitelist shouldCreatePartitionIfNotFound()Z
    .registers 2

    .line 84
    iget-boolean v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ThreadNetworkSpecifier{activeDataset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", shouldCreatePartitionIfNotFound="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 183
    iget-object v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 184
    iget-boolean v0, p0, Landroid/net/thread/ThreadNetworkSpecifier;->mShouldCreatePartitionIfNotFound:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 185
    return-void
.end method
