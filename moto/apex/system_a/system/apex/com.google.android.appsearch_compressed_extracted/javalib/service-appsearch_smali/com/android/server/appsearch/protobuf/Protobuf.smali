.class public final Lcom/android/server/appsearch/protobuf/Protobuf;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final INSTANCE:Lcom/android/server/appsearch/protobuf/Protobuf;


# instance fields
.field public schemaCache:Ljava/util/concurrent/ConcurrentMap;

.field public schemaFactory:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/appsearch/protobuf/Protobuf;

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
    iput-object v1, v0, Lcom/android/server/appsearch/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 12
    .line 13
    new-instance v1, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;

    .line 14
    .line 15
    new-instance v2, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 16
    .line 17
    sget-object v3, Lcom/android/server/appsearch/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    :try_start_13
    const-string v4, "com.android.server.appsearch.protobuf.DescriptorMessageInfoFactory"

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
    check-cast v4, Lcom/android/server/appsearch/protobuf/MessageInfoFactory;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_28} :catch_29

    .line 40
    .line 41
    goto :goto_2b

    .line 42
    :catch_29
    sget-object v4, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$1;

    .line 43
    .line 44
    :goto_2b
    const/4 v5, 0x2

    .line 45
    new-array v5, v5, [Lcom/android/server/appsearch/protobuf/MessageInfoFactory;

    .line 46
    .line 47
    sget-object v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageInfoFactory;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageInfoFactory;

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
    iput-object v5, v2, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->factories:[Lcom/android/server/appsearch/protobuf/MessageInfoFactory;

    .line 58
    .line 59
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 60
    .line 61
    .line 62
    sget-object v3, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 63
    .line 64
    iput-object v2, v1, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 65
    .line 66
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 67
    .line 68
    .line 69
    iput-object v1, v0, Lcom/android/server/appsearch/protobuf/Protobuf;->schemaFactory:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;

    .line 70
    .line 71
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 72
    .line 73
    .line 74
    sput-object v0, Lcom/android/server/appsearch/protobuf/Protobuf;->INSTANCE:Lcom/android/server/appsearch/protobuf/Protobuf;

    .line 75
    .line 76
    return-void
.end method


# virtual methods
.method public final schemaFor(Ljava/lang/Class;)Lcom/android/server/appsearch/protobuf/Schema;
    .registers 10

    .line 1
    const-string v0, "messageType"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lcom/android/server/appsearch/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 7
    .line 8
    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Lcom/android/server/appsearch/protobuf/Schema;

    .line 13
    .line 14
    if-nez v0, :cond_d0

    .line 15
    .line 16
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/Protobuf;->schemaFactory:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    sget-object v1, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 22
    .line 23
    const-class v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 24
    .line 25
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-nez v2, :cond_33

    .line 30
    .line 31
    sget-object v2, Lcom/android/server/appsearch/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 32
    .line 33
    sget-object v2, Lcom/android/server/appsearch/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 34
    .line 35
    if-eqz v2, :cond_33

    .line 36
    .line 37
    invoke-virtual {v2, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-eqz v2, :cond_2b

    .line 42
    .line 43
    goto :goto_33

    .line 44
    :cond_2b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 45
    .line 46
    const-string p1, "Message classes must extend GeneratedMessage or GeneratedMessageLite"

    .line 47
    .line 48
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    throw p0

    .line 52
    :cond_33
    :goto_33
    iget-object v0, v0, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 53
    .line 54
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->messageInfoFor(Ljava/lang/Class;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    iget v0, v2, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->flags:I

    .line 59
    .line 60
    iget-object v3, v2, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 61
    .line 62
    const/4 v4, 0x2

    .line 63
    and-int/2addr v0, v4

    .line 64
    const-string v5, "Protobuf runtime is not correctly loaded."

    .line 65
    .line 66
    if-ne v0, v4, :cond_79

    .line 67
    .line 68
    sget-object v0, Lcom/android/server/appsearch/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 69
    .line 70
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_5e

    .line 75
    .line 76
    sget-object v0, Lcom/android/server/appsearch/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 77
    .line 78
    sget-object v1, Lcom/android/server/appsearch/protobuf/ExtensionSchemas;->LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 79
    .line 80
    new-instance v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;

    .line 81
    .line 82
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 83
    .line 84
    .line 85
    iput-object v0, v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 86
    .line 87
    iput-object v1, v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 88
    .line 89
    iput-object v3, v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 90
    .line 91
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 92
    .line 93
    .line 94
    goto :goto_c2

    .line 95
    :cond_5e
    sget-object v0, Lcom/android/server/appsearch/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 96
    .line 97
    sget-object v1, Lcom/android/server/appsearch/protobuf/ExtensionSchemas;->FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 98
    .line 99
    if-eqz v1, :cond_73

    .line 100
    .line 101
    new-instance v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;

    .line 102
    .line 103
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 104
    .line 105
    .line 106
    iput-object v0, v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 107
    .line 108
    iput-object v1, v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 109
    .line 110
    iput-object v3, v2, Lcom/android/server/appsearch/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 111
    .line 112
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 113
    .line 114
    .line 115
    goto :goto_c2

    .line 116
    :cond_73
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 117
    .line 118
    invoke-direct {p0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    throw p0

    .line 122
    :cond_79
    sget-object v0, Lcom/android/server/appsearch/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 123
    .line 124
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    const/4 v1, 0x1

    .line 129
    const/4 v3, 0x0

    .line 130
    if-eqz v0, :cond_9e

    .line 131
    .line 132
    move-object v0, v3

    .line 133
    sget-object v3, Lcom/android/server/appsearch/protobuf/NewInstanceSchemas;->LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;

    .line 134
    .line 135
    sget-object v4, Lcom/android/server/appsearch/protobuf/ListFieldSchemas;->LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    .line 136
    .line 137
    sget-object v5, Lcom/android/server/appsearch/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;

    .line 138
    .line 139
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    .line 140
    .line 141
    .line 142
    move-result-object v6

    .line 143
    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    .line 144
    .line 145
    .line 146
    move-result v6

    .line 147
    if-eq v6, v1, :cond_96

    .line 148
    .line 149
    sget-object v0, Lcom/android/server/appsearch/protobuf/ExtensionSchemas;->LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 150
    .line 151
    :cond_96
    move-object v6, v0

    .line 152
    sget-object v7, Lcom/android/server/appsearch/protobuf/MapFieldSchemas;->LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 153
    .line 154
    invoke-static/range {v2 .. v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->newSchema(Lcom/android/server/appsearch/protobuf/RawMessageInfo;Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;)Lcom/android/server/appsearch/protobuf/MessageSchema;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    goto :goto_c2

    .line 159
    :cond_9e
    move-object v0, v3

    .line 160
    sget-object v3, Lcom/android/server/appsearch/protobuf/NewInstanceSchemas;->FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;

    .line 161
    .line 162
    sget-object v4, Lcom/android/server/appsearch/protobuf/ListFieldSchemas;->FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;

    .line 163
    .line 164
    move-object v6, v5

    .line 165
    sget-object v5, Lcom/android/server/appsearch/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;

    .line 166
    .line 167
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    .line 168
    .line 169
    .line 170
    move-result-object v7

    .line 171
    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    .line 172
    .line 173
    .line 174
    move-result v7

    .line 175
    if-eq v7, v1, :cond_b4

    .line 176
    .line 177
    sget-object v0, Lcom/android/server/appsearch/protobuf/ExtensionSchemas;->FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 178
    .line 179
    if-eqz v0, :cond_b6

    .line 180
    .line 181
    :cond_b4
    move-object v6, v0

    .line 182
    goto :goto_bc

    .line 183
    :cond_b6
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 184
    .line 185
    invoke-direct {p0, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    throw p0

    .line 189
    :goto_bc
    sget-object v7, Lcom/android/server/appsearch/protobuf/MapFieldSchemas;->FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;

    .line 190
    .line 191
    invoke-static/range {v2 .. v7}, Lcom/android/server/appsearch/protobuf/MessageSchema;->newSchema(Lcom/android/server/appsearch/protobuf/RawMessageInfo;Lcom/android/server/appsearch/protobuf/NewInstanceSchemaLite;Lcom/android/server/appsearch/protobuf/ListFieldSchemaLite;Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;)Lcom/android/server/appsearch/protobuf/MessageSchema;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    :goto_c2
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 196
    .line 197
    check-cast p0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 198
    .line 199
    invoke-virtual {p0, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    check-cast p0, Lcom/android/server/appsearch/protobuf/Schema;

    .line 204
    .line 205
    if-eqz p0, :cond_cf

    .line 206
    .line 207
    return-object p0

    .line 208
    :cond_cf
    return-object v2

    .line 209
    :cond_d0
    return-object v0
.end method
