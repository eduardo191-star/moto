.class public final Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final DATA_SOURCE_ID_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

.field public static final FHIR_RESOURCE_ID_FIELD_NUMBER:I = 0x3

.field public static final FHIR_RESOURCE_TYPE_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private dataSourceId_:Ljava/lang/String;

.field private fhirResourceId_:Ljava/lang/String;

.field private fhirResourceType_:I


# direct methods
.method public static -$$Nest$msetDataSourceId(Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->dataSourceId_:Ljava/lang/String;

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetFhirResourceId(Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->fhirResourceId_:Ljava/lang/String;

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetFhirResourceType(Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->fhirResourceType_:I

    .line 2
    .line 3
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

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
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->dataSourceId_:Ljava/lang/String;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->fhirResourceId_:Ljava/lang/String;

    .line 9
    .line 10
    return-void
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_55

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
    sget-object p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2e

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId$Builder;

    .line 54
    .line 55
    sget-object p1, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 62
    .line 63
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :cond_42
    const-string p0, "dataSourceId_"

    .line 68
    .line 69
    const-string p1, "fhirResourceType_"

    .line 70
    .line 71
    const-string v0, "fhirResourceId_"

    .line 72
    .line 73
    filled-new-array {p0, p1, v0}, [Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    const-string p1, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u0208\u0002\u0004\u0003\u0208"

    .line 78
    .line 79
    sget-object v0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;

    .line 80
    .line 81
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    return-object p0

    .line 86
    :cond_55
    const/4 p0, 0x1

    .line 87
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    return-object p0
.end method

.method public final getDataSourceId()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->dataSourceId_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getFhirResourceId()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->fhirResourceId_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getFhirResourceType()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceId;->fhirResourceType_:I

    .line 2
    .line 3
    return p0
.end method
