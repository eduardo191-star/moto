.class public final Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mDatabase:Ljava/lang/String;

.field public mEmbeddingIndexLatencyMillis:I

.field public mGenerateDocumentProtoLatencyMillis:I

.field public mMetadataTermIndexLatencyMillis:I

.field public mNativeDocumentSizeBytes:I

.field public mNativeDocumentStoreLatencyMillis:I

.field public mNativeIndexLatencyMillis:I

.field public mNativeIndexMergeLatencyMillis:I

.field public mNativeIntegerIndexLatencyMillis:I

.field public mNativeLatencyMillis:I

.field public mNativeLiteIndexSortLatencyMillis:I

.field public mNativeNumTokensIndexed:I

.field public mNativeQualifiedIdJoinIndexLatencyMillis:I

.field public mNativeTermIndexLatencyMillis:I

.field public final mPackageName:Ljava/lang/String;

.field public mRewriteDocumentTypesLatencyMillis:I

.field public mStatusCode:I

.field public mTotalLatencyMillis:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mPackageName:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    iput-object p2, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mDatabase:Ljava/lang/String;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
