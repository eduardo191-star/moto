.class public Landroid/app/appsearch/stats/BaseStats;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/stats/BaseStats$Builder;,
        Landroid/app/appsearch/stats/BaseStats$CallType;
    }
.end annotation


# static fields
.field public static final blacklist CALL_TYPE_COMMIT_BLOB:I = 0x21

.field public static final blacklist CALL_TYPE_EXECUTE_APP_FUNCTION:I = 0x1f

.field public static final blacklist CALL_TYPE_FLUSH:I = 0xb

.field public static final blacklist CALL_TYPE_GET_DOCUMENT:I = 0x7

.field public static final blacklist CALL_TYPE_GET_DOCUMENTS:I = 0x4

.field public static final blacklist CALL_TYPE_GET_NAMESPACES:I = 0x13

.field public static final blacklist CALL_TYPE_GET_NEXT_PAGE:I = 0x14

.field public static final blacklist CALL_TYPE_GET_SCHEMA:I = 0x12

.field public static final blacklist CALL_TYPE_GET_STORAGE_INFO:I = 0x1b

.field public static final blacklist CALL_TYPE_GLOBAL_GET_DOCUMENT_BY_ID:I = 0xf

.field public static final blacklist CALL_TYPE_GLOBAL_GET_NEXT_PAGE:I = 0x1e

.field public static final blacklist CALL_TYPE_GLOBAL_GET_SCHEMA:I = 0x11

.field public static final blacklist CALL_TYPE_GLOBAL_OPEN_READ_BLOB:I = 0x23

.field public static final blacklist CALL_TYPE_GLOBAL_SEARCH:I = 0xc

.field public static final blacklist CALL_TYPE_INITIALIZE:I = 0x1

.field public static final blacklist CALL_TYPE_INVALIDATE_NEXT_PAGE_TOKEN:I = 0x15

.field public static final blacklist CALL_TYPE_MANUALLY_SCHEDULE_FLUSH:I = 0x2e

.field public static final blacklist CALL_TYPE_OPEN_READ_BLOB:I = 0x22

.field public static final blacklist CALL_TYPE_OPEN_WRITE_BLOB:I = 0x20

.field public static final blacklist CALL_TYPE_OPTIMIZE:I = 0xa

.field public static final blacklist CALL_TYPE_PUT_DOCUMENT:I = 0x6

.field public static final blacklist CALL_TYPE_PUT_DOCUMENTS:I = 0x3

.field public static final blacklist CALL_TYPE_PUT_DOCUMENTS_FROM_FILE:I = 0x17

.field public static final blacklist CALL_TYPE_REGISTER_OBSERVER_CALLBACK:I = 0x1c

.field public static final blacklist CALL_TYPE_REMOVE_BLOB:I = 0x24

.field public static final blacklist CALL_TYPE_REMOVE_DOCUMENTS_BY_ID:I = 0x5

.field public static final blacklist CALL_TYPE_REMOVE_DOCUMENTS_BY_SEARCH:I = 0xd

.field public static final blacklist CALL_TYPE_REMOVE_DOCUMENT_BY_ID:I = 0x8

.field public static final blacklist CALL_TYPE_REMOVE_DOCUMENT_BY_SEARCH:I = 0xe

.field public static final blacklist CALL_TYPE_REPORT_SYSTEM_USAGE:I = 0x19

.field public static final blacklist CALL_TYPE_REPORT_USAGE:I = 0x1a

.field public static final blacklist CALL_TYPE_SCHEMA_MIGRATION:I = 0x10

.field public static final blacklist CALL_TYPE_SEARCH:I = 0x9

.field public static final blacklist CALL_TYPE_SEARCH_SUGGESTION:I = 0x18

.field public static final blacklist CALL_TYPE_SET_BLOB_VISIBILITY:I = 0x25

.field public static final blacklist CALL_TYPE_SET_SCHEMA:I = 0x2

.field public static final blacklist CALL_TYPE_STRING_COMMIT_BLOB:Ljava/lang/String; = "commitBlob"

