.class public final Lcom/android/server/appsearch/icing/proto/SearchSpecProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

.field public static final DOCUMENT_URI_FILTERS_FIELD_NUMBER:I = 0xe

.field public static final EMBEDDING_QUERY_METRIC_TYPE_FIELD_NUMBER:I = 0xc

.field public static final EMBEDDING_QUERY_VECTORS_FIELD_NUMBER:I = 0xb

.field public static final ENABLED_FEATURES_FIELD_NUMBER:I = 0x8

.field public static final JAVA_TO_NATIVE_START_TIMESTAMP_MS_FIELD_NUMBER:I = 0x5

.field public static final JOIN_SPEC_FIELD_NUMBER:I = 0x7

.field public static final NAMESPACE_FILTERS_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final QUERY_FIELD_NUMBER:I = 0x1

.field public static final QUERY_PARAMETER_STRINGS_FIELD_NUMBER:I = 0xd

.field public static final SCHEMA_TYPE_FILTERS_FIELD_NUMBER:I = 0x4

.field public static final TERM_MATCH_TYPE_FIELD_NUMBER:I = 0x2

.field public static final TYPE_PROPERTY_FILTERS_FIELD_NUMBER:I = 0xa

.field public static final USE_READ_ONLY_SEARCH_FIELD_NUMBER:I = 0x9


# instance fields
.field private bitField0_:I

.field private documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private embeddingQueryMetricType_:I

.field private embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private enabledFeatures_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private javaToNativeStartTimestampMs_:J

.field private joinSpec_:Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

.field private namespaceFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private queryParameterStrings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private query_:Ljava/lang/String;

.field private schemaTypeFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private termMatchType_:I

.field private typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private useReadOnlySearch_:Z


