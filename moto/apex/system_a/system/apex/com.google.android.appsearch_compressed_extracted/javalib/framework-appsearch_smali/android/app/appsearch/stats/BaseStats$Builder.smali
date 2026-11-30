.class public Landroid/app/appsearch/stats/BaseStats$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/stats/BaseStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<BuilderType:",
        "Landroid/app/appsearch/stats/BaseStats$Builder;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final blacklist mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TBuilderType;"
        }
    .end annotation
.end field

.field blacklist mEnabledFeatures:J

.field blacklist mGetVmLatencyMillis:I

.field blacklist mJavaLockAcquisitionLatencyMillis:I

.field blacklist mLastBlockingOperation:I

.field blacklist mLastBlockingOperationLatencyMillis:I

.field blacklist mNumIcingCalls:I

.field blacklist mUnblockedAppSearchLatencyMillis:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mJavaLockAcquisitionLatencyMillis:I

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    iput v1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperation:I

    .line 9
    .line 10
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperationLatencyMillis:I

    .line 11
    .line 12
    iput v1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mGetVmLatencyMillis:I

    .line 13
    .line 14
    iput v1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mNumIcingCalls:I

    .line 15
    .line 16
    iput-object p0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 17
    .line 18
    return-void
.end method

.method private blacklist modifyEnabledFeature(IZ)V
    .registers 7

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mEnabledFeatures:J

    .line 2
    .line 3
    const-wide/16 v2, 0x1

    .line 4
    .line 5
    if-eqz p2, :cond_c

    .line 6
    .line 7
    shl-long p1, v2, p1

    .line 8
    .line 9
    or-long/2addr p1, v0

    .line 10
    iput-wide p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mEnabledFeatures:J

    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    shl-long p1, v2, p1

    .line 14
    .line 15
    not-long p1, p1

    .line 16
    and-long/2addr p1, v0

    .line 17
    iput-wide p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mEnabledFeatures:J

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public blacklist addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TBuilderType;"
        }
    .end annotation

    .line 1
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mGetVmLatencyMillis:I

    .line 2
    .line 3
    add-int/2addr v0, p1

    .line 4
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mGetVmLatencyMillis:I

    .line 5
    .line 6
    iget p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mNumIcingCalls:I

    .line 7
    .line 8
    add-int/lit8 p1, p1, 0x1

    .line 9
    .line 10
    iput p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mNumIcingCalls:I

    .line 11
    .line 12
    iget-object p0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 13
    .line 14
    return-object p0
.end method

.method public blacklist build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    new-instance v0, Landroid/app/appsearch/stats/BaseStats;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public blacklist setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TBuilderType;"
        }
    .end annotation

    .line 1
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mJavaLockAcquisitionLatencyMillis:I

    .line 2
    .line 3
    if-gez v0, :cond_6

    .line 4
    .line 5
    iput p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mJavaLockAcquisitionLatencyMillis:I

    .line 6
    .line 7
    :cond_6
    iget-object p0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 8
    .line 9
    return-object p0
.end method

.method public blacklist setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TBuilderType;"
        }
    .end annotation

    .line 1
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperation:I

    .line 2
    .line 3
    if-nez v0, :cond_6

    .line 4
    .line 5
    iput p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperation:I

    .line 6
    .line 7
    :cond_6
    iget-object p0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 8
    .line 9
    return-object p0
.end method

.method public blacklist setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TBuilderType;"
        }
    .end annotation

    .line 1
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperationLatencyMillis:I

    .line 2
    .line 3
    if-gez v0, :cond_6

    .line 4
    .line 5
    iput p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperationLatencyMillis:I

    .line 6
    .line 7
    :cond_6
    iget-object p0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 8
    .line 9
    return-object p0
.end method

.method public blacklist setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TBuilderType;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0, p1}, Landroid/app/appsearch/stats/BaseStats$Builder;->modifyEnabledFeature(IZ)V

    .line 3
    .line 4
    .line 5
    iget-object p0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 6
    .line 7
    return-object p0
.end method

.method public blacklist setUnblockedAppSearchLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TBuilderType;"
        }
    .end annotation

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mUnblockedAppSearchLatencyMillis:I

    .line 2
    .line 3
    iget-object p0, p0, Landroid/app/appsearch/stats/BaseStats$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 4
    .line 5
    return-object p0
.end method