.field public static final blacklist CALL_TYPE_STRING_EXECUTE_APP_FUNCTION:Ljava/lang/String; = "executeAppFunction"

.field public static final blacklist CALL_TYPE_STRING_FLUSH:Ljava/lang/String; = "flush"

.field public static final blacklist CALL_TYPE_STRING_GET_DOCUMENTS:Ljava/lang/String; = "localGetDocuments"

.field public static final blacklist CALL_TYPE_STRING_GET_NAMESPACES:Ljava/lang/String; = "localGetNamespaces"

.field public static final blacklist CALL_TYPE_STRING_GET_NEXT_PAGE:Ljava/lang/String; = "localGetNextPage"

.field public static final blacklist CALL_TYPE_STRING_GET_SCHEMA:Ljava/lang/String; = "localGetSchema"

.field public static final blacklist CALL_TYPE_STRING_GET_STORAGE_INFO:Ljava/lang/String; = "localGetStorageInfo"

.field public static final blacklist CALL_TYPE_STRING_GLOBAL_GET_DOCUMENT_BY_ID:Ljava/lang/String; = "globalGetDocuments"

.field public static final blacklist CALL_TYPE_STRING_GLOBAL_GET_NEXT_PAGE:Ljava/lang/String; = "globalGetNextPage"

.field public static final blacklist CALL_TYPE_STRING_GLOBAL_GET_SCHEMA:Ljava/lang/String; = "globalGetSchema"

.field public static final blacklist CALL_TYPE_STRING_GLOBAL_OPEN_READ_BLOB:Ljava/lang/String; = "globalOpenReadBlob"

.field public static final blacklist CALL_TYPE_STRING_GLOBAL_SEARCH:Ljava/lang/String; = "globalSearch"

.field public static final blacklist CALL_TYPE_STRING_INITIALIZE:Ljava/lang/String; = "initialize"

.field public static final blacklist CALL_TYPE_STRING_INVALIDATE_NEXT_PAGE_TOKEN:Ljava/lang/String; = "invalidateNextPageToken"

.field public static final blacklist CALL_TYPE_STRING_OPEN_READ_BLOB:Ljava/lang/String; = "openReadBlob"

.field public static final blacklist CALL_TYPE_STRING_OPEN_WRITE_BLOB:Ljava/lang/String; = "openWriteBlob"

.field public static final blacklist CALL_TYPE_STRING_PUT_DOCUMENTS:Ljava/lang/String; = "localPutDocuments"

.field public static final blacklist CALL_TYPE_STRING_PUT_DOCUMENTS_FROM_FILE:Ljava/lang/String; = "localPutDocumentsFromFile"

.field public static final blacklist CALL_TYPE_STRING_REGISTER_OBSERVER_CALLBACK:Ljava/lang/String; = "globalRegisterObserverCallback"

.field public static final blacklist CALL_TYPE_STRING_REMOVE_BLOB:Ljava/lang/String; = "removeBlob"

.field public static final blacklist CALL_TYPE_STRING_REMOVE_DOCUMENTS_BY_ID:Ljava/lang/String; = "localRemoveByDocumentId"

.field public static final blacklist CALL_TYPE_STRING_REMOVE_DOCUMENTS_BY_SEARCH:Ljava/lang/String; = "localRemoveBySearch"

.field public static final blacklist CALL_TYPE_STRING_REPORT_SYSTEM_USAGE:Ljava/lang/String; = "globalReportUsage"

.field public static final blacklist CALL_TYPE_STRING_REPORT_USAGE:Ljava/lang/String; = "localReportUsage"

.field public static final blacklist CALL_TYPE_STRING_SEARCH:Ljava/lang/String; = "localSearch"

.field public static final blacklist CALL_TYPE_STRING_SEARCH_SUGGESTION:Ljava/lang/String; = "localSearchSuggestion"

.field public static final blacklist CALL_TYPE_STRING_SET_BLOB_VISIBILITY:Ljava/lang/String; = "setBlobVisibility"

.field public static final blacklist CALL_TYPE_STRING_SET_SCHEMA:Ljava/lang/String; = "localSetSchema"

