.class public interface abstract Lcom/google/android/icing/IcingSearchEngineInterface;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public abstract batchGet(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;
.end method

.method public abstract batchPut(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;)Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;
.end method

.method public abstract clearAndDestroy()Lcom/android/server/appsearch/icing/proto/ResetResultProto;
.end method

.method public abstract commitBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
.end method

.method public abstract delete(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/DeleteResultProto;
.end method

.method public abstract deleteByQuery(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Z)Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;
.end method

.method public abstract get(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/GetResultProto;
.end method

.method public abstract getAllBlobInfos()Lcom/android/server/appsearch/icing/proto/BlobProto;
.end method

.method public abstract getAllNamespaces()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;
.end method

.method public abstract getDebugInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;)Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;
.end method

.method public abstract getNextPage(J)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
.end method

.method public abstract getNextPage(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
.end method

.method public abstract getOptimizeInfo()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
.end method

.method public abstract getSchema()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
.end method

.method public abstract getSchemaForDatabase(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
.end method

.method public abstract getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;
.end method

.method public abstract initialize()Lcom/android/server/appsearch/icing/proto/InitializeResultProto;
.end method

.method public abstract invalidateNextPageToken(J)V
.end method

.method public abstract openReadBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
.end method

.method public abstract openWriteBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
.end method

.method public abstract optimize()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;
.end method

.method public abstract persistToDisk(Lcom/android/server/appsearch/icing/proto/PersistType$Code;)Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;
.end method

.method public abstract put(Lcom/android/server/appsearch/icing/proto/DocumentProto;)Lcom/android/server/appsearch/icing/proto/PutResultProto;
.end method

.method public abstract putBlobInfos(Lcom/android/server/appsearch/icing/proto/BlobProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
.end method

.method public abstract removeBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
.end method

.method public abstract reportUsage(Lcom/android/server/appsearch/icing/proto/UsageReport;)Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;
.end method

.method public abstract reset()Lcom/android/server/appsearch/icing/proto/ResetResultProto;
.end method

.method public abstract search(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
.end method

.method public abstract searchSuggestions(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;)Lcom/android/server/appsearch/icing/proto/SuggestionResponse;
.end method

.method public abstract setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
.end method

.method public abstract setSchemaWithRequestProto(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
.end method
