.class public final Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final DATABASE_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

.field public static final IGNORE_ERRORS_AND_DELETE_DOCUMENTS_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SCHEMA_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private database_:Ljava/lang/String;

.field private ignoreErrorsAndDeleteDocuments_:Z

.field private schema_:Lcom/android/server/appsearch/icing/proto/SchemaProto;


# direct methods
.method public static bridge synthetic -$$Nest$msetDatabase(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->setDatabase(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetIgnoreErrorsAndDeleteDocuments(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->setIgnoreErrorsAndDeleteDocuments(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Lcom/android/server/appsearch/icing/proto/SchemaProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->database_:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setDatabase(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x2

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->database_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setIgnoreErrorsAndDeleteDocuments(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->ignoreErrorsAndDeleteDocuments_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->schema_:Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x1

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_59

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_30

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2c

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 53
    .line 54
    return-object p0

    .line 55
    :cond_36
    new-instance p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto$Builder;

    .line 56
    .line 57
    sget-object p1, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 58
    .line 59
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :cond_3e
    new-instance p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 64
    .line 65
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object p0

    .line 69
    :cond_44
    const-string p0, "bitField0_"

    .line 70
    .line 71
    const-string p1, "schema_"

    .line 72
    .line 73
    const-string v0, "database_"

    .line 74
    .line 75
    const-string v1, "ignoreErrorsAndDeleteDocuments_"

    .line 76
    .line 77
    filled-new-array {p0, p1, v0, v1}, [Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1008\u0001\u0003\u1007\u0002"

    .line 82
    .line 83
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 84
    .line 85
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0

    .line 90
    :cond_59
    const/4 p0, 0x1

    .line 91
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    return-object p0
.end method

.method public getDatabase()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->database_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getIgnoreErrorsAndDeleteDocuments()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->ignoreErrorsAndDeleteDocuments_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->schema_:Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public hasDatabase()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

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

.method public hasIgnoreErrorsAndDeleteDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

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

.method public hasSchema()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->bitField0_:I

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