.field public static final blacklist CALL_TYPE_STRING_UNREGISTER_OBSERVER_CALLBACK:Ljava/lang/String; = "globalUnregisterObserverCallback"

.field public static final blacklist CALL_TYPE_STRING_WRITE_SEARCH_RESULTS_TO_FILE:Ljava/lang/String; = "localWriteSearchResultsToFile"

.field public static final blacklist CALL_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist CALL_TYPE_UNREGISTER_OBSERVER_CALLBACK:I = 0x1d

.field public static final blacklist CALL_TYPE_WRITE_SEARCH_RESULTS_TO_FILE:I = 0x16

.field public static final blacklist INTERNAL_CALL_TYPE_APPS_INDEXER:I = 0x2f

.field public static final blacklist INTERNAL_CALL_TYPE_APP_OPEN_EVENT_INDEXER:I = 0x26

.field public static final blacklist INTERNAL_CALL_TYPE_CLOSE:I = 0x29

.field public static final blacklist INTERNAL_CALL_TYPE_HANDLE_PACKAGE_REMOVED:I = 0x2c

.field public static final blacklist INTERNAL_CALL_TYPE_ISOLATED_STORAGE_DATA_MIGRATION:I = 0x27

.field public static final blacklist INTERNAL_CALL_TYPE_ON_USER_UNLOCKING:I = 0x2b

.field public static final blacklist INTERNAL_CALL_TYPE_PERSIST_TO_DISK_JOB:I = 0x2a

.field public static final blacklist INTERNAL_CALL_TYPE_PRUNE_PACKAGE_DATA:I = 0x28

.field public static final blacklist INTERNAL_CALL_TYPE_SCHEDULED_FLUSH:I = 0x2d

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_APPS_INDEXER:Ljava/lang/String; = "appsIndexer"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_APP_OPEN_EVENT_INDEXER:Ljava/lang/String; = "appOpenEventIndexer"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_CLOSE:Ljava/lang/String; = "close"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_HANDLE_PACKAGE_REMOVED:Ljava/lang/String; = "handlePackageRemoved"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_ISOLATED_STORAGE_DATA_MIGRATION:Ljava/lang/String; = "isolatedStorageDataMigration"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_MANUALLY_SCHEDULE_FLUSH:Ljava/lang/String; = "manuallyScheduleFlush"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_ON_USER_UNLOCKING:Ljava/lang/String; = "onUserUnlocking"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_PERSIST_TO_DISK_JOB:Ljava/lang/String; = "persistToDiskJob"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_PRUNE_PACKAGE_DATA:Ljava/lang/String; = "prunePackageData"

.field public static final blacklist INTERNAL_CALL_TYPE_STRING_SCHEDULED_FLUSH:Ljava/lang/String; = "scheduledFlush"

.field public static final blacklist LAUNCH_VM:I

.field public static final blacklist NO_FEATURES_ENABLED_BITMASK:J


# instance fields
.field private final blacklist mEnabledFeatures:J

.field private final blacklist mGetVmLatencyMillis:I

.field protected final blacklist mJavaLockAcquisitionLatencyMillis:I

.field private final blacklist mLastBlockingOperation:I

.field private final blacklist mLastBlockingOperationLatencyMillis:I

.field private final blacklist mNumIcingCalls:I

.field private final blacklist mUnblockedAppSearchLatencyMillis:I


