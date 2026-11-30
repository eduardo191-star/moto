.class public final Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mBlobStorePersistLatencyMillis:I

.field public mDocumentLogChecksumUpdateLatencyMillis:I

.field public mDocumentLogDataSyncLatencyMillis:I

.field public mDocumentStoreChecksumUpdateLatencyMillis:I

.field public mDocumentStoreComponentsPersistLatencyMillis:I

.field public mDocumentStoreTotalPersistLatencyMillis:I

.field public mEmbeddingIndexPersistLatencyMillis:I

.field public mIndexPersistLatencyMillis:I

.field public mIntegerIndexPersistLatencyMillis:I

.field public mNativeLatencyMillis:I

.field public mPackageName:Ljava/lang/String;

.field public mPersistType:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

.field public mQualifiedIdJoinIndexPersistLatencyMillis:I

.field public mSchemaStorePersistLatencyMillis:I

.field public mStatusCode:I

.field public mTotalLatencyMillis:I

.field public mTriggerCallType:I


# virtual methods
.method public final build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
