.class public final Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final CORPUS_INFO_FIELD_NUMBER:I = 0x3

.field public static final CRC_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

.field public static final DOCUMENT_STORAGE_INFO_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private crc_:I

.field private documentStorageInfo_:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;


# direct methods
.method public static -$$Nest$msetCorpusInfo(Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;ILcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;)V
    .registers 5

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDocumentStorageInfo(Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->setDocumentStorageInfo(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 2
    .line 3
    return-object v0
.end method

.method private setCrc(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->crc_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentStorageInfo(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->documentStorageInfo_:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x1

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_5b

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_44

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3e

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_36

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_33

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_31

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_30

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2c

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception p0

    .line 44
    goto :goto_2e

    .line 45
    :cond_2c
    :goto_2c
    monitor-exit p1

    .line 46
    return-object p0

    .line 47
    :goto_2e
    monitor-exit p1
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_2a

    .line 48
    throw p0

    .line 49
    :cond_30
    return-object p0

    .line 50
    :cond_31
    const/4 p0, 0x0

    .line 51
    throw p0

    .line 52
    :cond_33
    sget-object p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 53
    .line 54
    return-object p0

    .line 55
    :cond_36
    new-instance p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$Builder;

    .line 56
    .line 57
    sget-object p1, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 58
    .line 59
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :cond_3e
    new-instance p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 64
    .line 65
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object p0

    .line 69
    :cond_44
    const-string p0, "bitField0_"

    .line 70
    .line 71
    const-string p1, "documentStorageInfo_"

    .line 72
    .line 73
    const-string v0, "crc_"

    .line 74
    .line 75
    const-string v1, "corpusInfo_"

    .line 76
    .line 77
    const-class v2, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 78
    .line 79
    filled-new-array {p0, p1, v0, v1, v2}, [Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u1009\u0000\u0002\u100b\u0001\u0003\u001b"

    .line 84
    .line 85
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 86
    .line 87
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    return-object p0

    .line 92
    :cond_5b
    const/4 p0, 0x1

    .line 93
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    return-object p0
.end method

.method public final getCorpusInfo(I)Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 8
    .line 9
    return-object p0
.end method

.method public getCorpusInfoCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getCorpusInfoList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getCorpusInfoOrBuilderList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->corpusInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getCrc()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->crc_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->documentStorageInfo_:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public hasCrc()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->bitField0_:I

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

.method public hasDocumentStorageInfo()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->bitField0_:I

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
