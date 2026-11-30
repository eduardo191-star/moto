.class public final Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;


# instance fields
.field public schemaCache:Ljava/util/concurrent/ConcurrentMap;

.field public schemaFactory:Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 12
    .line 13
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory;

    .line 14
    .line 15
    new-instance v2, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 16
    .line 17
    sget-object v3, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    :try_start_13
    const-string v4, "com.android.server.healthconnect.jarjar.protobuf.DescriptorMessageInfoFactory"

    .line 21
    .line 22
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    const-string v5, "getInstance"

    .line 27
    .line 28
    new-array v6, v3, [Ljava/lang/Class;

    .line 29
    .line 30
    const/4 v6, 0x0

    .line 31
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    invoke-virtual {v4, v6, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    check-cast v4, Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_28} :catch_29

    .line 40
    .line 41
    goto :goto_2b

    .line 42
    :catch_29
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$1;

    .line 43
    .line 44
    :goto_2b
    const/4 v5, 0x2

    .line 45
    new-array v5, v5, [Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;

    .line 46
    .line 47
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageInfoFactory;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageInfoFactory;

    .line 48
    .line 49
    aput-object v6, v5, v3

    .line 50
    .line 51
    const/4 v3, 0x1

    .line 52
    aput-object v4, v5, v3

    .line 53
    .line 54
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 55
    .line 56
    .line 57
    iput-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->factories:[Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;

    .line 58
    .line 59
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 60
    .line 61
    .line 62
    sget-object v3, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 63
    .line 64
    iput-object v2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 65
    .line 66
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 67
    .line 68
    .line 69
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFactory:Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory;

    .line 70
    .line 71
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 72
    .line 73
    .line 74
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 75
    .line 76
    return-void
.end method


# virtual methods
.method public final schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;
    .registers 12

    .line 1
    const-string v0, "messageType"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 7
    .line 8
    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 13
    .line 14
    if-nez v0, :cond_c9

    .line 15
    .line 16
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFactory:Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 22
    .line 23
    const-class v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 24
    .line 25
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    const/4 v3, 0x0

    .line 30
    if-nez v2, :cond_32

    .line 31
    .line 32
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 33
    .line 34
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 35
    .line 36
    if-eqz v2, :cond_32

    .line 37
    .line 38
    invoke-virtual {v2, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-eqz v2, :cond_2c

    .line 43
    .line 44
    goto :goto_32

    .line 45
    :cond_2c
    const-string p0, "Message classes must extend GeneratedMessage or GeneratedMessageLite"

    .line 46
    .line 47
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-object v3

    .line 51
    :cond_32
    :goto_32
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 52
    .line 53
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->messageInfoFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    iget v0, v4, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->flags:I

    .line 58
    .line 59
    iget-object v2, v4, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 60
    .line 61
    const/4 v5, 0x2

    .line 62
    and-int/2addr v0, v5

    .line 63
    const-string v6, "Protobuf runtime is not correctly loaded."

    .line 64
    .line 65
    if-ne v0, v5, :cond_76

    .line 66
    .line 67
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 68
    .line 69
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    if-eqz v0, :cond_5d

    .line 74
    .line 75
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 76
    .line 77
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemas;->LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 78
    .line 79
    new-instance v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;

    .line 80
    .line 81
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 82
    .line 83
    .line 84
    iput-object v0, v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 85
    .line 86
    iput-object v1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 87
    .line 88
    iput-object v2, v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 89
    .line 90
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 91
    .line 92
    .line 93
    goto :goto_bb

    .line 94
    :cond_5d
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 95
    .line 96
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemas;->FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 97
    .line 98
    if-eqz v1, :cond_72

    .line 99
    .line 100
    new-instance v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;

    .line 101
    .line 102
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 103
    .line 104
    .line 105
    iput-object v0, v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 106
    .line 107
    iput-object v1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 108
    .line 109
    iput-object v2, v3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 110
    .line 111
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 112
    .line 113
    .line 114
    goto :goto_bb

    .line 115
    :cond_72
    invoke-static {v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    return-object v3

    .line 119
    :cond_76
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 120
    .line 121
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    const/4 v1, 0x1

    .line 126
    if-eqz v0, :cond_99

    .line 127
    .line 128
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemas;->LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

    .line 129
    .line 130
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemas;->LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    .line 131
    .line 132
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 133
    .line 134
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/healthconnect/jarjar/protobuf/ProtoSyntax;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 139
    .line 140
    .line 141
    move-result v0

    .line 142
    if-eq v0, v1, :cond_91

    .line 143
    .line 144
    sget-object v3, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemas;->LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 145
    .line 146
    :cond_91
    move-object v8, v3

    .line 147
    sget-object v9, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemas;->LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 148
    .line 149
    invoke-static/range {v4 .. v9}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->newSchema(Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;)Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    goto :goto_bb

    .line 154
    :cond_99
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemas;->FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

    .line 155
    .line 156
    move-object v0, v6

    .line 157
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemas;->FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    .line 158
    .line 159
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 160
    .line 161
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/healthconnect/jarjar/protobuf/ProtoSyntax;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 166
    .line 167
    .line 168
    move-result v2

    .line 169
    if-eq v2, v1, :cond_b4

    .line 170
    .line 171
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemas;->FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 172
    .line 173
    if-eqz v1, :cond_b0

    .line 174
    .line 175
    move-object v8, v1

    .line 176
    goto :goto_b5

    .line 177
    :cond_b0
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    return-object v3

    .line 181
    :cond_b4
    move-object v8, v3

    .line 182
    :goto_b5
    sget-object v9, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemas;->FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 183
    .line 184
    invoke-static/range {v4 .. v9}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->newSchema(Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;)Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;

    .line 185
    .line 186
    .line 187
    move-result-object v3

    .line 188
    :goto_bb
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 189
    .line 190
    check-cast p0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 191
    .line 192
    invoke-virtual {p0, p1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 197
    .line 198
    if-eqz p0, :cond_c8

    .line 199
    .line 200
    return-object p0

    .line 201
    :cond_c8
    return-object v3

    .line 202
    :cond_c9
    return-object v0
.end method
