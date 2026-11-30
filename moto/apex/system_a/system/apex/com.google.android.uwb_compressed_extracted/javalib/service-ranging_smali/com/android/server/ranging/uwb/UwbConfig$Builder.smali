.class public Lcom/android/server/ranging/uwb/UwbConfig$Builder;
.super Ljava/lang/Object;
.source "UwbConfig.java"


# instance fields
.field private mDeviceRole:I

.field private mIsAoaNeeded:Z

.field private final mParameters:Landroid/ranging/uwb/UwbRangingParams;

.field private final mPeerAddresses:Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;

.field private mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDeviceRole(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mDeviceRole:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmParameters(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)Landroid/ranging/uwb/UwbRangingParams;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mPeerAddresses:Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)Landroid/ranging/SessionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public constructor <init>(Landroid/ranging/uwb/UwbRangingParams;)V
    .registers 3

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mPeerAddresses:Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;

    .line 197
    new-instance v0, Landroid/ranging/SessionConfig$Builder;

    invoke-direct {v0}, Landroid/ranging/SessionConfig$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/ranging/SessionConfig$Builder;->build()Landroid/ranging/SessionConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mSessionConfig:Landroid/ranging/SessionConfig;

    const/4 v0, 0x0

    .line 199
    iput v0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mDeviceRole:I

    .line 200
    iput-boolean v0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mIsAoaNeeded:Z

    .line 203
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/uwb/UwbConfig;
    .registers 3

    .line 207
    new-instance v0, Lcom/android/server/ranging/uwb/UwbConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/uwb/UwbConfig;-><init>(Lcom/android/server/ranging/uwb/UwbConfig$Builder;Lcom/android/server/ranging/uwb/UwbConfig-IA;)V

    return-object v0
.end method

.method public setDeviceRole(I)Lcom/android/server/ranging/uwb/UwbConfig$Builder;
    .registers 2

    .line 218
    iput p1, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mDeviceRole:I

    return-object p0
.end method

.method public setPeerAddresses(Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;)Lcom/android/server/ranging/uwb/UwbConfig$Builder;
    .registers 3

    .line 213
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mPeerAddresses:Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionConfig(Landroid/ranging/SessionConfig;)Lcom/android/server/ranging/uwb/UwbConfig$Builder;
    .registers 2

    .line 223
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method