# direct methods
.method public static -$$Nest$maddAllEnabledFeatures(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->enabledFeatures_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_10

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->enabledFeatures_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->enabledFeatures_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static -$$Nest$maddAllNamespaceFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->namespaceFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_10

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->namespaceFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->namespaceFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static -$$Nest$maddAllQueryParameterStrings(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->queryParameterStrings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_10

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->queryParameterStrings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->queryParameterStrings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static -$$Nest$maddAllSchemaTypeFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->schemaTypeFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_10

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->schemaTypeFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->schemaTypeFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static -$$Nest$maddDocumentUriFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$maddEmbeddingQueryVectors(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$maddTypePropertyFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEmbeddingQueryMetricType(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->setEmbeddingQueryMetricType(Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetJoinSpec(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/JoinSpecProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->setJoinSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetQuery(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->setQuery(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetTermMatchType(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->setTermMatchType(Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetUseReadOnlySearch(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->setUseReadOnlySearch(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->query_:Ljava/lang/String;

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->namespaceFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->schemaTypeFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->enabledFeatures_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    iput-boolean v1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->useReadOnlySearch_:Z

    .line 20
    .line 21
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 22
    .line 23
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 24
    .line 25
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->queryParameterStrings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 26
    .line 27
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SearchSpecProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/SearchSpecProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setEmbeddingQueryMetricType(Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryMetricType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x20

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setJavaToNativeStartTimestampMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->javaToNativeStartTimestampMs_:J

    .line 8
    .line 9
    return-void
.end method

.method private setJoinSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->joinSpec_:Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x8

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setQuery(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->query_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setTermMatchType(Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->termMatchType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x2

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setUseReadOnlySearch(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->useReadOnlySearch_:Z

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 23

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_77

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq v0, v1, :cond_44

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_3e

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_36

    .line 15
    .line 16
    const/4 v1, 0x5

    .line 17
    if-eq v0, v1, :cond_33

    .line 18
    .line 19
    const/4 v1, 0x6

    .line 20
    if-ne v0, v1, :cond_31

    .line 21
    .line 22
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    goto :goto_2e

    .line 45
    :cond_2c
    :goto_2c
    monitor-exit v1

    .line 46
    return-object v0

    .line 47
    :goto_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_2a

    .line 48
    throw v0

    .line 49
    :cond_30
    return-object v0

    .line 50
    :cond_31
    const/4 v0, 0x0

    .line 51
    throw v0

    .line 52
    :cond_33
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 64
    .line 65
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_44
    const-string v2, "bitField0_"

    .line 70
    .line 71
    const-string v3, "query_"

    .line 72
    .line 73
    const-string v4, "termMatchType_"

    .line 74
    .line 75
    sget-object v5, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/TermMatchType$Code$CodeVerifier;

    .line 76
    .line 77
    const-string v6, "namespaceFilters_"

    .line 78
    .line 79
    const-string v7, "schemaTypeFilters_"

    .line 80
    .line 81
    const-string v8, "javaToNativeStartTimestampMs_"

    .line 82
    .line 83
    const-string v9, "joinSpec_"

    .line 84
    .line 85
    const-string v10, "enabledFeatures_"

    .line 86
    .line 87
    const-string v11, "useReadOnlySearch_"

    .line 88
    .line 89
    const-string v12, "typePropertyFilters_"

    .line 90
    .line 91
    const-class v13, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 92
    .line 93
    const-string v14, "embeddingQueryVectors_"

    .line 94
    .line 95
    const-class v15, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 96
    .line 97
    const-string v16, "embeddingQueryMetricType_"

    .line 98
    .line 99
    sget-object v17, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code$CodeVerifier;

    .line 100
    .line 101
    const-string v18, "queryParameterStrings_"

    .line 102
    .line 103
    const-string v19, "documentUriFilters_"

    .line 104
    .line 105
    const-class v20, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;

    .line 106
    .line 107
    filled-new-array/range {v2 .. v20}, [Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    const-string v1, "\u0001\r\u0000\u0001\u0001\u000e\r\u0000\u0007\u0000\u0001\u1008\u0000\u0002\u180c\u0001\u0003\u001a\u0004\u001a\u0005\u1002\u0002\u0007\u1009\u0003\u0008\u001a\t\u1007\u0004\n\u001b\u000b\u001b\u000c\u180c\u0005\r\u001a\u000e\u001b"

    .line 112
    .line 113
    sget-object v2, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 114
    .line 115
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    return-object v0

    .line 120
    :cond_77
    const/4 v0, 0x1

    .line 121
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    return-object v0
.end method

.method public getDocumentUriFiltersCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getDocumentUriFiltersList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getDocumentUriFiltersOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->documentUriFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getEmbeddingQueryMetricType()Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryMetricType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getEmbeddingQueryVectorsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getEmbeddingQueryVectorsList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getEmbeddingQueryVectorsOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->embeddingQueryVectors_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getEnabledFeaturesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->enabledFeatures_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getEnabledFeaturesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->enabledFeatures_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getJavaToNativeStartTimestampMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->javaToNativeStartTimestampMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getJoinSpec()Lcom/android/server/appsearch/icing/proto/JoinSpecProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->joinSpec_:Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getNamespaceFiltersCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->namespaceFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getNamespaceFiltersList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->namespaceFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getQuery()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->query_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getQueryParameterStringsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->queryParameterStrings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getQueryParameterStringsList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->queryParameterStrings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSchemaTypeFiltersCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->schemaTypeFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getSchemaTypeFiltersList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->schemaTypeFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getTermMatchType()Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->termMatchType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getTypePropertyFiltersCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getTypePropertyFiltersList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/TypePropertyMask;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getTypePropertyFiltersOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->typePropertyFilters_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getUseReadOnlySearch()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->useReadOnlySearch_:Z

    .line 2
    .line 3
    return p0
.end method

.method public hasEmbeddingQueryMetricType()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x20

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasJavaToNativeStartTimestampMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x4

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasJoinSpec()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x8

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasQuery()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method

.method public hasTermMatchType()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasUseReadOnlySearch()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x10

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method
