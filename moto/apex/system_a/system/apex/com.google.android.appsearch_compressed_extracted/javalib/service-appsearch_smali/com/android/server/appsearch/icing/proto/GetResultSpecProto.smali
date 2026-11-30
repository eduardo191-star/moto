.class public final Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

.field public static final IDS_FIELD_NUMBER:I = 0x3

.field public static final NAMESPACE_REQUESTED_FIELD_NUMBER:I = 0x2

.field public static final NUM_TOTAL_DOCUMENT_BYTES_TO_RETURN_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final TYPE_PROPERTY_MASKS_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private namespaceRequested_:Ljava/lang/String;

.field private numTotalDocumentBytesToReturn_:I

.field private typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method public static -$$Nest$maddAllIds(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static -$$Nest$maddAllTypePropertyMasks(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static -$$Nest$maddIds(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 8
    .line 9
    move-object v1, v0

    .line 10
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 11
    .line 12
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 13
    .line 14
    if-nez v1, :cond_16

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 22
    .line 23
    :cond_16
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 24
    .line 25
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public static -$$Nest$maddTypePropertyMasks(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$mclearIds(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNamespaceRequested(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->setNamespaceRequested(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumTotalDocumentBytesToReturn(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)V
    .registers 2

    .line 1
    const/high16 v0, 0x80000

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->setNumTotalDocumentBytesToReturn(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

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
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->namespaceRequested_:Ljava/lang/String;

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 13
    .line 14
    const v0, 0x7fffffff

    .line 15
    .line 16
    .line 17
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->numTotalDocumentBytesToReturn_:I

    .line 18
    .line 19
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setNamespaceRequested(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->namespaceRequested_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setNumTotalDocumentBytesToReturn(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->numTotalDocumentBytesToReturn_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 8

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_5e

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_45

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3f

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_37

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_34

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_32

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit p1

    .line 47
    return-object p0

    .line 48
    :goto_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2a

    .line 49
    throw p0

    .line 50
    :cond_31
    return-object p0

    .line 51
    :cond_32
    const/4 p0, 0x0

    .line 52
    throw p0

    .line 53
    :cond_34
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "typePropertyMasks_"

    .line 73
    .line 74
    const-class v2, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 75
    .line 76
    const-string v3, "namespaceRequested_"

    .line 77
    .line 78
    const-string v4, "ids_"

    .line 79
    .line 80
    const-string v5, "numTotalDocumentBytesToReturn_"

    .line 81
    .line 82
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0002\u0000\u0001\u001b\u0002\u1008\u0000\u0003\u001a\u0004\u1004\u0001"

    .line 87
    .line 88
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 89
    .line 90
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    return-object p0

    .line 95
    :cond_5e
    const/4 p0, 0x1

    .line 96
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    return-object p0
.end method

.method public getIdsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getIdsList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->ids_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNamespaceRequested()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->namespaceRequested_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNumTotalDocumentBytesToReturn()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->numTotalDocumentBytesToReturn_:I

    .line 2
    .line 3
    return p0
.end method

.method public getTypePropertyMasksCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getTypePropertyMasksList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getTypePropertyMasksOrBuilderList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public hasNamespaceRequested()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->bitField0_:I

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

.method public hasNumTotalDocumentBytesToReturn()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->bitField0_:I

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
