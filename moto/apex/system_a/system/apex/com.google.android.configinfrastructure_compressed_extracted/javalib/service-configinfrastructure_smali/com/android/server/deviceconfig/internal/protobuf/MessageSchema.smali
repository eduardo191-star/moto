.class final Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;
.super Ljava/lang/Object;
.source "MessageSchema.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/Schema;


# static fields
.field private static final EMPTY_INT_ARRAY:[I

.field private static final UNSAFE:Lsun/misc/Unsafe;


# instance fields
.field private final buffer:[I

.field private final checkInitializedCount:I

.field private final defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

.field private final extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

.field private final hasExtensions:Z

.field private final intArray:[I

.field private final listFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

.field private final lite:Z

.field private final mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

.field private final maxFieldNumber:I

.field private final minFieldNumber:I

.field private final newInstanceSchema:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

.field private final objects:[Ljava/lang/Object;

.field private final repeatedFieldOffsetStart:I

.field private final syntax:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

.field private final unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

.field private final useCachedSizeField:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 73
    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 93
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getUnsafe()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    return-void
.end method

.method private constructor <init>([I[Ljava/lang/Object;IILcom/android/server/deviceconfig/internal/protobuf/MessageLite;Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;Z[IIILcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)V
    .registers 16

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    .line 197
    iput-object p2, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 198
    iput p3, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->minFieldNumber:I

    .line 199
    iput p4, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->maxFieldNumber:I

    .line 201
    instance-of p1, p5, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    iput-boolean p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->lite:Z

    .line 202
    iput-object p6, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->syntax:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    if-eqz p14, :cond_1b

    .line 203
    invoke-virtual {p14, p5}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->hasExtensions(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    iput-boolean p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->hasExtensions:Z

    .line 204
    iput-boolean p7, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->useCachedSizeField:Z

    .line 206
    iput-object p8, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->intArray:[I

    .line 207
    iput p9, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->checkInitializedCount:I

    .line 208
    iput p10, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    .line 210
    iput-object p11, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    .line 211
    iput-object p12, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

    .line 212
    iput-object p13, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    .line 213
    iput-object p14, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    .line 214
    iput-object p5, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    move-object p1, p15

    .line 215
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    return-void
.end method

.method private arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 4

    .line 4747
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p1

    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p0

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private static checkMutable(Ljava/lang/Object;)V
    .registers 4

    .line 4700
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 4701
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Mutating immutable message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private decodeMapEntry([BIILcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 3510
    invoke-static {p1, p2, p6}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3511
    iget p1, p6, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz p1, :cond_e

    sub-int/2addr p3, p0

    if-le p1, p3, :cond_c

    goto :goto_e

    :cond_c
    const/4 p0, 0x0

    .line 3516
    throw p0

    .line 3513
    :cond_e
    :goto_e
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private equals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 9

    .line 824
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 825
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 827
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->type(I)I

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_1b2

    return v4

    .line 944
    :pswitch_12
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 946
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 945
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v4

    :cond_27
    return v3

    .line 925
    :pswitch_28
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 924
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 922
    :pswitch_35
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 921
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 885
    :pswitch_42
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_57

    .line 887
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 886
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_57

    return v4

    :cond_57
    return v3

    .line 882
    :pswitch_58
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_6b

    .line 883
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_6b

    return v4

    :cond_6b
    return v3

    .line 879
    :pswitch_6c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_7d

    .line 880
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_7d

    return v4

    :cond_7d
    return v3

    .line 876
    :pswitch_7e
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_91

    .line 877
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_91

    return v4

    :cond_91
    return v3

    .line 873
    :pswitch_92
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_a3

    .line 874
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_a3

    return v4

    :cond_a3
    return v3

    .line 870
    :pswitch_a4
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_b5

    .line 871
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_b5

    return v4

    :cond_b5
    return v3

    .line 867
    :pswitch_b6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_c7

    .line 868
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_c7

    return v4

    :cond_c7
    return v3

    .line 863
    :pswitch_c8
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_dd

    .line 865
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 864
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_dd

    return v4

    :cond_dd
    return v3

    .line 859
    :pswitch_de
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_f3

    .line 861
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 860
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f3

    return v4

    :cond_f3
    return v3

    .line 855
    :pswitch_f4
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_109

    .line 857
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 856
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_109

    return v4

    :cond_109
    return v3

    .line 852
    :pswitch_10a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_11b

    .line 853
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p1

    if-ne p0, p1, :cond_11b

    return v4

    :cond_11b
    return v3

    .line 849
    :pswitch_11c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_12d

    .line 850
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_12d

    return v4

    :cond_12d
    return v3

    .line 846
    :pswitch_12e
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_141

    .line 847
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_141

    return v4

    :cond_141
    return v3

    .line 843
    :pswitch_142
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_153

    .line 844
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_153

    return v4

    :cond_153
    return v3

    .line 840
    :pswitch_154
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_167

    .line 841
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_167

    return v4

    :cond_167
    return v3

    .line 837
    :pswitch_168
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_17b

    .line 838
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_17b

    return v4

    :cond_17b
    return v3

    .line 833
    :pswitch_17c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_195

    .line 834
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    .line 835
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    if-ne p0, p1, :cond_195

    return v4

    :cond_195
    return v3

    .line 829
    :pswitch_196
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result p0

    if-eqz p0, :cond_1b1

    .line 830
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p0

    .line 831
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_1b1

    return v4

    :cond_1b1
    return v3

    :pswitch_data_1b2
    .packed-switch 0x0
        :pswitch_196
        :pswitch_17c
        :pswitch_168
        :pswitch_154
        :pswitch_142
        :pswitch_12e
        :pswitch_11c
        :pswitch_10a
        :pswitch_f4
        :pswitch_de
        :pswitch_c8
        :pswitch_b6
        :pswitch_a4
        :pswitch_92
        :pswitch_7e
        :pswitch_6c
        :pswitch_58
        :pswitch_42
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_28
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
    .end packed-switch
.end method

.method private filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 4423
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    .line 4424
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4425
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_19

    .line 4429
    :cond_13
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object v4

    if-nez v4, :cond_1a

    :goto_19
    return-object p3

    .line 4433
    :cond_1a
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-interface {v0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    move-object v0, p0

    move v1, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    .line 4436
    invoke-direct/range {v0 .. v7}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->filterUnknownEnumMap(IILjava/util/Map;Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private filterUnknownEnumMap(IILjava/util/Map;Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 4456
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    .line 4457
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;

    .line 4458
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_11
    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_65

    .line 4459
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 4460
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-interface {p4, p3}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result p3

    if-nez p3, :cond_11

    if-nez p5, :cond_33

    .line 4462
    invoke-virtual {p6, p7}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    .line 4465
    :cond_33
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, p3, v0}, Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite;->computeSerializedSize(Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p3

    .line 4466
    invoke-static {p3}, Lcom/android/server/deviceconfig/internal/protobuf/ByteString;->newCodedBuilder(I)Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;

    move-result-object p3

    .line 4467
    invoke-virtual {p3}, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;->getCodedOutput()Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;

    move-result-object v0

    .line 4469
    :try_start_48
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, v2, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite;->writeTo(Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_53} :catch_5e

    .line 4474
    invoke-virtual {p3}, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;->build()Lcom/android/server/deviceconfig/internal/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {p6, p5, p2, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->addLengthDelimited(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/protobuf/ByteString;)V

    .line 4475
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_11

    :catch_5e
    move-exception p0

    .line 4472
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_65
    return-object p5
.end method

.method private getEnumFieldVerifier(I)Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;
    .registers 2

    .line 3925
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    aget-object p0, p0, p1

    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    return-object p0
.end method

.method private getMapFieldDefaultEntry(I)Ljava/lang/Object;
    .registers 2

    .line 3921
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    aget-object p0, p0, p1

    return-object p0
.end method

.method private getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;
    .registers 5

    .line 3910
    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    .line 3911
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aget-object v0, v0, p1

    check-cast v0, Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    if-eqz v0, :cond_d

    return-object v0

    .line 3915
    :cond_d
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->getInstance()Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    add-int/lit8 v2, p1, 0x1

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    .line 3916
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aput-object v0, p0, p1

    return-object v0
.end method

.method static getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 3425
    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    .line 3426
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_10

    .line 3427
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 3428
    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    :cond_10
    return-object v0
.end method

.method private static isEnforceUtf8(I)Z
    .registers 2

    .line 0
    const/high16 v0, 0x20000000

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method private isFieldPresent(Ljava/lang/Object;I)Z
    .registers 9

    .line 4760
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    const-wide/32 v3, 0xfffff

    cmp-long v3, v1, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_e6

    .line 4763
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p0

    .line 4764
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4765
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->type(I)I

    move-result p0

    const-wide/16 v2, 0x0

    packed-switch p0, :pswitch_data_f4

    .line 4810
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 4808
    :pswitch_29
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_30

    return v5

    :cond_30
    return v4

    .line 4806
    :pswitch_31
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_3a

    return v5

    :cond_3a
    return v4

    .line 4804
    :pswitch_3b
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_42

    return v5

    :cond_42
    return v4

    .line 4802
    :pswitch_43
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_4c

    return v5

    :cond_4c
    return v4

    .line 4800
    :pswitch_4d
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_54

    return v5

    :cond_54
    return v4

    .line 4798
    :pswitch_55
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_5c

    return v5

    :cond_5c
    return v4

    .line 4796
    :pswitch_5d
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_64

    return v5

    :cond_64
    return v4

    .line 4794
    :pswitch_65
    sget-object p0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString;->EMPTY:Lcom/android/server/deviceconfig/internal/protobuf/ByteString;

    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_6f
    xor-int/2addr p0, v5

    return p0

    .line 4792
    :pswitch_71
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_78

    return v5

    :cond_78
    return v4

    .line 4783
    :pswitch_79
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4784
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_88

    .line 4785
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    goto :goto_6f

    .line 4786
    :cond_88
    instance-of p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString;

    if-eqz p1, :cond_93

    .line 4787
    sget-object p1, Lcom/android/server/deviceconfig/internal/protobuf/ByteString;->EMPTY:Lcom/android/server/deviceconfig/internal/protobuf/ByteString;

    invoke-virtual {p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_6f

    .line 4789
    :cond_93
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 4781
    :pswitch_99
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p0

    return p0

    .line 4779
    :pswitch_9e
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_a5

    return v5

    :cond_a5
    return v4

    .line 4777
    :pswitch_a6
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_af

    return v5

    :cond_af
    return v4

    .line 4775
    :pswitch_b0
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-eqz p0, :cond_b7

    return v5

    :cond_b7
    return v4

    .line 4773
    :pswitch_b8
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_c1

    return v5

    :cond_c1
    return v4

    .line 4771
    :pswitch_c2
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_cb

    return v5

    :cond_cb
    return v4

    .line 4769
    :pswitch_cc
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    if-eqz p0, :cond_d7

    return v5

    :cond_d7
    return v4

    .line 4767
    :pswitch_d8
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_e5

    return v5

    :cond_e5
    return v4

    :cond_e6
    ushr-int/lit8 p0, v0, 0x14

    shl-int p0, v5, p0

    .line 4814
    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    and-int/2addr p0, p1

    if-eqz p0, :cond_f2

    return v5

    :cond_f2
    return v4

    nop

    :pswitch_data_f4
    .packed-switch 0x0
        :pswitch_d8
        :pswitch_cc
        :pswitch_c2
        :pswitch_b8
        :pswitch_b0
        :pswitch_a6
        :pswitch_9e
        :pswitch_99
        :pswitch_79
        :pswitch_71
        :pswitch_65
        :pswitch_5d
        :pswitch_55
        :pswitch_4d
        :pswitch_43
        :pswitch_3b
        :pswitch_31
        :pswitch_29
    .end packed-switch
.end method

.method private isFieldPresent(Ljava/lang/Object;IIII)Z
    .registers 7

    const v0, 0xfffff

    if-ne p3, v0, :cond_a

    .line 4753
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p0

    return p0

    :cond_a
    and-int p0, p4, p5

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static isInitialized(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/protobuf/Schema;)Z
    .registers 5

    .line 4552
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4553
    invoke-interface {p2, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isLegacyEnumIsClosed(I)Z
    .registers 2

    .line 0
    const/high16 v0, -0x80000000

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method private isListInitialized(Ljava/lang/Object;II)Z
    .registers 6

    .line 4558
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 4559
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_12

    return v0

    .line 4563
    :cond_12
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p0

    const/4 p2, 0x0

    move p3, p2

    .line 4564
    :goto_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p3, v1, :cond_2c

    .line 4565
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 4566
    invoke-interface {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    return p2

    :cond_29
    add-int/lit8 p3, p3, 0x1

    goto :goto_18

    :cond_2c
    return v0
.end method

.method private isMapInitialized(Ljava/lang/Object;II)Z
    .registers 7

    .line 4574
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 4575
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p0, 0x1

    return p0

    .line 4578
    :cond_16
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p1

    .line 4579
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-interface {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;

    const/4 p0, 0x0

    .line 4580
    throw p0
.end method

.method private static isMutable(Ljava/lang/Object;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 4690
    :cond_4
    instance-of v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_f

    .line 4691
    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method private isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .registers 6

    .line 4837
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4838
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    .line 4839
    invoke-static {p2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p1

    if-ne p0, p1, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private isOneofPresent(Ljava/lang/Object;II)Z
    .registers 6

    .line 4832
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4833
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p0

    if-ne p0, p2, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private static isRequired(I)Z
    .registers 2

    .line 0
    const/high16 v0, 0x10000000

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method private mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 9

    .line 1385
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1389
    :cond_7
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1390
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 1392
    sget-object v2, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p2, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_52

    .line 1398
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p2

    .line 1399
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-nez v4, :cond_39

    .line 1400
    invoke-static {v3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    .line 1402
    invoke-virtual {v2, p1, v0, v1, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_35

    .line 1405
    :cond_2b
    invoke-interface {p2}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v4

    .line 1406
    invoke-interface {p2, v4, v3}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1407
    invoke-virtual {v2, p1, v0, v1, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1409
    :goto_35
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1414
    :cond_39
    invoke-virtual {v2, p1, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1415
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4e

    .line 1416
    invoke-interface {p2}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p3

    .line 1417
    invoke-interface {p2, p3, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1418
    invoke-virtual {v2, p1, v0, v1, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p0, p3

    .line 1421
    :cond_4e
    invoke-interface {p2, p0, v3}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1394
    :cond_52
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Source subfield "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1395
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is present but null: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 10

    .line 1425
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result v0

    .line 1426
    invoke-direct {p0, p2, v0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 1430
    :cond_b
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1431
    sget-object v3, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_56

    .line 1437
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p2

    .line 1438
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-nez v5, :cond_3d

    .line 1439
    invoke-static {v4}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2f

    .line 1441
    invoke-virtual {v3, p1, v1, v2, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_39

    .line 1444
    :cond_2f
    invoke-interface {p2}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1445
    invoke-interface {p2, v5, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1446
    invoke-virtual {v3, p1, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1448
    :goto_39
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1453
    :cond_3d
    invoke-virtual {v3, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1454
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_52

    .line 1455
    invoke-interface {p2}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p3

    .line 1456
    invoke-interface {p2, p3, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1457
    invoke-virtual {v3, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p0, p3

    .line 1460
    :cond_52
    invoke-interface {p2, p0, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 1433
    :cond_56
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Source subfield "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1434
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is present but null: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 9

    .line 1202
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1203
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1204
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 1206
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->type(I)I

    move-result v0

    packed-switch v0, :pswitch_data_164

    goto/16 :goto_162

    .line 1377
    :pswitch_15
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1371
    :pswitch_19
    invoke-direct {p0, p2, v3, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1372
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1373
    invoke-direct {p0, p1, v3, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1362
    :pswitch_2a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1355
    :pswitch_2e
    invoke-direct {p0, p2, v3, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1356
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1357
    invoke-direct {p0, p1, v3, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void

    .line 1344
    :pswitch_3f
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-static {p0, p1, p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->mergeMap(Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V

    return-void

    .line 1341
    :pswitch_45
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

    invoke-virtual {p0, p1, p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;->mergeListsAt(Ljava/lang/Object;Ljava/lang/Object;J)V

    return-void

    .line 1307
    :pswitch_4b
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1301
    :pswitch_4f
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1302
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1303
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1295
    :pswitch_60
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1296
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1297
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1289
    :pswitch_71
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1290
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1291
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1283
    :pswitch_82
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1284
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1285
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1277
    :pswitch_93
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1278
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1279
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1271
    :pswitch_a4
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1272
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1273
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1265
    :pswitch_b5
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1266
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1267
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1262
    :pswitch_c6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void

    .line 1256
    :pswitch_ca
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1257
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1258
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1250
    :pswitch_db
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1251
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 1252
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1244
    :pswitch_ec
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1245
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1246
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1238
    :pswitch_fd
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1239
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1240
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1232
    :pswitch_10e
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1233
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1234
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1226
    :pswitch_11f
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1227
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1228
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1220
    :pswitch_130
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1221
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1222
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1214
    :pswitch_141
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1215
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result p2

    invoke-static {p1, v1, v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 1216
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void

    .line 1208
    :pswitch_152
    invoke-direct {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1209
    invoke-static {p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 1210
    invoke-direct {p0, p1, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    :cond_162
    :goto_162
    return-void

    nop

    :pswitch_data_164
    .packed-switch 0x0
        :pswitch_152
        :pswitch_141
        :pswitch_130
        :pswitch_11f
        :pswitch_10e
        :pswitch_fd
        :pswitch_ec
        :pswitch_db
        :pswitch_ca
        :pswitch_c6
        :pswitch_b5
        :pswitch_a4
        :pswitch_93
        :pswitch_82
        :pswitch_71
        :pswitch_60
        :pswitch_4f
        :pswitch_4b
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_45
        :pswitch_3f
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2a
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_15
    .end packed-switch
.end method

.method private mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;
    .registers 6

    .line 4246
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    .line 4247
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 4250
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result p0

    if-nez p0, :cond_17

    .line 4251
    invoke-interface {v0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4255
    :cond_17
    sget-object p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p0, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4256
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    return-object p0

    .line 4261
    :cond_24
    invoke-interface {v0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p1

    if-eqz p0, :cond_2d

    .line 4263
    invoke-interface {v0, p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2d
    return-object p1
.end method

.method private mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;
    .registers 7

    .line 4274
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    .line 4277
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result p2

    if-nez p2, :cond_f

    .line 4278
    invoke-interface {v0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4282
    :cond_f
    sget-object p2, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 4283
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    return-object p0

    .line 4288
    :cond_24
    invoke-interface {v0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object p1

    if-eqz p0, :cond_2d

    .line 4290
    invoke-interface {v0, p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2d
    return-object p1
.end method

.method static newSchema(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;
    .registers 7

    .line 226
    instance-of p0, p1, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;

    if-eqz p0, :cond_b

    .line 227
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;

    invoke-static/range {p1 .. p6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newSchemaForRawMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;

    move-result-object p0

    return-object p0

    .line 236
    :cond_b
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-static/range {p1 .. p6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newSchemaForMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/StructuralMessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;

    move-result-object p0

    return-object p0
.end method

.method static newSchemaForMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/StructuralMessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;
    .registers 6

    const/4 p0, 0x0

    .line 632
    throw p0
.end method

.method static newSchemaForRawMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;
    .registers 39

    .line 253
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;->getStringInfo()Ljava/lang/String;

    move-result-object v0

    .line 254
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    .line 257
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const v5, 0xd800

    if-lt v3, v5, :cond_1d

    const/4 v3, 0x1

    :goto_13
    add-int/lit8 v6, v3, 0x1

    .line 261
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v5, :cond_1e

    move v3, v6

    goto :goto_13

    :cond_1d
    const/4 v6, 0x1

    :cond_1e
    add-int/lit8 v3, v6, 0x1

    .line 269
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v5, :cond_3d

    and-int/lit16 v6, v6, 0x1fff

    const/16 v8, 0xd

    :goto_2a
    add-int/lit8 v9, v3, 0x1

    .line 273
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v5, :cond_3a

    and-int/lit16 v3, v3, 0x1fff

    shl-int/2addr v3, v8

    or-int/2addr v6, v3

    add-int/lit8 v8, v8, 0xd

    move v3, v9

    goto :goto_2a

    :cond_3a
    shl-int/2addr v3, v8

    or-int/2addr v6, v3

    move v3, v9

    :cond_3d
    if-nez v6, :cond_4e

    .line 300
    sget-object v6, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    move v8, v2

    move v10, v8

    move v11, v10

    move v12, v11

    move v15, v12

    move/from16 v17, v15

    move-object/from16 v16, v6

    move/from16 v6, v17

    goto/16 :goto_15a

    :cond_4e
    add-int/lit8 v6, v3, 0x1

    .line 303
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v5, :cond_6d

    and-int/lit16 v3, v3, 0x1fff

    const/16 v8, 0xd

    :goto_5a
    add-int/lit8 v9, v6, 0x1

    .line 307
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v5, :cond_6a

    and-int/lit16 v6, v6, 0x1fff

    shl-int/2addr v6, v8

    or-int/2addr v3, v6

    add-int/lit8 v8, v8, 0xd

    move v6, v9

    goto :goto_5a

    :cond_6a
    shl-int/2addr v6, v8

    or-int/2addr v3, v6

    move v6, v9

    :cond_6d
    add-int/lit8 v8, v6, 0x1

    .line 315
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v5, :cond_8c

    and-int/lit16 v6, v6, 0x1fff

    const/16 v9, 0xd

    :goto_79
    add-int/lit8 v10, v8, 0x1

    .line 319
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v5, :cond_89

    and-int/lit16 v8, v8, 0x1fff

    shl-int/2addr v8, v9

    or-int/2addr v6, v8

    add-int/lit8 v9, v9, 0xd

    move v8, v10

    goto :goto_79

    :cond_89
    shl-int/2addr v8, v9

    or-int/2addr v6, v8

    move v8, v10

    :cond_8c
    add-int/lit8 v9, v8, 0x1

    .line 327
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v5, :cond_ab

    and-int/lit16 v8, v8, 0x1fff

    const/16 v10, 0xd

    :goto_98
    add-int/lit8 v11, v9, 0x1

    .line 331
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v5, :cond_a8

    and-int/lit16 v9, v9, 0x1fff

    shl-int/2addr v9, v10

    or-int/2addr v8, v9

    add-int/lit8 v10, v10, 0xd

    move v9, v11

    goto :goto_98

    :cond_a8
    shl-int/2addr v9, v10

    or-int/2addr v8, v9

    move v9, v11

    :cond_ab
    add-int/lit8 v10, v9, 0x1

    .line 339
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v5, :cond_ca

    and-int/lit16 v9, v9, 0x1fff

    const/16 v11, 0xd

    :goto_b7
    add-int/lit8 v12, v10, 0x1

    .line 343
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v5, :cond_c7

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_b7

    :cond_c7
    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    move v10, v12

    :cond_ca
    add-int/lit8 v11, v10, 0x1

    .line 351
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v5, :cond_e9

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_d6
    add-int/lit8 v13, v11, 0x1

    .line 355
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v5, :cond_e6

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_d6

    :cond_e6
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_e9
    add-int/lit8 v12, v11, 0x1

    .line 363
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v5, :cond_108

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_f5
    add-int/lit8 v14, v12, 0x1

    .line 367
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v5, :cond_105

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_f5

    :cond_105
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_108
    add-int/lit8 v13, v12, 0x1

    .line 375
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v5, :cond_127

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_114
    add-int/lit8 v15, v13, 0x1

    .line 379
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v5, :cond_124

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_114

    :cond_124
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_127
    add-int/lit8 v14, v13, 0x1

    .line 387
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v5, :cond_148

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_133
    add-int/lit8 v16, v14, 0x1

    .line 391
    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v5, :cond_144

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_133

    :cond_144
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_148
    add-int v15, v13, v11

    add-int/2addr v15, v12

    .line 398
    new-array v12, v15, [I

    mul-int/lit8 v15, v3, 0x2

    add-int/2addr v15, v6

    move v6, v11

    move v11, v8

    move v8, v6

    move v6, v3

    move-object/from16 v16, v12

    move/from16 v17, v13

    move v3, v14

    move v12, v9

    .line 403
    :goto_15a
    sget-object v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 404
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;->getObjects()[Ljava/lang/Object;

    move-result-object v13

    .line 406
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    mul-int/lit8 v2, v10, 0x3

    .line 407
    new-array v2, v2, [I

    mul-int/lit8 v10, v10, 0x2

    .line 408
    new-array v10, v10, [Ljava/lang/Object;

    add-int v8, v17, v8

    move/from16 v22, v8

    move/from16 v21, v17

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_17a
    if-ge v3, v1, :cond_3d0

    add-int/lit8 v23, v3, 0x1

    .line 419
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v5, :cond_1a4

    and-int/lit16 v3, v3, 0x1fff

    move/from16 v4, v23

    const/16 v23, 0xd

    const/16 v24, 0x1

    :goto_18c
    add-int/lit8 v25, v4, 0x1

    .line 423
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v5, :cond_19e

    and-int/lit16 v4, v4, 0x1fff

    shl-int v4, v4, v23

    or-int/2addr v3, v4

    add-int/lit8 v23, v23, 0xd

    move/from16 v4, v25

    goto :goto_18c

    :cond_19e
    shl-int v4, v4, v23

    or-int/2addr v3, v4

    move/from16 v4, v25

    goto :goto_1a8

    :cond_1a4
    const/16 v24, 0x1

    move/from16 v4, v23

    :goto_1a8
    add-int/lit8 v23, v4, 0x1

    .line 431
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v5, :cond_1ce

    and-int/lit16 v4, v4, 0x1fff

    move/from16 v7, v23

    const/16 v23, 0xd

    :goto_1b6
    add-int/lit8 v26, v7, 0x1

    .line 435
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v5, :cond_1c8

    and-int/lit16 v7, v7, 0x1fff

    shl-int v7, v7, v23

    or-int/2addr v4, v7

    add-int/lit8 v23, v23, 0xd

    move/from16 v7, v26

    goto :goto_1b6

    :cond_1c8
    shl-int v7, v7, v23

    or-int/2addr v4, v7

    move/from16 v7, v26

    goto :goto_1d0

    :cond_1ce
    move/from16 v7, v23

    :goto_1d0
    and-int/lit16 v5, v4, 0xff

    move/from16 v26, v1

    and-int/lit16 v1, v4, 0x400

    if-eqz v1, :cond_1de

    add-int/lit8 v1, v19, 0x1

    .line 445
    aput v20, v16, v19

    move/from16 v19, v1

    :cond_1de
    const/16 v1, 0x33

    move-object/from16 v29, v2

    if-lt v5, v1, :cond_287

    add-int/lit8 v1, v7, 0x1

    .line 454
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const v2, 0xd800

    if-lt v7, v2, :cond_20d

    and-int/lit16 v7, v7, 0x1fff

    const/16 v31, 0xd

    :goto_1f3
    add-int/lit8 v32, v1, 0x1

    .line 458
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-lt v1, v2, :cond_208

    and-int/lit16 v1, v1, 0x1fff

    shl-int v1, v1, v31

    or-int/2addr v7, v1

    add-int/lit8 v31, v31, 0xd

    move/from16 v1, v32

    const v2, 0xd800

    goto :goto_1f3

    :cond_208
    shl-int v1, v1, v31

    or-int/2addr v7, v1

    move/from16 v1, v32

    :cond_20d
    add-int/lit8 v2, v5, -0x33

    move/from16 v31, v1

    const/16 v1, 0x9

    if-eq v2, v1, :cond_23c

    const/16 v1, 0x11

    if-ne v2, v1, :cond_21a

    goto :goto_23c

    :cond_21a
    const/16 v1, 0xc

    if-ne v2, v1, :cond_249

    .line 473
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    move-result-object v1

    sget-object v2, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    invoke-virtual {v1, v2}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22e

    and-int/lit16 v1, v4, 0x800

    if-eqz v1, :cond_249

    .line 475
    :cond_22e
    div-int/lit8 v1, v20, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v15, 0x1

    aget-object v15, v13, v15

    aput-object v15, v10, v1

    :goto_23a
    move v15, v2

    goto :goto_249

    .line 469
    :cond_23c
    :goto_23c
    div-int/lit8 v1, v20, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v15, 0x1

    aget-object v15, v13, v15

    aput-object v15, v10, v1

    goto :goto_23a

    :cond_249
    :goto_249
    mul-int/lit8 v7, v7, 0x2

    .line 481
    aget-object v1, v13, v7

    .line 482
    instance-of v2, v1, Ljava/lang/reflect/Field;

    if-eqz v2, :cond_254

    .line 483
    check-cast v1, Ljava/lang/reflect/Field;

    goto :goto_25c

    .line 485
    :cond_254
    check-cast v1, Ljava/lang/String;

    invoke-static {v14, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 490
    aput-object v1, v13, v7

    .line 493
    :goto_25c
    invoke-virtual {v9, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v1

    long-to-int v1, v1

    add-int/lit8 v7, v7, 0x1

    .line 497
    aget-object v2, v13, v7

    move/from16 v27, v1

    .line 498
    instance-of v1, v2, Ljava/lang/reflect/Field;

    if-eqz v1, :cond_26e

    .line 499
    check-cast v2, Ljava/lang/reflect/Field;

    goto :goto_276

    .line 501
    :cond_26e
    check-cast v2, Ljava/lang/String;

    invoke-static {v14, v2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 502
    aput-object v2, v13, v7

    .line 505
    :goto_276
    invoke-virtual {v9, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v1

    long-to-int v1, v1

    move-object/from16 v30, v0

    move v0, v1

    move/from16 v1, v27

    const/4 v7, 0x0

    move/from16 v27, v3

    move/from16 v3, v31

    goto/16 :goto_392

    :cond_287
    add-int/lit8 v1, v15, 0x1

    .line 508
    aget-object v2, v13, v15

    check-cast v2, Ljava/lang/String;

    invoke-static {v14, v2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    move/from16 v31, v1

    const/16 v1, 0x9

    if-eq v5, v1, :cond_29b

    const/16 v1, 0x11

    if-ne v5, v1, :cond_29f

    :cond_29b
    move/from16 v27, v3

    goto/16 :goto_30f

    :cond_29f
    const/16 v1, 0x1b

    if-eq v5, v1, :cond_2a7

    const/16 v1, 0x31

    if-ne v5, v1, :cond_2aa

    :cond_2a7
    move/from16 v27, v3

    goto :goto_302

    :cond_2aa
    const/16 v1, 0xc

    if-eq v5, v1, :cond_2e6

    const/16 v1, 0x1e

    if-eq v5, v1, :cond_2e6

    const/16 v1, 0x2c

    if-ne v5, v1, :cond_2b7

    goto :goto_2e6

    :cond_2b7
    const/16 v1, 0x32

    if-ne v5, v1, :cond_2e3

    add-int/lit8 v1, v21, 0x1

    .line 524
    aput v20, v16, v21

    .line 525
    div-int/lit8 v21, v20, 0x3

    mul-int/lit8 v21, v21, 0x2

    add-int/lit8 v27, v15, 0x2

    aget-object v28, v13, v31

    aput-object v28, v10, v21

    move/from16 v28, v1

    and-int/lit16 v1, v4, 0x800

    if-eqz v1, :cond_2dc

    add-int/lit8 v21, v21, 0x1

    add-int/lit8 v1, v15, 0x3

    .line 527
    aget-object v15, v13, v27

    aput-object v15, v10, v21

    move/from16 v27, v3

    move/from16 v21, v28

    goto :goto_31d

    :cond_2dc
    move/from16 v1, v27

    move/from16 v21, v28

    move/from16 v27, v3

    goto :goto_31d

    :cond_2e3
    move/from16 v27, v3

    goto :goto_31b

    .line 519
    :cond_2e6
    :goto_2e6
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    move-result-object v1

    move/from16 v27, v3

    sget-object v3, Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    if-eq v1, v3, :cond_2f4

    and-int/lit16 v1, v4, 0x800

    if-eqz v1, :cond_31b

    .line 521
    :cond_2f4
    div-int/lit8 v1, v20, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v15, v15, 0x2

    aget-object v3, v13, v31

    aput-object v3, v10, v1

    :goto_300
    move v1, v15

    goto :goto_31d

    .line 513
    :goto_302
    div-int/lit8 v1, v20, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v15, v15, 0x2

    aget-object v3, v13, v31

    aput-object v3, v10, v1

    goto :goto_300

    .line 510
    :goto_30f
    div-int/lit8 v1, v20, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v10, v1

    :cond_31b
    :goto_31b
    move/from16 v1, v31

    .line 531
    :goto_31d
    invoke-virtual {v9, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v2, v2

    and-int/lit16 v3, v4, 0x1000

    if-eqz v3, :cond_375

    const/16 v3, 0x11

    if-gt v5, v3, :cond_375

    add-int/lit8 v3, v7, 0x1

    .line 534
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const v15, 0xd800

    if-lt v7, v15, :cond_34f

    and-int/lit16 v7, v7, 0x1fff

    const/16 v23, 0xd

    :goto_339
    add-int/lit8 v28, v3, 0x1

    .line 538
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v15, :cond_34b

    and-int/lit16 v3, v3, 0x1fff

    shl-int v3, v3, v23

    or-int/2addr v7, v3

    add-int/lit8 v23, v23, 0xd

    move/from16 v3, v28

    goto :goto_339

    :cond_34b
    shl-int v3, v3, v23

    or-int/2addr v7, v3

    goto :goto_351

    :cond_34f
    move/from16 v28, v3

    :goto_351
    mul-int/lit8 v3, v6, 0x2

    .line 547
    div-int/lit8 v23, v7, 0x20

    add-int v3, v3, v23

    .line 548
    aget-object v15, v13, v3

    move-object/from16 v30, v0

    .line 549
    instance-of v0, v15, Ljava/lang/reflect/Field;

    if-eqz v0, :cond_363

    .line 550
    check-cast v15, Ljava/lang/reflect/Field;

    :goto_361
    move v3, v1

    goto :goto_36c

    .line 552
    :cond_363
    check-cast v15, Ljava/lang/String;

    invoke-static {v14, v15}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v15

    .line 553
    aput-object v15, v13, v3

    goto :goto_361

    .line 556
    :goto_36c
    invoke-virtual {v9, v15}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    long-to-int v0, v0

    .line 557
    rem-int/lit8 v7, v7, 0x20

    :goto_373
    move v1, v0

    goto :goto_37f

    :cond_375
    move-object/from16 v30, v0

    move v3, v1

    const v0, 0xfffff

    move/from16 v28, v7

    const/4 v7, 0x0

    goto :goto_373

    :goto_37f
    const/16 v0, 0x12

    if-lt v5, v0, :cond_38d

    const/16 v0, 0x31

    if-gt v5, v0, :cond_38d

    add-int/lit8 v0, v22, 0x1

    .line 566
    aput v2, v16, v22

    move/from16 v22, v0

    :cond_38d
    move v0, v1

    move v1, v2

    move v15, v3

    move/from16 v3, v28

    :goto_392
    add-int/lit8 v2, v20, 0x1

    .line 570
    aput v27, v29, v20

    add-int/lit8 v27, v20, 0x2

    move/from16 v28, v0

    and-int/lit16 v0, v4, 0x200

    if-eqz v0, :cond_3a1

    const/high16 v0, 0x20000000

    goto :goto_3a2

    :cond_3a1
    const/4 v0, 0x0

    :goto_3a2
    move/from16 v31, v0

    and-int/lit16 v0, v4, 0x100

    if-eqz v0, :cond_3ab

    const/high16 v0, 0x10000000

    goto :goto_3ac

    :cond_3ab
    const/4 v0, 0x0

    :goto_3ac
    or-int v0, v31, v0

    and-int/lit16 v4, v4, 0x800

    if-eqz v4, :cond_3b5

    const/high16 v4, -0x80000000

    goto :goto_3b6

    :cond_3b5
    const/4 v4, 0x0

    :goto_3b6
    or-int/2addr v0, v4

    shl-int/lit8 v4, v5, 0x14

    or-int/2addr v0, v4

    or-int/2addr v0, v1

    .line 576
    aput v0, v29, v2

    add-int/lit8 v20, v20, 0x3

    shl-int/lit8 v0, v7, 0x14

    or-int v0, v0, v28

    .line 579
    aput v0, v29, v27

    move/from16 v1, v26

    move-object/from16 v2, v29

    move-object/from16 v0, v30

    const v5, 0xd800

    goto/16 :goto_17a

    :cond_3d0
    move-object/from16 v29, v2

    .line 582
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;

    .line 587
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    move-result-object v13

    .line 588
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    move-result-object v14

    const/4 v15, 0x0

    move-object/from16 v19, p1

    move-object/from16 v20, p2

    move-object/from16 v21, p3

    move-object/from16 v22, p4

    move-object/from16 v23, p5

    move/from16 v18, v8

    move-object/from16 v9, v29

    move-object v8, v0

    invoke-direct/range {v8 .. v23}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;-><init>([I[Ljava/lang/Object;IILcom/android/server/deviceconfig/internal/protobuf/MessageLite;Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;Z[IIILcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)V

    return-object v8
.end method

.method private numberAt(I)I
    .registers 2

    .line 4652
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    aget p0, p0, p1

    return p0
.end method

.method private static offset(I)J
    .registers 3

    .line 0
    const v0, 0xfffff

    and-int/2addr p0, v0

    int-to-long v0, p0

    return-wide v0
.end method

.method private static oneofBooleanAt(Ljava/lang/Object;J)Z
    .registers 3

    .line 4742
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static oneofDoubleAt(Ljava/lang/Object;J)D
    .registers 3

    .line 4726
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0
.end method

.method private static oneofFloatAt(Ljava/lang/Object;J)F
    .registers 3

    .line 4730
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private static oneofIntAt(Ljava/lang/Object;J)I
    .registers 3

    .line 4734
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static oneofLongAt(Ljava/lang/Object;J)J
    .registers 3

    .line 4738
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method private parseMapField(Ljava/lang/Object;[BIIIJLcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I
    .registers 13

    .line 3737
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3738
    invoke-direct {p0, p5}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object p5

    .line 3739
    invoke-virtual {v0, p1, p6, p7}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 3740
    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-interface {v2, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 3742
    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-interface {v2, p5}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 3743
    iget-object v3, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-interface {v3, v2, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3744
    invoke-virtual {v0, p1, p6, p7, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v1, v2

    .line 3746
    :cond_21
    iget-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    .line 3750
    invoke-interface {p1, p5}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;

    iget-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    .line 3751
    invoke-interface {p1, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p7

    const/4 p6, 0x0

    move p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, p0

    .line 3746
    invoke-direct/range {p2 .. p8}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->decodeMapEntry([BIILcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0
.end method

.method private parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I
    .registers 28

    move/from16 v8, p6

    move/from16 v2, p7

    move-wide/from16 v3, p10

    move/from16 v9, p12

    .line 3769
    sget-object v5, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3770
    iget-object v6, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v7, v9, 0x2

    aget v6, v6, v7

    const v7, 0xfffff

    and-int/2addr v6, v7

    int-to-long v6, v6

    const/4 v10, 0x5

    const/4 v11, 0x1

    const/4 v12, 0x2

    packed-switch p9, :pswitch_data_1cc

    :cond_1b
    move/from16 v1, p3

    goto/16 :goto_1ca

    :pswitch_1f
    const/4 v3, 0x3

    if-ne v2, v3, :cond_1b

    move/from16 v10, p5

    .line 3889
    invoke-direct {p0, p1, v8, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    and-int/lit8 v2, v10, -0x8

    or-int/lit8 v6, v2, 0x4

    .line 3894
    invoke-direct {p0, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v2

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v7, p13

    .line 3892
    invoke-static/range {v1 .. v7}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/Schema;[BIIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3900
    invoke-direct {p0, p1, v8, v9, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    return v2

    :pswitch_40
    move-object/from16 v11, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_1ca

    .line 3882
    invoke-static {v11, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3883
    iget-wide v1, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v5, p1, v3, v4, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3884
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_5d
    move-object/from16 v11, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_1ca

    .line 3875
    invoke-static {v11, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3876
    iget v1, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, p1, v3, v4, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3877
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_7a
    move-object/from16 v11, p2

    move/from16 v1, p3

    move/from16 v10, p5

    move-object/from16 v13, p13

    if-nez v2, :cond_1ca

    .line 3861
    invoke-static {v11, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 3862
    iget v2, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3863
    invoke-direct {p0, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object p0

    if-eqz p0, :cond_a4

    .line 3864
    invoke-interface {p0, v2}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result p0

    if-eqz p0, :cond_97

    goto :goto_a4

    .line 3869
    :cond_97
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v10, v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return v1

    .line 3865
    :cond_a4
    :goto_a4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v5, p1, v3, v4, p0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3866
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v1

    :pswitch_af
    move-object/from16 v11, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-ne v2, v12, :cond_1ca

    .line 3854
    invoke-static {v11, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3855
    iget-object v1, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v5, p1, v3, v4, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3856
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_c4
    move-object/from16 v11, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-ne v2, v12, :cond_1ca

    .line 3845
    invoke-direct {p0, p1, v8, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 3848
    invoke-direct {p0, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object v3, v11

    move-object v6, v13

    .line 3847
    invoke-static/range {v1 .. v6}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/Schema;[BIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3849
    invoke-direct {p0, p1, v8, v9, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    return v2

    :pswitch_e2
    move-object/from16 p0, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-ne v2, v12, :cond_1ca

    .line 3827
    invoke-static {p0, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 3828
    iget v2, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    if-nez v2, :cond_f8

    .line 3830
    const-string p0, ""

    invoke-virtual {v5, p1, v3, v4, p0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_117

    :cond_f8
    const/high16 v9, 0x20000000

    and-int v9, p8, v9

    if-eqz v9, :cond_10c

    add-int v9, v1, v2

    .line 3833
    invoke-static {p0, v1, v9}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v9

    if-eqz v9, :cond_107

    goto :goto_10c

    .line 3834
    :cond_107
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 3836
    :cond_10c
    :goto_10c
    new-instance v9, Ljava/lang/String;

    sget-object v10, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, p0, v1, v2, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 3837
    invoke-virtual {v5, p1, v3, v4, v9}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/2addr v1, v2

    .line 3840
    :goto_117
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v1

    :pswitch_11b
    move-object/from16 p0, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_1ca

    .line 3820
    invoke-static {p0, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3821
    iget-wide v1, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v9, 0x0

    cmp-long v1, v1, v9

    if-eqz v1, :cond_130

    goto :goto_131

    :cond_130
    const/4 v11, 0x0

    :goto_131
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v5, p1, v3, v4, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3822
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_13c
    move-object/from16 p0, p2

    move/from16 v1, p3

    if-ne v2, v10, :cond_1ca

    .line 3813
    invoke-static/range {p2 .. p3}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v5, p1, v3, v4, p0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 p0, v1, 0x4

    .line 3815
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_153
    move-object/from16 p0, p2

    move/from16 v1, p3

    if-ne v2, v11, :cond_1ca

    .line 3805
    invoke-static/range {p2 .. p3}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v5, p1, v3, v4, p0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 p0, v1, 0x8

    .line 3807
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_16a
    move-object/from16 p0, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_1ca

    .line 3797
    invoke-static {p0, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3798
    iget v1, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, p1, v3, v4, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3799
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_183
    move-object/from16 p0, p2

    move/from16 v1, p3

    move-object/from16 v13, p13

    if-nez v2, :cond_1ca

    .line 3789
    invoke-static {p0, v1, v13}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 3790
    iget-wide v1, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v5, p1, v3, v4, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3791
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_19c
    move-object/from16 p0, p2

    move/from16 v1, p3

    if-ne v2, v10, :cond_1ca

    .line 3781
    invoke-static/range {p2 .. p3}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v5, p1, v3, v4, p0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 p0, v1, 0x4

    .line 3783
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :pswitch_1b3
    move-object/from16 p0, p2

    move/from16 v1, p3

    if-ne v2, v11, :cond_1ca

    .line 3774
    invoke-static/range {p2 .. p3}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {v5, p1, v3, v4, p0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 p0, v1, 0x8

    .line 3776
    invoke-virtual {v5, p1, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return p0

    :cond_1ca
    :goto_1ca
    return v1

    nop

    :pswitch_data_1cc
    .packed-switch 0x33
        :pswitch_1b3
        :pswitch_19c
        :pswitch_183
        :pswitch_183
        :pswitch_16a
        :pswitch_153
        :pswitch_13c
        :pswitch_11b
        :pswitch_e2
        :pswitch_c4
        :pswitch_af
        :pswitch_16a
        :pswitch_7a
        :pswitch_13c
        :pswitch_153
        :pswitch_5d
        :pswitch_40
        :pswitch_1f
    .end packed-switch
.end method

.method private parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I
    .registers 23

    move/from16 v1, p8

    move-wide/from16 v2, p12

    .line 3576
    sget-object v4, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    .line 3577
    invoke-interface {v5}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v6

    const/4 v7, 0x2

    if-nez v6, :cond_24

    .line 3578
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_1c

    const/16 v6, 0xa

    goto :goto_1d

    :cond_1c
    mul-int/2addr v6, v7

    .line 3580
    :goto_1d
    invoke-interface {v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    move-result-object v5

    .line 3582
    invoke-virtual {v4, p1, v2, v3, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_24
    move-object v6, v5

    const/4 v2, 0x1

    const/4 v3, 0x5

    packed-switch p11, :pswitch_data_1ac

    goto/16 :goto_1ab

    :pswitch_2c
    const/4 p1, 0x3

    if-ne p7, p1, :cond_1ab

    .line 3713
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p0

    move-object p6, p0

    move-object/from16 p8, p2

    move/from16 p9, p3

    move/from16 p10, p4

    move p7, p5

    move-object/from16 p12, p14

    move-object/from16 p11, v6

    .line 3712
    invoke-static/range {p6 .. p12}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeGroupList(Lcom/android/server/deviceconfig/internal/protobuf/Schema;I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_44
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_4d

    .line 3704
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedSInt64List([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_4d
    if-nez p7, :cond_1ab

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3706
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeSInt64List(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_5e
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_67

    .line 3696
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedSInt32List([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_67
    if-nez p7, :cond_1ab

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3698
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeSInt32List(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_78
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_81

    .line 3679
    invoke-static {p2, p3, v6, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    goto :goto_8c

    :cond_81
    if-nez p7, :cond_1ab

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v7, v2

    move v2, p5

    .line 3681
    invoke-static/range {v2 .. v7}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3689
    :goto_8c
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object p3

    const/4 p4, 0x0

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-object/from16 p12, p0

    move-object p7, p1

    move-object/from16 p10, p3

    move-object/from16 p11, p4

    move/from16 p8, p6

    move-object/from16 p9, v6

    .line 3685
    invoke-static/range {p7 .. p12}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    return p2

    :pswitch_a2
    if-ne p7, v7, :cond_1ab

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, p14

    move-object/from16 p10, v6

    .line 3673
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeBytesList(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_b3
    if-ne p7, v7, :cond_1ab

    .line 3662
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p0

    move-object p6, p0

    move-object/from16 p8, p2

    move/from16 p9, p3

    move/from16 p10, p4

    move p7, p5

    move-object/from16 p12, p14

    move-object/from16 p11, v6

    .line 3661
    invoke-static/range {p6 .. p12}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/deviceconfig/internal/protobuf/Schema;I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_ca
    if-ne p7, v7, :cond_1ab

    const-wide/32 p0, 0x20000000

    and-long p0, p9, p0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_e6

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, p14

    move-object/from16 p10, v6

    .line 3652
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeStringList(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_e6
    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, p14

    move-object/from16 p10, v6

    .line 3654
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeStringListRequireUtf8(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_f5
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_fe

    .line 3644
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedBoolList([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_fe
    if-nez p7, :cond_1ab

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3646
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeBoolList(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_10f
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_118

    .line 3636
    invoke-static {p2, p3, v6, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedFixed32List([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_118
    if-ne p7, v3, :cond_1ab

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, v2

    move-object/from16 p10, v6

    .line 3638
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFixed32List(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_129
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_132

    .line 3626
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedFixed64List([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_132
    if-ne p7, v2, :cond_1ab

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3628
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFixed64List(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_143
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_14c

    .line 3616
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_14c
    if-nez p7, :cond_1ab

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3618
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_15d
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_166

    .line 3606
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedVarint64List([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_166
    if-nez p7, :cond_1ab

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3608
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint64List(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_177
    move-object/from16 v2, p14

    if-ne p7, v7, :cond_180

    .line 3596
    invoke-static {p2, p3, v6, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedFloatList([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_180
    if-ne p7, v3, :cond_1ab

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p11, v2

    move-object/from16 p10, v6

    .line 3598
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFloatList(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :pswitch_191
    move-object/from16 p0, p14

    if-ne p7, v7, :cond_19a

    .line 3588
    invoke-static {p2, p3, v6, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodePackedDoubleList([BILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_19a
    if-ne p7, v2, :cond_1ab

    move-object/from16 p11, p0

    move-object p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move p6, p5

    move-object/from16 p10, v6

    .line 3590
    invoke-static/range {p6 .. p11}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeDoubleList(I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0

    :cond_1ab
    :goto_1ab
    return p3

    :pswitch_data_1ac
    .packed-switch 0x12
        :pswitch_191
        :pswitch_177
        :pswitch_15d
        :pswitch_15d
        :pswitch_143
        :pswitch_129
        :pswitch_10f
        :pswitch_f5
        :pswitch_ca
        :pswitch_b3
        :pswitch_a2
        :pswitch_143
        :pswitch_78
        :pswitch_10f
        :pswitch_129
        :pswitch_5e
        :pswitch_44
        :pswitch_191
        :pswitch_177
        :pswitch_15d
        :pswitch_15d
        :pswitch_143
        :pswitch_129
        :pswitch_10f
        :pswitch_f5
        :pswitch_143
        :pswitch_78
        :pswitch_10f
        :pswitch_129
        :pswitch_5e
        :pswitch_44
        :pswitch_2c
    .end packed-switch
.end method

.method private positionForFieldNumber(I)I
    .registers 3

    .line 4848
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_e

    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_e

    const/4 v0, 0x0

    .line 4849
    invoke-direct {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result p0

    return p0

    :cond_e
    const/4 p0, -0x1

    return p0
.end method

.method private positionForFieldNumber(II)I
    .registers 4

    .line 4855
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_d

    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_d

    .line 4856
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method private presenceMaskAndOffsetAt(I)I
    .registers 2

    .line 4660
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 p1, p1, 0x2

    aget p0, p0, p1

    return p0
.end method

.method private static reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 7

    .line 602
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    .line 606
    :catch_5
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    .line 607
    array-length v1, v0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    .line 608
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    return-object v3

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 615
    :cond_1d
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Field "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found. Known fields are "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 621
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private setFieldPresent(Ljava/lang/Object;I)V
    .registers 7

    .line 4819
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p2, 0xfffff

    and-int/2addr p2, p0

    int-to-long v0, p2

    const-wide/32 v2, 0xfffff

    cmp-long p2, v0, v2

    if-nez p2, :cond_11

    return-void

    :cond_11
    ushr-int/lit8 p0, p0, 0x14

    const/4 p2, 0x1

    shl-int p0, p2, p0

    .line 4828
    invoke-static {p1, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result p2

    or-int/2addr p0, p2

    .line 4825
    invoke-static {p1, v0, v1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    return-void
.end method

.method private setOneofPresent(Ljava/lang/Object;II)V
    .registers 6

    .line 4843
    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result p0

    const p3, 0xfffff

    and-int/2addr p0, p3

    int-to-long v0, p0

    .line 4844
    invoke-static {p1, v0, v1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    return-void
.end method

.method private slowPositionForFieldNumber(II)I
    .registers 7

    .line 4862
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    div-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, -0x1

    :goto_7
    if-gt p2, v0, :cond_20

    add-int v1, v0, p2

    ushr-int/lit8 v1, v1, 0x1

    mul-int/lit8 v2, v1, 0x3

    .line 4867
    invoke-direct {p0, v2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    if-ne p1, v3, :cond_16

    return v2

    :cond_16
    if-ge p1, v3, :cond_1c

    add-int/lit8 v1, v1, -0x1

    move v0, v1

    goto :goto_7

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    move p2, v1

    goto :goto_7

    :cond_20
    const/4 p0, -0x1

    return p0
.end method

.method private storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 7

    .line 4269
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4270
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    return-void
.end method

.method private storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    .registers 8

    .line 4296
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4297
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    return-void
.end method

.method private static type(I)I
    .registers 2

    .line 0
    const/high16 v0, 0xff00000

    and-int/2addr p0, v0

    ushr-int/lit8 p0, p0, 0x14

    return p0
.end method

.method private typeAndOffsetAt(I)I
    .registers 2

    .line 4656
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 p1, p1, 0x1

    aget p0, p0, p1

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 7

    .line 802
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_11

    .line 804
    invoke-direct {p0, p1, p2, v2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->equals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_e

    return v1

    :cond_e
    add-int/lit8 v2, v2, 0x3

    goto :goto_5

    .line 809
    :cond_11
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 810
    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    invoke-virtual {v2, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 811
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    return v1

    .line 815
    :cond_24
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_39

    .line 816
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;

    move-result-object p1

    .line 817
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    invoke-virtual {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;

    move-result-object p0

    .line 818
    invoke-virtual {p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_39
    const/4 p0, 0x1

    return p0
.end method

.method public hashCode(Ljava/lang/Object;)I
    .registers 10

    .line 956
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v1, v0, :cond_22d

    .line 958
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3

    .line 959
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result v4

    .line 961
    invoke-static {v3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    .line 963
    invoke-static {v3}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->type(I)I

    move-result v3

    const/16 v7, 0x25

    packed-switch v3, :pswitch_data_24c

    goto/16 :goto_229

    .line 1163
    :pswitch_1e
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    .line 1164
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    mul-int/lit8 v2, v2, 0x35

    .line 1165
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_2e
    add-int/2addr v2, v3

    goto/16 :goto_229

    .line 1158
    :pswitch_31
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1159
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto :goto_2e

    .line 1153
    :pswitch_42
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1154
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1148
    :pswitch_4f
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1149
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto :goto_2e

    .line 1143
    :pswitch_60
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1144
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1138
    :pswitch_6d
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1139
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1133
    :pswitch_7a
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1134
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_2e

    .line 1128
    :pswitch_87
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1129
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_2e

    .line 1122
    :pswitch_98
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    .line 1123
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    mul-int/lit8 v2, v2, 0x35

    .line 1124
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_2e

    .line 1116
    :pswitch_a9
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1118
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 1111
    :pswitch_bd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1112
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashBoolean(Z)I

    move-result v3

    goto/16 :goto_2e

    .line 1106
    :pswitch_cf
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1107
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    .line 1101
    :pswitch_dd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1102
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1096
    :pswitch_ef
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1097
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    .line 1091
    :pswitch_fd
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1092
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1086
    :pswitch_10f
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1087
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    .line 1081
    :pswitch_121
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1082
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto/16 :goto_2e

    .line 1074
    :pswitch_133
    invoke-direct {p0, p1, v4, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_229

    mul-int/lit8 v2, v2, 0x35

    .line 1077
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_149
    mul-int/lit8 v2, v2, 0x35

    .line 1071
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    :pswitch_155
    mul-int/lit8 v2, v2, 0x35

    .line 1068
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 1029
    :pswitch_161
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_16b

    .line 1031
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v7

    :cond_16b
    :goto_16b
    mul-int/lit8 v2, v2, 0x35

    add-int/2addr v2, v7

    goto/16 :goto_229

    :pswitch_170
    mul-int/lit8 v2, v2, 0x35

    .line 1023
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_17c
    mul-int/lit8 v2, v2, 0x35

    .line 1020
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_184
    mul-int/lit8 v2, v2, 0x35

    .line 1017
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_190
    mul-int/lit8 v2, v2, 0x35

    .line 1014
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_198
    mul-int/lit8 v2, v2, 0x35

    .line 1011
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1a0
    mul-int/lit8 v2, v2, 0x35

    .line 1008
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1a8
    mul-int/lit8 v2, v2, 0x35

    .line 1005
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    .line 997
    :pswitch_1b4
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_16b

    .line 999
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v7

    goto :goto_16b

    :pswitch_1bf
    mul-int/lit8 v2, v2, 0x35

    .line 992
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1cd
    mul-int/lit8 v2, v2, 0x35

    .line 989
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashBoolean(Z)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1d9
    mul-int/lit8 v2, v2, 0x35

    .line 986
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1e1
    mul-int/lit8 v2, v2, 0x35

    .line 983
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1ed
    mul-int/lit8 v2, v2, 0x35

    .line 980
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_1f5
    mul-int/lit8 v2, v2, 0x35

    .line 977
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_201
    mul-int/lit8 v2, v2, 0x35

    .line 974
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_20d
    mul-int/lit8 v2, v2, 0x35

    .line 971
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto/16 :goto_2e

    :pswitch_219
    mul-int/lit8 v2, v2, 0x35

    .line 968
    invoke-static {p1, v5, v6}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    .line 967
    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashLong(J)I

    move-result v3

    goto/16 :goto_2e

    :cond_229
    :goto_229
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_5

    :cond_22d
    mul-int/lit8 v2, v2, 0x35

    .line 1174
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v2, v0

    .line 1176
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_24b

    mul-int/lit8 v2, v2, 0x35

    .line 1177
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;->hashCode()I

    move-result p0

    add-int/2addr v2, p0

    :cond_24b
    return v2

    :pswitch_data_24c
    .packed-switch 0x0
        :pswitch_219
        :pswitch_20d
        :pswitch_201
        :pswitch_1f5
        :pswitch_1ed
        :pswitch_1e1
        :pswitch_1d9
        :pswitch_1cd
        :pswitch_1bf
        :pswitch_1b4
        :pswitch_1a8
        :pswitch_1a0
        :pswitch_198
        :pswitch_190
        :pswitch_184
        :pswitch_17c
        :pswitch_170
        :pswitch_161
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_155
        :pswitch_149
        :pswitch_133
        :pswitch_121
        :pswitch_10f
        :pswitch_fd
        :pswitch_ef
        :pswitch_dd
        :pswitch_cf
        :pswitch_bd
        :pswitch_a9
        :pswitch_98
        :pswitch_87
        :pswitch_7a
        :pswitch_6d
        :pswitch_60
        :pswitch_4f
        :pswitch_42
        :pswitch_31
        :pswitch_1e
    .end packed-switch
.end method

.method public final isInitialized(Ljava/lang/Object;)Z
    .registers 16

    const v0, 0xfffff

    const/4 v1, 0x0

    move v3, v0

    move v2, v1

    move v4, v2

    .line 4485
    :goto_7
    iget v5, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v6, 0x1

    if-ge v2, v5, :cond_9c

    .line 4486
    iget-object v5, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->intArray:[I

    aget v9, v5, v2

    .line 4487
    invoke-direct {p0, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 4488
    invoke-direct {p0, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v13

    .line 4490
    iget-object v7, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v8, v9, 0x2

    aget v7, v7, v8

    and-int v8, v7, v0

    ushr-int/lit8 v7, v7, 0x14

    shl-int v12, v6, v7

    if-eq v8, v3, :cond_32

    if-eq v8, v0, :cond_2f

    .line 4496
    sget-object v3, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v6, v8

    invoke-virtual {v3, p1, v6, v7}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    :cond_2f
    move v11, v4

    move v10, v8

    goto :goto_34

    :cond_32
    move v10, v3

    move v11, v4

    .line 4500
    :goto_34
    invoke-static {v13}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isRequired(I)Z

    move-result v3

    move-object v7, p0

    move-object v8, p1

    if-eqz v3, :cond_43

    .line 4501
    invoke-direct/range {v7 .. v12}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p0

    if-nez p0, :cond_43

    return v1

    .line 4510
    :cond_43
    invoke-static {v13}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->type(I)I

    move-result p0

    const/16 p1, 0x9

    if-eq p0, p1, :cond_83

    const/16 p1, 0x11

    if-eq p0, p1, :cond_83

    const/16 p1, 0x1b

    if-eq p0, p1, :cond_7c

    const/16 p1, 0x3c

    if-eq p0, p1, :cond_6b

    const/16 p1, 0x44

    if-eq p0, p1, :cond_6b

    const/16 p1, 0x31

    if-eq p0, p1, :cond_7c

    const/16 p1, 0x32

    if-eq p0, p1, :cond_64

    goto :goto_94

    .line 4533
    :cond_64
    invoke-direct {v7, v8, v13, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMapInitialized(Ljava/lang/Object;II)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4527
    :cond_6b
    invoke-direct {v7, v8, v5, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result p0

    if-eqz p0, :cond_94

    .line 4528
    invoke-direct {v7, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p0

    invoke-static {v8, v13, p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/protobuf/Schema;)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4521
    :cond_7c
    invoke-direct {v7, v8, v13, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isListInitialized(Ljava/lang/Object;II)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    .line 4513
    :cond_83
    invoke-direct/range {v7 .. v12}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p0

    if-eqz p0, :cond_94

    .line 4515
    invoke-direct {v7, v9}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p0

    invoke-static {v8, v13, p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/protobuf/Schema;)Z

    move-result p0

    if-nez p0, :cond_94

    return v1

    :cond_94
    :goto_94
    add-int/lit8 v2, v2, 0x1

    move-object p0, v7

    move-object p1, v8

    move v3, v10

    move v4, v11

    goto/16 :goto_7

    :cond_9c
    move-object v7, p0

    move-object v8, p1

    .line 4542
    iget-boolean p0, v7, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz p0, :cond_af

    .line 4543
    iget-object p0, v7, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    invoke-virtual {p0, v8}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;->isInitialized()Z

    move-result p0

    if-nez p0, :cond_af

    return v1

    :cond_af
    return v6
.end method

.method public makeImmutable(Ljava/lang/Object;)V
    .registers 9

    .line 4308
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_8e

    .line 4314
    :cond_8
    instance-of v0, p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_18

    .line 4315
    move-object v0, p1

    check-cast v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    .line 4316
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->clearMemoizedSerializedSize()V

    .line 4317
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->clearMemoizedHashCode()V

    .line 4318
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 4321
    :cond_18
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    const/4 v1, 0x0

    :goto_1c
    if-ge v1, v0, :cond_80

    .line 4323
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    .line 4324
    invoke-static {v2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 4325
    invoke-static {v2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->type(I)I

    move-result v2

    const/16 v5, 0x9

    if-eq v2, v5, :cond_6a

    const/16 v5, 0x3c

    if-eq v2, v5, :cond_52

    const/16 v5, 0x44

    if-eq v2, v5, :cond_52

    packed-switch v2, :pswitch_data_90

    goto :goto_7d

    .line 4374
    :pswitch_3a
    sget-object v2, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_7d

    .line 4376
    iget-object v6, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    invoke-interface {v6, v5}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;->toImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, p1, v3, v4, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_7d

    .line 4370
    :pswitch_4c
    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

    invoke-virtual {v2, p1, v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;->makeImmutableListAt(Ljava/lang/Object;J)V

    goto :goto_7d

    .line 4334
    :cond_52
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-direct {p0, p1, v2, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 4335
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v2

    sget-object v5, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    goto :goto_7d

    .line 4328
    :cond_6a
    :pswitch_6a
    invoke-direct {p0, p1, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 4329
    invoke-direct {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v2

    sget-object v5, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    :cond_7d
    :goto_7d
    add-int/lit8 v1, v1, 0x3

    goto :goto_1c

    .line 4382
    :cond_80
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 4383
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_8e

    .line 4384
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;->makeImmutable(Ljava/lang/Object;)V

    :cond_8e
    :goto_8e
    return-void

    nop

    :pswitch_data_90
    .packed-switch 0x11
        :pswitch_6a
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_3a
    .end packed-switch
.end method

.method public mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1185
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 1187
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    .line 1189
    :goto_7
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    array-length v1, v1

    if-ge v0, v1, :cond_12

    .line 1191
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V

    add-int/lit8 v0, v0, 0x3

    goto :goto_7

    .line 1194
    :cond_12
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    invoke-static {v0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1196
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_20

    .line 1197
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->extensionSchema:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->mergeExtensions(Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_20
    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;[BIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)V
    .registers 13

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 4303
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    return-void
.end method

.method public newInstance()Ljava/lang/Object;
    .registers 2

    .line 797
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;->newInstance(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method parseMessage(Ljava/lang/Object;[BIIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I
    .registers 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move/from16 v15, p5

    move-object/from16 v7, p6

    .line 3938
    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 3939
    sget-object v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    const/16 v16, 0x0

    const/4 v11, -0x1

    move/from16 v3, p3

    move v5, v11

    move/from16 v6, v16

    move v12, v6

    move v13, v12

    const v8, 0xfffff

    :goto_1e
    if-ge v3, v4, :cond_45b

    add-int/lit8 v13, v3, 0x1

    .line 3946
    aget-byte v3, v2, v3

    if-gez v3, :cond_2c

    .line 3948
    invoke-static {v3, v2, v13, v7}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v13

    .line 3949
    iget v3, v7, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    :cond_2c
    move/from16 v25, v13

    move v13, v3

    move/from16 v3, v25

    ushr-int/lit8 v14, v13, 0x3

    and-int/lit8 v7, v13, 0x7

    const v17, 0xfffff

    const/4 v10, 0x3

    if-le v14, v5, :cond_41

    .line 3954
    div-int/2addr v6, v10

    invoke-direct {v0, v14, v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->positionForFieldNumber(II)I

    move-result v5

    goto :goto_45

    .line 3956
    :cond_41
    invoke-direct {v0, v14}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->positionForFieldNumber(I)I

    move-result v5

    :goto_45
    if-ne v5, v11, :cond_58

    move v2, v3

    move/from16 v17, v8

    move-object/from16 v24, v9

    move/from16 v19, v11

    move/from16 v21, v14

    move/from16 v8, v16

    move-object v9, v0

    move v0, v13

    :goto_54
    move-object/from16 v13, p6

    goto/16 :goto_40e

    .line 3963
    :cond_58
    iget-object v6, v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v18, v5, 0x1

    aget v6, v6, v18

    move/from16 v18, v11

    .line 3964
    invoke-static {v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->type(I)I

    move-result v11

    move/from16 v19, v3

    .line 3965
    invoke-static {v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/16 v10, 0x11

    if-gt v11, v10, :cond_2f5

    .line 3968
    iget-object v10, v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v20, v5, 0x2

    aget v10, v10, v20

    ushr-int/lit8 v20, v10, 0x14

    const/4 v2, 0x1

    shl-int v20, v2, v20

    and-int v10, v10, v17

    if-eq v10, v8, :cond_95

    move/from16 v21, v14

    move/from16 v14, v17

    move-wide/from16 v22, v3

    if-eq v8, v14, :cond_89

    int-to-long v2, v8

    .line 3975
    invoke-virtual {v9, v1, v2, v3, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_89
    if-ne v10, v14, :cond_8e

    move/from16 v2, v16

    goto :goto_93

    :cond_8e
    int-to-long v2, v10

    .line 3983
    invoke-virtual {v9, v1, v2, v3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    :goto_93
    move v12, v2

    goto :goto_9c

    :cond_95
    move-wide/from16 v22, v3

    move/from16 v21, v14

    move/from16 v14, v17

    move v10, v8

    :goto_9c
    const/4 v2, 0x5

    packed-switch v11, :pswitch_data_4a8

    move-object/from16 v8, p6

    move v11, v5

    :goto_a3
    move-object v3, v9

    move/from16 v14, v19

    move-object/from16 v9, p2

    goto/16 :goto_2e8

    :pswitch_aa
    const/4 v2, 0x3

    if-ne v7, v2, :cond_dd

    .line 4117
    invoke-direct {v0, v1, v5}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    shl-int/lit8 v3, v21, 0x3

    or-int/lit8 v7, v3, 0x4

    .line 4122
    invoke-direct {v0, v5}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v3

    move-object/from16 v4, p2

    move/from16 v6, p4

    move-object/from16 v8, p6

    move v11, v5

    move/from16 v5, v19

    .line 4120
    invoke-static/range {v2 .. v8}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/Schema;[BIIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object/from16 v25, v4

    move-object v4, v2

    move-object v2, v8

    move-object/from16 v8, v25

    .line 4128
    invoke-direct {v0, v1, v11, v4}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    or-int v12, v12, v20

    move/from16 v4, p4

    move-object v7, v2

    move-object v2, v8

    :goto_d5
    move v8, v10

    move v6, v11

    move/from16 v11, v18

    move/from16 v5, v21

    goto/16 :goto_1e

    :cond_dd
    move v11, v5

    move-object/from16 v8, p6

    goto :goto_a3

    :pswitch_e1
    move-object/from16 v8, p2

    move-object/from16 v2, p6

    move v11, v5

    move/from16 v3, v19

    if-nez v7, :cond_112

    .line 4107
    invoke-static {v8, v3, v2}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 4108
    iget-wide v3, v2, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->long1:J

    .line 4109
    invoke-static {v3, v4}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    move-object v3, v2

    move-object v2, v1

    move-object v1, v9

    move-object v9, v3

    move-wide/from16 v3, v22

    .line 4108
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v25, v2

    move-object v2, v1

    move-object/from16 v1, v25

    or-int v12, v12, v20

    move/from16 v4, p4

    move v3, v7

    :goto_107
    move-object v7, v9

    move v6, v11

    move/from16 v11, v18

    move/from16 v5, v21

    move-object v9, v2

    move-object v2, v8

    :goto_10f
    move v8, v10

    goto/16 :goto_1e

    :cond_112
    move-object/from16 v25, v9

    move-object v9, v2

    move-object/from16 v2, v25

    :cond_117
    move-object v14, v9

    move-object v9, v8

    move-object v8, v14

    move v14, v3

    :cond_11b
    :goto_11b
    move-object v3, v2

    goto/16 :goto_2e8

    :pswitch_11e
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    move-wide/from16 v4, v22

    move-object/from16 v9, p6

    if-nez v7, :cond_117

    .line 4098
    invoke-static {v8, v3, v9}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4099
    iget v6, v9, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4100
    invoke-static {v6}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v6

    .line 4099
    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_137
    or-int v12, v12, v20

    :goto_139
    move/from16 v4, p4

    goto :goto_107

    :pswitch_13c
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    move-wide/from16 v4, v22

    move-object/from16 v9, p6

    if-nez v7, :cond_117

    .line 4079
    invoke-static {v8, v3, v9}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4080
    iget v7, v9, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4081
    invoke-direct {v0, v11}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object v14

    .line 4082
    invoke-static {v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isLegacyEnumIsClosed(I)Z

    move-result v6

    if-eqz v6, :cond_16e

    if-eqz v14, :cond_16e

    .line 4084
    invoke-interface {v14, v7}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v6

    if-eqz v6, :cond_161

    goto :goto_16e

    .line 4091
    :cond_161
    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v4

    int-to-long v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    goto :goto_139

    .line 4086
    :cond_16e
    :goto_16e
    invoke-virtual {v2, v1, v4, v5, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_137

    :pswitch_172
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    move-wide/from16 v4, v22

    const/4 v14, 0x2

    move-object/from16 v9, p6

    if-ne v7, v14, :cond_117

    .line 4071
    invoke-static {v8, v3, v9}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4072
    iget-object v6, v9, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_137

    :pswitch_189
    move-object/from16 v8, p2

    move v11, v5

    move-object v2, v9

    move/from16 v3, v19

    const/4 v14, 0x2

    move-object/from16 v9, p6

    if-ne v7, v14, :cond_1bf

    move-object v4, v1

    .line 4060
    invoke-direct {v0, v4, v11}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    .line 4063
    invoke-direct {v0, v11}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v2

    move-object v6, v4

    move v4, v3

    move-object v3, v8

    move-object v8, v6

    move-object v6, v9

    move-object v9, v5

    move/from16 v5, p4

    .line 4062
    invoke-static/range {v1 .. v6}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/Schema;[BIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v4, v1

    move-object v1, v3

    move-object v3, v6

    .line 4064
    invoke-direct {v0, v8, v11, v4}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_1b0
    or-int v12, v12, v20

    move/from16 v4, p4

    move-object v7, v3

    move v6, v11

    move/from16 v11, v18

    move/from16 v5, v21

    move v3, v2

    move-object v2, v1

    move-object v1, v8

    goto/16 :goto_10f

    :cond_1bf
    move-object/from16 v25, v8

    move-object v8, v1

    move-object/from16 v1, v25

    move-object/from16 v25, v9

    move-object v9, v2

    move v2, v3

    move-object/from16 v3, v25

    :cond_1ca
    move-object v14, v9

    move-object v9, v1

    move-object v1, v8

    move-object v8, v3

    move-object v3, v14

    move v14, v2

    goto/16 :goto_2e8

    :pswitch_1d2
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v2, v19

    move-wide/from16 v4, v22

    const/4 v14, 0x2

    move-object/from16 v1, p2

    if-ne v7, v14, :cond_1ca

    .line 4048
    invoke-static {v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v6

    if-eqz v6, :cond_1ea

    .line 4049
    invoke-static {v1, v2, v3}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeStringRequireUtf8([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    goto :goto_1ee

    .line 4051
    :cond_1ea
    invoke-static {v1, v2, v3}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeString([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 4053
    :goto_1ee
    iget-object v6, v3, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v9, v8, v4, v5, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_1b0

    :pswitch_1f4
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v2, v19

    move-wide/from16 v5, v22

    move-object/from16 v1, p2

    if-nez v7, :cond_1ca

    .line 4040
    invoke-static {v1, v2, v3}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-wide/from16 v22, v5

    .line 4041
    iget-wide v4, v3, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_212

    const/4 v4, 0x1

    :goto_20f
    move-wide/from16 v5, v22

    goto :goto_215

    :cond_212
    move/from16 v4, v16

    goto :goto_20f

    :goto_215
    invoke-static {v8, v5, v6, v4}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    goto :goto_1b0

    :pswitch_219
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v14, v19

    move-wide/from16 v5, v22

    move-object/from16 v1, p2

    if-ne v7, v2, :cond_22f

    .line 4032
    invoke-static {v1, v14}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v2

    invoke-virtual {v9, v8, v5, v6, v2}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-int/lit8 v2, v14, 0x4

    goto :goto_1b0

    :cond_22f
    move-object/from16 v25, v9

    move-object v9, v1

    move-object v1, v8

    move-object v8, v3

    move-object/from16 v3, v25

    goto/16 :goto_2e8

    :pswitch_238
    move-object/from16 v3, p6

    move-object v8, v1

    move v11, v5

    move/from16 v14, v19

    move-wide/from16 v5, v22

    const/4 v4, 0x1

    move-object/from16 v1, p2

    if-ne v7, v4, :cond_266

    move-wide/from16 v22, v5

    .line 4023
    invoke-static {v1, v14}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    move-object v2, v9

    move-object v9, v1

    move-object v1, v2

    move-object v2, v8

    move-object v8, v3

    move-wide/from16 v3, v22

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v25, v2

    move-object v2, v1

    move-object/from16 v1, v25

    add-int/lit8 v3, v14, 0x8

    or-int v12, v12, v20

    move-object v4, v9

    move-object v9, v2

    move-object v2, v4

    :goto_261
    move/from16 v4, p4

    :goto_263
    move-object v7, v8

    goto/16 :goto_d5

    :cond_266
    move-object v2, v9

    move-object v9, v1

    move-object v1, v8

    move-object v8, v3

    goto/16 :goto_11b

    :pswitch_26c
    move-object/from16 v8, p6

    move v11, v5

    move-object v2, v9

    move/from16 v14, v19

    move-wide/from16 v3, v22

    move-object/from16 v9, p2

    if-nez v7, :cond_11b

    .line 4014
    invoke-static {v9, v14, v8}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 4015
    iget v6, v8, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v2, v1, v3, v4, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v12, v12, v20

    move-object v3, v9

    move-object v9, v2

    move-object v2, v3

    move/from16 v4, p4

    move v3, v5

    goto :goto_263

    :pswitch_28a
    move-object/from16 v8, p6

    move v11, v5

    move-object v2, v9

    move/from16 v14, v19

    move-wide/from16 v3, v22

    move-object/from16 v9, p2

    if-nez v7, :cond_11b

    .line 4005
    invoke-static {v9, v14, v8}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 4006
    iget-wide v5, v8, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->long1:J

    move-object/from16 v25, v2

    move-object v2, v1

    move-object/from16 v1, v25

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object v3, v1

    move-object v1, v2

    or-int v12, v12, v20

    move/from16 v4, p4

    move-object v2, v9

    move v6, v11

    move/from16 v11, v18

    move/from16 v5, v21

    move-object v9, v3

    move v3, v7

    move-object v7, v8

    goto/16 :goto_10f

    :pswitch_2b5
    move-object/from16 v8, p6

    move v11, v5

    move-object v3, v9

    move/from16 v14, v19

    move-wide/from16 v4, v22

    move-object/from16 v9, p2

    if-ne v7, v2, :cond_2e8

    .line 3996
    invoke-static {v9, v14}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v2

    invoke-static {v1, v4, v5, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    add-int/lit8 v2, v14, 0x4

    :goto_2ca
    or-int v12, v12, v20

    move-object v4, v3

    move v3, v2

    move-object v2, v9

    move-object v9, v4

    goto :goto_261

    :pswitch_2d1
    move-object/from16 v8, p6

    move v11, v5

    move-object v3, v9

    move/from16 v14, v19

    move-wide/from16 v4, v22

    const/4 v2, 0x1

    move-object/from16 v9, p2

    if-ne v7, v2, :cond_2e8

    .line 3988
    invoke-static {v9, v14}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v6

    invoke-static {v1, v4, v5, v6, v7}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    add-int/lit8 v2, v14, 0x8

    goto :goto_2ca

    :cond_2e8
    :goto_2e8
    move-object v9, v0

    move-object/from16 v24, v3

    move/from16 v17, v10

    move v0, v13

    move v2, v14

    move/from16 v19, v18

    move-object v13, v8

    move v8, v11

    goto/16 :goto_40e

    :cond_2f5
    move v10, v8

    move/from16 v21, v14

    move/from16 v14, v19

    move v8, v5

    move-wide v4, v3

    move-object v3, v9

    move-object/from16 v9, p2

    const/16 v2, 0x1b

    if-ne v11, v2, :cond_351

    const/4 v2, 0x2

    if-ne v7, v2, :cond_345

    .line 4139
    invoke-virtual {v3, v1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    .line 4140
    invoke-interface {v2}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v6

    if-nez v6, :cond_324

    .line 4141
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_31b

    const/16 v6, 0xa

    goto :goto_31d

    :cond_31b
    mul-int/lit8 v6, v6, 0x2

    .line 4143
    :goto_31d
    invoke-interface {v2, v6}, Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    move-result-object v2

    .line 4145
    invoke-virtual {v3, v1, v4, v5, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_324
    move-object v6, v2

    .line 4149
    invoke-direct {v0, v8}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v1

    move-object v2, v9

    move-object v9, v3

    move-object v3, v2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v2, v13

    move v4, v14

    .line 4148
    invoke-static/range {v1 .. v7}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/deviceconfig/internal/protobuf/Schema;I[BIILcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move/from16 v4, p4

    move v3, v1

    move v6, v8

    move v8, v10

    move/from16 v11, v18

    move/from16 v5, v21

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    goto/16 :goto_1e

    :cond_345
    move-object v9, v3

    move-object/from16 v24, v9

    move/from16 v17, v10

    move v3, v14

    move/from16 v19, v18

    move/from16 v18, v12

    goto/16 :goto_3d9

    :cond_351
    move-object v9, v3

    move v2, v13

    move v3, v14

    const/16 v1, 0x31

    if-gt v11, v1, :cond_396

    move-object v1, v9

    move v13, v10

    int-to-long v9, v6

    move-object/from16 v14, p6

    move-object/from16 v24, v1

    move/from16 v17, v13

    move/from16 v19, v18

    move/from16 v6, v21

    move-object/from16 v1, p1

    move/from16 v18, v12

    move-wide v12, v4

    move/from16 v4, p4

    move v5, v2

    move-object/from16 v2, p2

    .line 4156
    invoke-direct/range {v0 .. v14}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    move v13, v5

    if-eq v7, v3, :cond_38e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v3, v7

    move v6, v8

    move/from16 v8, v17

    move/from16 v12, v18

    :goto_384
    move/from16 v11, v19

    move/from16 v5, v21

    move-object/from16 v9, v24

    move-object/from16 v7, p6

    goto/16 :goto_1e

    :cond_38e
    move-object/from16 v9, p0

    move v2, v7

    :goto_391
    move v0, v13

    move/from16 v12, v18

    goto/16 :goto_54

    :cond_396
    move v13, v2

    move-wide/from16 v22, v4

    move-object/from16 v24, v9

    move/from16 v17, v10

    move v9, v11

    move/from16 v19, v18

    move/from16 v18, v12

    const/16 v0, 0x32

    if-ne v9, v0, :cond_3dd

    const/4 v14, 0x2

    if-ne v7, v14, :cond_3d9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v5, v8

    move-wide/from16 v6, v22

    move-object/from16 v8, p6

    .line 4175
    invoke-direct/range {v0 .. v8}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->parseMapField(Ljava/lang/Object;[BIIIJLcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    move v8, v5

    if-eq v6, v3, :cond_3d5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v3, v6

    move v6, v8

    move/from16 v8, v17

    move/from16 v12, v18

    move/from16 v11, v19

    move/from16 v5, v21

    :goto_3d1
    move-object/from16 v9, v24

    goto/16 :goto_1e

    :cond_3d5
    move-object/from16 v9, p0

    move v2, v6

    goto :goto_391

    :cond_3d9
    :goto_3d9
    move-object/from16 v9, p0

    move v2, v3

    goto :goto_391

    :cond_3dd
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v12, v8

    move v5, v13

    move-wide/from16 v10, v22

    move-object/from16 v13, p6

    move v8, v6

    move/from16 v6, v21

    .line 4183
    invoke-direct/range {v0 .. v13}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    move-object v9, v0

    move v0, v5

    move v8, v12

    if-eq v7, v3, :cond_40b

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v3, v7

    move v6, v8

    move-object v7, v13

    move/from16 v8, v17

    move/from16 v12, v18

    move/from16 v11, v19

    move/from16 v5, v21

    move v13, v0

    move-object v0, v9

    goto :goto_3d1

    :cond_40b
    move v2, v7

    move/from16 v12, v18

    :goto_40e
    if-ne v0, v15, :cond_41e

    if-eqz v15, :cond_41e

    move-object/from16 v6, p1

    move/from16 v7, p4

    move v13, v0

    move v8, v2

    :goto_418
    move/from16 v0, v17

    const v14, 0xfffff

    goto :goto_466

    .line 4205
    :cond_41e
    iget-boolean v1, v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v1, :cond_43e

    iget-object v1, v13, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;->extensionRegistry:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    .line 4206
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    move-result-object v3

    if-eq v1, v3, :cond_43e

    .line 4207
    iget-object v5, v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    iget-object v6, v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-object/from16 v4, p1

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object v7, v13

    invoke-static/range {v0 .. v7}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeExtensionOrUnknownField(I[BIILjava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v6, v4

    move/from16 v7, p4

    :goto_43c
    move v3, v2

    goto :goto_450

    :cond_43e
    move-object/from16 v6, p1

    .line 4213
    invoke-static {v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v4

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v5, p6

    .line 4212
    invoke-static/range {v0 .. v5}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v7, v3

    goto :goto_43c

    :goto_450
    move-object/from16 v2, p2

    move v13, v0

    move-object v1, v6

    move v4, v7

    move v6, v8

    move-object v0, v9

    move/from16 v8, v17

    goto/16 :goto_384

    :cond_45b
    move-object v6, v1

    move v7, v4

    move/from16 v17, v8

    move-object/from16 v24, v9

    move/from16 v18, v12

    move-object v9, v0

    move v8, v3

    goto :goto_418

    :goto_466
    if-eq v0, v14, :cond_46e

    int-to-long v0, v0

    move-object/from16 v2, v24

    .line 4217
    invoke-virtual {v2, v6, v0, v1, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4220
    :cond_46e
    iget v0, v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v1, 0x0

    move v10, v0

    move-object v3, v1

    :goto_473
    iget v0, v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v10, v0, :cond_48b

    .line 4221
    iget-object v0, v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->intArray:[I

    aget v2, v0, v10

    iget-object v4, v9, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-object/from16 v5, p1

    move-object v1, v6

    move-object v0, v9

    .line 4222
    invoke-direct/range {v0 .. v5}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    add-int/lit8 v10, v10, 0x1

    goto :goto_473

    :cond_48b
    move-object v1, v6

    move-object v0, v9

    if-eqz v3, :cond_494

    .line 4230
    iget-object v0, v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    .line 4231
    invoke-virtual {v0, v1, v3}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_494
    if-nez v15, :cond_49e

    if-ne v8, v7, :cond_499

    goto :goto_4a2

    .line 4235
    :cond_499
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_49e
    if-gt v8, v7, :cond_4a3

    if-ne v13, v15, :cond_4a3

    :goto_4a2
    return v8

    .line 4239
    :cond_4a3
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :pswitch_data_4a8
    .packed-switch 0x0
        :pswitch_2d1
        :pswitch_2b5
        :pswitch_28a
        :pswitch_28a
        :pswitch_26c
        :pswitch_238
        :pswitch_219
        :pswitch_1f4
        :pswitch_1d2
        :pswitch_189
        :pswitch_172
        :pswitch_26c
        :pswitch_13c
        :pswitch_219
        :pswitch_238
        :pswitch_11e
        :pswitch_e1
        :pswitch_aa
    .end packed-switch
.end method
