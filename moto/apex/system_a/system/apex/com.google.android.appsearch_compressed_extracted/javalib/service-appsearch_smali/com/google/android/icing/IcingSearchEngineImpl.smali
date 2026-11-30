.class public Lcom/google/android/icing/IcingSearchEngineImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private closed:Z

.field private nativePointer:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-string v0, "icing_anywhere"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>([B)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/google/android/icing/IcingSearchEngineImpl;->closed:Z

    .line 6
    .line 7
    invoke-static {p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeCreate([B)J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    iput-wide v0, p0, Lcom/google/android/icing/IcingSearchEngineImpl;->nativePointer:J

    .line 12
    .line 13
    const-wide/16 p0, 0x0

    .line 14
    .line 15
    cmp-long p0, v0, p0

    .line 16
    .line 17
    if-eqz p0, :cond_13

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    const-string p0, "IcingSearchEngineImpl"

    .line 21
    .line 22
    const-string p1, "Failed to create IcingSearchEngineImpl."

    .line 23
    .line 24
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 28
    .line 29
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw p0
.end method

.method private static native nativeBatchGet(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeBatchPut(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeClearAndDestroy(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeCommitBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeCreate([B)J
.end method

.method private static native nativeDelete(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;Ljava/lang/String;)[B
.end method

.method private static native nativeDeleteByNamespace(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;)[B
.end method

.method private static native nativeDeleteByQuery(Lcom/google/android/icing/IcingSearchEngineImpl;[BZ)[B
.end method

.method private static native nativeDeleteBySchemaType(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;)[B
.end method

.method private static native nativeDestroy(Lcom/google/android/icing/IcingSearchEngineImpl;)V
.end method

.method private static native nativeGet(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;Ljava/lang/String;[B)[B
.end method

.method private static native nativeGetAllBlobInfos(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeGetAllNamespaces(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeGetDebugInfo(Lcom/google/android/icing/IcingSearchEngineImpl;I)[B
.end method

.method private static native nativeGetLoggingTag()Ljava/lang/String;
.end method

.method private static native nativeGetNextPage(Lcom/google/android/icing/IcingSearchEngineImpl;JJ)[B
.end method

.method private static native nativeGetNextPageWithRequestProto(Lcom/google/android/icing/IcingSearchEngineImpl;[BJ)[B
.end method

.method private static native nativeGetOptimizeInfo(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeGetSchema(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeGetSchemaForDatabase(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;)[B
.end method

.method private static native nativeGetSchemaType(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;)[B
.end method

.method private static native nativeGetStorageInfo(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeHandleExpiredDocuments(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeInitialize(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeInvalidateNextPageToken(Lcom/google/android/icing/IcingSearchEngineImpl;J)V
.end method

.method private static native nativeOpenReadBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeOpenWriteBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeOptimize(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativePersistToDisk(Lcom/google/android/icing/IcingSearchEngineImpl;I)[B
.end method

.method private static native nativePut(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativePutBlobInfos(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeRemoveBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeReportUsage(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeReset(Lcom/google/android/icing/IcingSearchEngineImpl;)[B
.end method

.method private static native nativeSearch(Lcom/google/android/icing/IcingSearchEngineImpl;[B[B[BJ)[B
.end method

.method private static native nativeSearchSuggestions(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeSetLoggingLevel(SS)Z
.end method

.method private static native nativeSetSchema(Lcom/google/android/icing/IcingSearchEngineImpl;[BZ)[B
.end method

.method private static native nativeSetSchemaWithRequestProto(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B
.end method

.method private static native nativeShouldLog(SS)Z
.end method

.method private throwIfClosed()V
    .registers 2

    .line 1
    iget-boolean p0, p0, Lcom/google/android/icing/IcingSearchEngineImpl;->closed:Z

    .line 2
    .line 3
    if-nez p0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 7
    .line 8
    const-string v0, "Trying to use a closed IcingSearchEngineImpl instance."

    .line 9
    .line 10
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw p0
.end method


# virtual methods
.method public final batchGet([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeBatchGet(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final batchPut([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeBatchPut(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final clearAndDestroy()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeClearAndDestroy(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final close()V
    .registers 5

    .line 1
    iget-boolean v0, p0, Lcom/google/android/icing/IcingSearchEngineImpl;->closed:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    iget-wide v0, p0, Lcom/google/android/icing/IcingSearchEngineImpl;->nativePointer:J

    .line 7
    .line 8
    const-wide/16 v2, 0x0

    .line 9
    .line 10
    cmp-long v0, v0, v2

    .line 11
    .line 12
    if-eqz v0, :cond_10

    .line 13
    .line 14
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeDestroy(Lcom/google/android/icing/IcingSearchEngineImpl;)V

    .line 15
    .line 16
    .line 17
    :cond_10
    iput-wide v2, p0, Lcom/google/android/icing/IcingSearchEngineImpl;->nativePointer:J

    .line 18
    .line 19
    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/google/android/icing/IcingSearchEngineImpl;->closed:Z

    .line 21
    .line 22
    return-void
.end method

.method public final commitBlob([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeCommitBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final delete(Ljava/lang/String;Ljava/lang/String;)[B
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeDelete(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;Ljava/lang/String;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final deleteByQuery([BZ)[B
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeDeleteByQuery(Lcom/google/android/icing/IcingSearchEngineImpl;[BZ)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final get(Ljava/lang/String;Ljava/lang/String;[B)[B
    .registers 4

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1, p2, p3}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGet(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;Ljava/lang/String;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final getAllBlobInfos()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetAllBlobInfos(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final getAllNamespaces()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetAllNamespaces(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final getDebugInfo(I)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetDebugInfo(Lcom/google/android/icing/IcingSearchEngineImpl;I)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final getNextPage(J)[B
    .registers 5

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    invoke-static {p0, p1, p2, v0, v1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetNextPage(Lcom/google/android/icing/IcingSearchEngineImpl;JJ)[B

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public final getNextPageWithRequestProto([B)[B
    .registers 4

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    invoke-static {p0, p1, v0, v1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetNextPageWithRequestProto(Lcom/google/android/icing/IcingSearchEngineImpl;[BJ)[B

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public final getOptimizeInfo()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetOptimizeInfo(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final getSchema()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetSchema(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final getSchemaForDatabase(Ljava/lang/String;)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetSchemaForDatabase(Lcom/google/android/icing/IcingSearchEngineImpl;Ljava/lang/String;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final getStorageInfo()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeGetStorageInfo(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final initialize()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeInitialize(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final invalidateNextPageToken(J)V
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeInvalidateNextPageToken(Lcom/google/android/icing/IcingSearchEngineImpl;J)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final openReadBlob([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeOpenReadBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final openWriteBlob([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeOpenWriteBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final optimize()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeOptimize(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final persistToDisk(I)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativePersistToDisk(Lcom/google/android/icing/IcingSearchEngineImpl;I)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final put([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativePut(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final putBlobInfos([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativePutBlobInfos(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final removeBlob([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeRemoveBlob(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final reportUsage([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeReportUsage(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final reset()[B
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeReset(Lcom/google/android/icing/IcingSearchEngineImpl;)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final search([B[B[B)[B
    .registers 10

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 5
    .line 6
    .line 7
    move-result-wide v4

    .line 8
    move-object v0, p0

    .line 9
    move-object v1, p1

    .line 10
    move-object v2, p2

    .line 11
    move-object v3, p3

    .line 12
    invoke-static/range {v0 .. v5}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeSearch(Lcom/google/android/icing/IcingSearchEngineImpl;[B[B[BJ)[B

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final searchSuggestions([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeSearchSuggestions(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final setSchema([BZ)[B
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeSetSchema(Lcom/google/android/icing/IcingSearchEngineImpl;[BZ)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final setSchemaWithRequestProto([B)[B
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->throwIfClosed()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->nativeSetSchemaWithRequestProto(Lcom/google/android/icing/IcingSearchEngineImpl;[B)[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method
