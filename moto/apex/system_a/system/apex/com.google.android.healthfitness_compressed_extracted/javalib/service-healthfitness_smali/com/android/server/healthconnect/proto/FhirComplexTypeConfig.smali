.class public final Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final ALLOWED_FIELD_NAMES_TO_CONFIG_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

.field public static final MULTI_TYPE_FIELDS_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final REQUIRED_FIELDS_FIELD_NUMBER:I = 0x2


# instance fields
.field private allowedFieldNamesToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Lcom/android/server/healthconnect/proto/FhirFieldConfig;",
            ">;"
        }
    .end annotation
.end field

.field private multiTypeFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private requiredFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method public static -$$Nest$mgetMutableAllowedFieldNamesToConfigMap(Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->allowedFieldNamesToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->isMutable()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_10

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->allowedFieldNamesToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->allowedFieldNamesToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->allowedFieldNamesToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 18
    .line 19
    return-object p0
.end method

.method public static -$$Nest$msetMultiTypeFields(Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->multiTypeFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_18

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    mul-int/lit8 v1, v1, 0x2

    .line 18
    .line 19
    invoke-interface {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->multiTypeFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 24
    .line 25
    :cond_18
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->multiTypeFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 26
    .line 27
    const/4 v0, 0x0

    .line 28
    invoke-interface {p0, v0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->allowedFieldNamesToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->requiredFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->multiTypeFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 13
    .line 14
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 5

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
    if-eq p0, p1, :cond_42

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3c

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_34

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_31

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_2f

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2e

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2a

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    sput-object p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 39
    .line 40
    goto :goto_2a

    .line 41
    :catchall_28
    move-exception p0

    .line 42
    goto :goto_2c

    .line 43
    :cond_2a
    :goto_2a
    monitor-exit p1

    .line 44
    return-object p0

    .line 45
    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_28

    .line 46
    throw p0

    .line 47
    :cond_2e
    return-object p0

    .line 48
    :cond_2f
    const/4 p0, 0x0

    .line 49
    throw p0

    .line 50
    :cond_31
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;

    .line 54
    .line 55
    sget-object p1, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 62
    .line 63
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :cond_42
    const-string p0, "allowedFieldNamesToConfig_"

    .line 68
    .line 69
    sget-object p1, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$AllowedFieldNamesToConfigDefaultEntryHolder;->defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 70
    .line 71
    const-string v0, "requiredFields_"

    .line 72
    .line 73
    const-string v1, "multiTypeFields_"

    .line 74
    .line 75
    const-class v2, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;

    .line 76
    .line 77
    filled-new-array {p0, p1, v0, v1, v2}, [Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    const-string p1, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0001\u0002\u0000\u00012\u0002\u021a\u0003\u001b"

    .line 82
    .line 83
    sget-object v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 84
    .line 85
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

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

.method public final getAllowedFieldNamesToConfigMap()Ljava/util/Map;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->allowedFieldNamesToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final getMultiTypeFields()Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->multiTypeFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 3
    .line 4
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;

    .line 9
    .line 10
    return-object p0
.end method

.method public final getMultiTypeFieldsList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->multiTypeFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getRequiredFieldsList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->requiredFields_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method
