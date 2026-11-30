.class public Lcom/android/ranging/uwb/backend/internal/RangingControlee;
.super Lcom/android/ranging/uwb/backend/internal/RangingDevice;
.source "RangingControlee.java"


# direct methods
.method constructor <init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V
    .registers 5

    .line 37
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;-><init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V

    return-void
.end method


# virtual methods
.method protected getOpenSessionParams()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 4

    .line 42
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    const/4 v2, 0x0

    .line 43
    invoke-static {v2, v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createOpenSessionParams(ILcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/RangingParameters;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0
.end method

.method protected hashSessionId(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)I
    .registers 3

    .line 50
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    .line 51
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->calculateHashedSessionId(Lcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)I

    move-result p0

    return p0
.end method
