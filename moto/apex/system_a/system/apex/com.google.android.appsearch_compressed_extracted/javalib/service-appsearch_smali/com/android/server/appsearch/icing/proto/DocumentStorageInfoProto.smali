.class public final Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final CORPUS_MAPPER_SIZE_FIELD_NUMBER:I = 0xa

.field public static final CORPUS_SCORE_CACHE_SIZE_FIELD_NUMBER:I = 0xb

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

.field public static final DOCUMENT_ID_MAPPER_SIZE_FIELD_NUMBER:I = 0x7

.field public static final DOCUMENT_LOG_SIZE_FIELD_NUMBER:I = 0x5

.field public static final DOCUMENT_STORE_SIZE_FIELD_NUMBER:I = 0x4

.field public static final FILTER_CACHE_SIZE_FIELD_NUMBER:I = 0x9

.field public static final KEY_MAPPER_SIZE_FIELD_NUMBER:I = 0x6

.field public static final NAMESPACE_ID_MAPPER_SIZE_FIELD_NUMBER:I = 0xc

.field public static final NAMESPACE_STORAGE_INFO_FIELD_NUMBER:I = 0xe

.field public static final NUM_ALIVE_DOCUMENTS_FIELD_NUMBER:I = 0x1

.field public static final NUM_DELETED_DOCUMENTS_FIELD_NUMBER:I = 0x2

.field public static final NUM_EXPIRED_DOCUMENTS_FIELD_NUMBER:I = 0x3

.field public static final NUM_NAMESPACES_FIELD_NUMBER:I = 0xd

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SCORABLE_PROPERTY_CACHE_SIZE_FIELD_NUMBER:I = 0xf

.field public static final SCORE_CACHE_SIZE_FIELD_NUMBER:I = 0x8


# instance fields
.field private bitField0_:I

.field private corpusMapperSize_:J

.field private corpusScoreCacheSize_:J

.field private documentIdMapperSize_:J

.field private documentLogSize_:J

.field private documentStoreSize_:J

.field private filterCacheSize_:J

.field private keyMapperSize_:J

.field private namespaceIdMapperSize_:J

.field private namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private numAliveDocuments_:I

.field private numDeletedDocuments_:I

.field private numExpiredDocuments_:I

.field private numNamespaces_:I

.field private scorablePropertyCacheSize_:J

.field private scoreCacheSize_:J


# direct methods
.method public static bridge synthetic -$$Nest$msetCorpusMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setCorpusMapperSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetCorpusScoreCacheSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setCorpusScoreCacheSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDocumentIdMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setDocumentIdMapperSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDocumentLogSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setDocumentLogSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDocumentStoreSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setDocumentStoreSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetFilterCacheSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setFilterCacheSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetKeyMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setKeyMapperSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNamespaceIdMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setNamespaceIdMapperSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static -$$Nest$msetNamespaceStorageInfo(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;ILcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;)V
    .registers 5

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumAliveDocuments(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setNumAliveDocuments(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumDeletedDocuments(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setNumDeletedDocuments(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumExpiredDocuments(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setNumExpiredDocuments(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumNamespaces(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setNumNamespaces(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetScoreCacheSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->setScoreCacheSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setCorpusMapperSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->corpusMapperSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setCorpusScoreCacheSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->corpusScoreCacheSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentIdMapperSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->documentIdMapperSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentLogSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->documentLogSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentStoreSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->documentStoreSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setFilterCacheSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->filterCacheSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setKeyMapperSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->keyMapperSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setNamespaceIdMapperSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceIdMapperSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setNumAliveDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numAliveDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumDeletedDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numDeletedDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumExpiredDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numExpiredDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumNamespaces(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x2000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numNamespaces_:I

    .line 8
    .line 9
    return-void
.end method

.method private setScorablePropertyCacheSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x1000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->scorablePropertyCacheSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setScoreCacheSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->scoreCacheSize_:J

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 21

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_73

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 64
    .line 65
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_44
    const-string v2, "bitField0_"

    .line 70
    .line 71
    const-string v3, "numAliveDocuments_"

    .line 72
    .line 73
    const-string v4, "numDeletedDocuments_"

    .line 74
    .line 75
    const-string v5, "numExpiredDocuments_"

    .line 76
    .line 77
    const-string v6, "documentStoreSize_"

    .line 78
    .line 79
    const-string v7, "documentLogSize_"

    .line 80
    .line 81
    const-string v8, "keyMapperSize_"

    .line 82
    .line 83
    const-string v9, "documentIdMapperSize_"

    .line 84
    .line 85
    const-string v10, "scoreCacheSize_"

    .line 86
    .line 87
    const-string v11, "filterCacheSize_"

    .line 88
    .line 89
    const-string v12, "corpusMapperSize_"

    .line 90
    .line 91
    const-string v13, "corpusScoreCacheSize_"

    .line 92
    .line 93
    const-string v14, "namespaceIdMapperSize_"

    .line 94
    .line 95
    const-string v15, "numNamespaces_"

    .line 96
    .line 97
    const-string v16, "namespaceStorageInfo_"

    .line 98
    .line 99
    const-class v17, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 100
    .line 101
    const-string v18, "scorablePropertyCacheSize_"

    .line 102
    .line 103
    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    const-string v1, "\u0001\u000f\u0000\u0001\u0001\u000f\u000f\u0000\u0001\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1002\u0003\u0005\u1002\u0004\u0006\u1002\u0005\u0007\u1002\u0006\u0008\u1002\u0007\t\u1002\u0008\n\u1002\t\u000b\u1002\n\u000c\u1002\u000b\r\u1004\r\u000e\u001b\u000f\u1002\u000c"

    .line 108
    .line 109
    sget-object v2, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 110
    .line 111
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    return-object v0

    .line 116
    :cond_73
    const/4 v0, 0x1

    .line 117
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    return-object v0
.end method

.method public getCorpusMapperSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->corpusMapperSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getCorpusScoreCacheSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->corpusScoreCacheSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getDocumentIdMapperSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->documentIdMapperSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getDocumentLogSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->documentLogSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getDocumentStoreSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->documentStoreSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getFilterCacheSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->filterCacheSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getKeyMapperSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->keyMapperSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getNamespaceIdMapperSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceIdMapperSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getNamespaceStorageInfo(I)Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 8
    .line 9
    return-object p0
.end method

.method public getNamespaceStorageInfoCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getNamespaceStorageInfoList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNamespaceStorageInfoOrBuilderList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->namespaceStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNumAliveDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numAliveDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumDeletedDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numDeletedDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumExpiredDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numExpiredDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumNamespaces()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->numNamespaces_:I

    .line 2
    .line 3
    return p0
.end method

.method public getScorablePropertyCacheSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->scorablePropertyCacheSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getScoreCacheSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->scoreCacheSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public hasCorpusMapperSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x200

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

.method public hasCorpusScoreCacheSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x400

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

.method public hasDocumentIdMapperSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x40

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

.method public hasDocumentLogSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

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

.method public hasDocumentStoreSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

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

.method public hasFilterCacheSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x100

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

.method public hasKeyMapperSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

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

.method public hasNamespaceIdMapperSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x800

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

.method public hasNumAliveDocuments()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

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

.method public hasNumDeletedDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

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

.method public hasNumExpiredDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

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

.method public hasNumNamespaces()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x2000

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

.method public hasScorablePropertyCacheSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x1000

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

.method public hasScoreCacheSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x80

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
