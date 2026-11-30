.class public final Lcom/android/server/healthconnect/proto/FhirResourceSpec;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirResourceSpec;

.field public static final FHIR_DATA_TYPE_CONFIGS_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RESOURCE_TYPE_TO_CONFIG_FIELD_NUMBER:I = 0x1


# instance fields
.field private fhirDataTypeConfigs_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private resourceTypeToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/FhirResourceSpec;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/FhirResourceSpec;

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
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->resourceTypeToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->fhirDataTypeConfigs_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 11
    .line 12
    return-void
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/android/server/healthconnect/proto/FhirResourceSpec;
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 2
    .line 3
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const v2, 0x7fffffff

    .line 9
    .line 10
    .line 11
    iput v2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 12
    .line 13
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 14
    .line 15
    iput-object p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 16
    .line 17
    const/16 p0, 0x1000

    .line 18
    .line 19
    new-array p0, p0, [B

    .line 20
    .line 21
    iput-object p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    iput p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 25
    .line 26
    iput p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 27
    .line 28
    iput p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 29
    .line 30
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    :try_start_28
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 42
    .line 43
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    invoke-static {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->forCodedInput(Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;)Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-interface {v2, v0, v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 59
    .line 60
    .line 61
    invoke-interface {v2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_3f
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException; {:try_start_28 .. :try_end_3f} :catch_5f
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException; {:try_start_28 .. :try_end_3f} :catch_5d
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_3f} :catch_5b
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_3f} :catch_61

    .line 62
    .line 63
    .line 64
    const/4 p0, 0x1

    .line 65
    invoke-static {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isInitialized(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Z)Z

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    if-eqz p0, :cond_49

    .line 70
    .line 71
    check-cast v0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 72
    .line 73
    return-object v0

    .line 74
    :cond_49
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException;

    .line 75
    .line 76
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException;-><init>()V

    .line 77
    .line 78
    .line 79
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 80
    .line 81
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-direct {v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 89
    .line 90
    .line 91
    throw v1

    .line 92
    :catch_5b
    move-exception p0

    .line 93
    goto :goto_72

    .line 94
    :catch_5d
    move-exception p0

    .line 95
    goto :goto_8a

    .line 96
    :catch_5f
    move-exception p0

    .line 97
    goto :goto_97

    .line 98
    :catch_61
    move-exception p0

    .line 99
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    instance-of v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 104
    .line 105
    if-eqz v0, :cond_71

    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 112
    .line 113
    throw p0

    .line 114
    :cond_71
    throw p0

    .line 115
    :goto_72
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    instance-of v1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 120
    .line 121
    if-eqz v1, :cond_81

    .line 122
    .line 123
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 128
    .line 129
    throw p0

    .line 130
    :cond_81
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 131
    .line 132
    invoke-direct {v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 136
    .line 137
    .line 138
    throw v1

    .line 139
    :goto_8a
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 140
    .line 141
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-direct {v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 149
    .line 150
    .line 151
    throw v1

    .line 152
    :goto_97
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    .line 153
    .line 154
    .line 155
    move-result v1

    .line 156
    if-eqz v1, :cond_a3

    .line 157
    .line 158
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 159
    .line 160
    invoke-direct {v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    .line 161
    .line 162
    .line 163
    move-object p0, v1

    .line 164
    :cond_a3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 165
    .line 166
    .line 167
    throw p0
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
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2e

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec$Builder;

    .line 54
    .line 55
    sget-object p1, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 62
    .line 63
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/FhirResourceSpec;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :cond_42
    const-string p0, "resourceTypeToConfig_"

    .line 68
    .line 69
    sget-object p1, Lcom/android/server/healthconnect/proto/FhirResourceSpec$ResourceTypeToConfigDefaultEntryHolder;->defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 70
    .line 71
    const-string v0, "fhirDataTypeConfigs_"

    .line 72
    .line 73
    const-class v1, Lcom/android/server/healthconnect/proto/FhirDataType;

    .line 74
    .line 75
    filled-new-array {p0, p1, v0, v1}, [Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    const-string p1, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0001\u0001\u0000\u00012\u0002\u001b"

    .line 80
    .line 81
    sget-object v0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/FhirResourceSpec;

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

.method public final getFhirDataTypeConfigsList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->fhirDataTypeConfigs_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getResourceTypeToConfigMap()Ljava/util/Map;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->resourceTypeToConfig_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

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
