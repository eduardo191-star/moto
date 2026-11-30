.class public final Lcom/android/server/healthconnect/proto/FhirDataType;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirDataType;

.field public static final FHIR_COMPLEX_TYPE_CONFIG_FIELD_NUMBER:I = 0x3

.field public static final FHIR_TYPE_FIELD_NUMBER:I = 0x1

.field public static final KIND_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private fhirComplexTypeConfig_:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

.field private fhirType_:I

.field private kind_:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/FhirDataType;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_57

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
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirDataType;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2e

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirDataType;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/FhirDataType;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirDataType;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance p0, Lcom/android/server/healthconnect/proto/FhirDataType$Builder;

    .line 54
    .line 55
    sget-object p1, Lcom/android/server/healthconnect/proto/FhirDataType;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance p0, Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 62
    .line 63
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :cond_42
    const-string p0, "bitField0_"

    .line 68
    .line 69
    const-string p1, "fhirType_"

    .line 70
    .line 71
    const-string v0, "kind_"

    .line 72
    .line 73
    const-string v1, "fhirComplexTypeConfig_"

    .line 74
    .line 75
    filled-new-array {p0, p1, v0, v1}, [Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    const-string p1, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u100c\u0000\u0002\u000c\u0003\u1009\u0001"

    .line 80
    .line 81
    sget-object v0, Lcom/android/server/healthconnect/proto/FhirDataType;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 82
    .line 83
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    return-object p0

    .line 88
    :cond_57
    const/4 p0, 0x1

    .line 89
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    return-object p0
.end method

.method public final getFhirComplexTypeConfig()Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirDataType;->fhirComplexTypeConfig_:Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->getDefaultInstance()Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public final getFhirType()Lcom/android/server/healthconnect/proto/R4FhirType;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/FhirDataType;->fhirType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/R4FhirType;->forNumber(I)Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/healthconnect/proto/R4FhirType;->UNRECOGNIZED:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public final getKind()Lcom/android/server/healthconnect/proto/Kind;
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/FhirDataType;->kind_:I

    .line 2
    .line 3
    if-eqz p0, :cond_18

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    if-eq p0, v0, :cond_15

    .line 7
    .line 8
    const/4 v0, 0x2

    .line 9
    if-eq p0, v0, :cond_12

    .line 10
    .line 11
    const/4 v0, 0x3

    .line 12
    if-eq p0, v0, :cond_f

    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    goto :goto_1a

    .line 16
    :cond_f
    sget-object p0, Lcom/android/server/healthconnect/proto/Kind;->KIND_COMPLEX_TYPE:Lcom/android/server/healthconnect/proto/Kind;

    .line 17
    .line 18
    goto :goto_1a

    .line 19
    :cond_12
    sget-object p0, Lcom/android/server/healthconnect/proto/Kind;->KIND_PRIMITIVE_TYPE:Lcom/android/server/healthconnect/proto/Kind;

    .line 20
    .line 21
    goto :goto_1a

    .line 22
    :cond_15
    sget-object p0, Lcom/android/server/healthconnect/proto/Kind;->KIND_RESOURCE:Lcom/android/server/healthconnect/proto/Kind;

    .line 23
    .line 24
    goto :goto_1a

    .line 25
    :cond_18
    sget-object p0, Lcom/android/server/healthconnect/proto/Kind;->KIND_UNSPECIFIED:Lcom/android/server/healthconnect/proto/Kind;

    .line 26
    .line 27
    :goto_1a
    if-nez p0, :cond_1e

    .line 28
    .line 29
    sget-object p0, Lcom/android/server/healthconnect/proto/Kind;->UNRECOGNIZED:Lcom/android/server/healthconnect/proto/Kind;

    .line 30
    .line 31
    :cond_1e
    return-object p0
.end method

.method public final hasFhirComplexTypeConfig()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/FhirDataType;->bitField0_:I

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