# direct methods
.method protected constructor blacklist <init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/appsearch/stats/BaseStats$Builder<",
            "*>;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iget-wide v0, p1, Landroid/app/appsearch/stats/BaseStats$Builder;->mEnabledFeatures:J

    .line 8
    .line 9
    iput-wide v0, p0, Landroid/app/appsearch/stats/BaseStats;->mEnabledFeatures:J

    .line 10
    .line 11
    iget v0, p1, Landroid/app/appsearch/stats/BaseStats$Builder;->mJavaLockAcquisitionLatencyMillis:I

    .line 12
    .line 13
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats;->mJavaLockAcquisitionLatencyMillis:I

    .line 14
    .line 15
    iget v0, p1, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperation:I

    .line 16
    .line 17
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats;->mLastBlockingOperation:I

    .line 18
    .line 19
    iget v0, p1, Landroid/app/appsearch/stats/BaseStats$Builder;->mLastBlockingOperationLatencyMillis:I

    .line 20
    .line 21
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats;->mLastBlockingOperationLatencyMillis:I

    .line 22
    .line 23
    iget v0, p1, Landroid/app/appsearch/stats/BaseStats$Builder;->mGetVmLatencyMillis:I

    .line 24
    .line 25
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats;->mGetVmLatencyMillis:I

    .line 26
    .line 27
    iget v0, p1, Landroid/app/appsearch/stats/BaseStats$Builder;->mUnblockedAppSearchLatencyMillis:I

    .line 28
    .line 29
    iput v0, p0, Landroid/app/appsearch/stats/BaseStats;->mUnblockedAppSearchLatencyMillis:I

    .line 30
    .line 31
    iget p1, p1, Landroid/app/appsearch/stats/BaseStats$Builder;->mNumIcingCalls:I

    .line 32
    .line 33
    iput p1, p0, Landroid/app/appsearch/stats/BaseStats;->mNumIcingCalls:I

    .line 34
    .line 35
    return-void
.end method

.method public static blacklist areFeaturesOn(JLjava/util/List;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    if-ge v1, v2, :cond_1f

    .line 8
    .line 9
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    check-cast v2, Ljava/lang/Integer;

    .line 14
    .line 15
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const-wide/16 v3, 0x1

    .line 20
    .line 21
    shl-long v5, v3, v2

    .line 22
    .line 23
    and-long/2addr v5, p0

    .line 24
    cmp-long v2, v5, v3

    .line 25
    .line 26
    if-eqz v2, :cond_1c

    .line 27
    .line 28
    return v0

    .line 29
    :cond_1c
    add-int/lit8 v1, v1, 0x1

    .line 30
    .line 31
    goto :goto_2

    .line 32
    :cond_1f
    const/4 p0, 0x1

    .line 33
    return p0
.end method


# virtual methods
.method public blacklist getEnabledFeatures()J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/stats/BaseStats;->mEnabledFeatures:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public blacklist getGetVmLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/BaseStats;->mGetVmLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getJavaLockAcquisitionLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/BaseStats;->mJavaLockAcquisitionLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getLastBlockingOperation()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/BaseStats;->mLastBlockingOperation:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getLastBlockingOperationLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/BaseStats;->mLastBlockingOperationLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getNumIcingCalls()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/BaseStats;->mNumIcingCalls:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getUnblockedAppSearchLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/BaseStats;->mUnblockedAppSearchLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 10

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/stats/BaseStats;->mEnabledFeatures:J

    .line 2
    .line 3
    invoke-static {v0, v1}, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v2

    .line 7
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats;->mJavaLockAcquisitionLatencyMillis:I

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats;->mLastBlockingOperation:I

    .line 14
    .line 15
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats;->mLastBlockingOperationLatencyMillis:I

    .line 20
    .line 21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats;->mGetVmLatencyMillis:I

    .line 26
    .line 27
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    iget v0, p0, Landroid/app/appsearch/stats/BaseStats;->mUnblockedAppSearchLatencyMillis:I

    .line 32
    .line 33
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 34
    .line 35
    .line 36
    move-result-object v7

    .line 37
    iget p0, p0, Landroid/app/appsearch/stats/BaseStats;->mNumIcingCalls:I

    .line 38
    .line 39
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v8

    .line 43
    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    const-string v0, "  enabledFeatures=%s,\n  javaLockAcquisitionLatencyMillis=%d,\n  lastBlockingOperation=%d,\n  lastBlockingOperationLatencyMillis=%d,\n  getVmLatencyMillis=%d,\n  unblockedAppSearchLatencyMillis=%d,\n  numIcingCalls=%d\n"

    .line 48
    .line 49
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    return-object p0
.end method
