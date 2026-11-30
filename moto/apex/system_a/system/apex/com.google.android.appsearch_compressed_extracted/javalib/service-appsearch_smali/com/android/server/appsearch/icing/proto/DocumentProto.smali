.class public final Lcom/android/server/appsearch/icing/proto/DocumentProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;


# static fields
.field public static final CREATION_TIMESTAMP_MS_FIELD_NUMBER:I = 0x4

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

.field public static final INTERNAL_FIELDS_FIELD_NUMBER:I = 0x9

.field public static final NAMESPACE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PROPERTIES_FIELD_NUMBER:I = 0x5

.field public static final SCHEMA_FIELD_NUMBER:I = 0x3

.field public static final SCORE_FIELD_NUMBER:I = 0x7

.field public static final TTL_MS_FIELD_NUMBER:I = 0x8

.field public static final URI_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private creationTimestampMs_:J

.field private internalFields_:Lcom/android/server/appsearch/icing/proto/DocumentProto$InternalFields;

.field private namespace_:Ljava/lang/String;

.field private properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private schema_:Ljava/lang/String;

.field private score_:I

.field private ttlMs_:J

.field private uri_:Ljava/lang/String;


# direct methods
.method public static -$$Nest$maddProperties(Lcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetCreationTimestampMs(Lcom/android/server/appsearch/icing/proto/DocumentProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->setCreationTimestampMs(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->setNamespace(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static -$$Nest$msetProperties(ILcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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
    iput-object v0, p1, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p1, p1, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p1, p0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->setSchema(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetScore(Lcom/android/server/appsearch/icing/proto/DocumentProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->setScore(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetTtlMs(Lcom/android/server/appsearch/icing/proto/DocumentProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->setTtlMs(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetUri(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->setUri(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/DocumentProto;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->namespace_:Ljava/lang/String;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->uri_:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->schema_:Ljava/lang/String;

    .line 11
    .line 12
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DocumentProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setCreationTimestampMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->creationTimestampMs_:J

    .line 8
    .line 9
    return-void
.end method

.method private setInternalFields(Lcom/android/server/appsearch/icing/proto/DocumentProto$InternalFields;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->internalFields_:Lcom/android/server/appsearch/icing/proto/DocumentProto$InternalFields;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x40

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setNamespace(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->namespace_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setSchema(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x4

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->schema_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setScore(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->score_:I

    .line 8
    .line 9
    return-void
.end method

.method private setTtlMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->ttlMs_:J

    .line 8
    .line 9
    return-void
.end method

.method private setUri(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x2

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->uri_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 12

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_66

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/DocumentProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "namespace_"

    .line 73
    .line 74
    const-string v2, "uri_"

    .line 75
    .line 76
    const-string v3, "schema_"

    .line 77
    .line 78
    const-string v4, "creationTimestampMs_"

    .line 79
    .line 80
    const-string v5, "properties_"

    .line 81
    .line 82
    const-class v6, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 83
    .line 84
    const-string v7, "score_"

    .line 85
    .line 86
    const-string v8, "ttlMs_"

    .line 87
    .line 88
    const-string v9, "internalFields_"

    .line 89
    .line 90
    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    const-string p1, "\u0001\u0008\u0000\u0001\u0001\t\u0008\u0000\u0001\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003\u1008\u0002\u0004\u1002\u0003\u0005\u001b\u0007\u1004\u0004\u0008\u1002\u0005\t\u1009\u0006"

    .line 95
    .line 96
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 97
    .line 98
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0

    .line 103
    :cond_66
    const/4 p0, 0x1

    .line 104
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0
.end method

.method public getCreationTimestampMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->creationTimestampMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getInternalFields()Lcom/android/server/appsearch/icing/proto/DocumentProto$InternalFields;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->internalFields_:Lcom/android/server/appsearch/icing/proto/DocumentProto$InternalFields;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DocumentProto$InternalFields;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DocumentProto$InternalFields;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->namespace_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 8
    .line 9
    return-object p0
.end method

.method public getPropertiesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getPropertiesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/PropertyProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getPropertiesOrBuilderList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->properties_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSchema()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->schema_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getScore()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->score_:I

    .line 2
    .line 3
    return p0
.end method

.method public getTtlMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->ttlMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getUri()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->uri_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public hasCreationTimestampMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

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

.method public hasInternalFields()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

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

.method public hasNamespace()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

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

.method public hasSchema()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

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

.method public hasScore()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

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

.method public hasTtlMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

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

.method public hasUri()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;->bitField0_:I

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
