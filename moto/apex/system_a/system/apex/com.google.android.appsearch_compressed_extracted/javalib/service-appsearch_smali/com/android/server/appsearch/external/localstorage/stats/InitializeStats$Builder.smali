.class public final Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mHasReset:Z

.field public mNativeDocumentStoreDataStatus:I

.field public mNativeDocumentStoreRecoveryCause:I

.field public mNativeDocumentStoreRecoveryLatencyMillis:I

.field public mNativeEmbeddingIndexRestorationCause:I

.field public mNativeIndexRestorationCause:I

.field public mNativeIndexRestorationLatencyMillis:I

.field public mNativeInitializeIcuDataStatusCode:I

.field public mNativeIntegerIndexRestorationCause:I

.field public mNativeLatencyMillis:I

.field public mNativeNumDocuments:I

.field public mNativeNumFailedReindexedDocuments:I

.field public mNativeNumPreviousInitFailures:I

.field public mNativeNumSchemaTypes:I

.field public mNativeQualifiedIdJoinIndexRestorationCause:I

.field public mNativeSchemaStoreRecoveryCause:I

.field public mNativeSchemaStoreRecoveryLatencyMillis:I

.field public mPrepareSchemaAndNamespacesLatencyMillis:I

.field public mPrepareVisibilityStoreLatencyMillis:I

.field public mResetStatusCode:I

.field public mStatusCode:I

.field public mTotalLatencyMillis:I


# virtual methods
.method public final build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
